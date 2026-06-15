package be.pwarnon.worldcup.service;

import be.pwarnon.worldcup.repository.GroupeRepository;
import be.pwarnon.worldcup.repository.MatchRepository;
import be.pwarnon.worldcup.repository.entity.Equipe;
import be.pwarnon.worldcup.repository.entity.Groupe;
import be.pwarnon.worldcup.repository.entity.Match;
import be.pwarnon.worldcup.repository.entity.Phase;
import be.pwarnon.worldcup.web.dto.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.format.DateTimeFormatter;
import java.util.*;

/**
 * Resolves the knockout bracket. Each knockout match side is described by a textual slot
 * reference (see {@link Match}); this service turns those references into concrete teams as
 * far as the current results — and any simulation overrides — allow.
 */
@Service
public class BracketService {

    private final GroupeRepository groupeRepository;
    private final MatchRepository matchRepository;
    private final ClassementService classementService;
    private final ThirdPlaceCombinations thirdPlaceCombinations;

    public BracketService(GroupeRepository groupeRepository, MatchRepository matchRepository,
                          ClassementService classementService,
                          ThirdPlaceCombinations thirdPlaceCombinations) {
        this.groupeRepository = groupeRepository;
        this.matchRepository = matchRepository;
        this.classementService = classementService;
        this.thirdPlaceCombinations = thirdPlaceCombinations;
    }

    @Transactional(readOnly = true)
    public BracketDto bracketReel() {
        return bracket(Map.of(), Map.of());
    }

    /**
     * Builds the full knockout bracket.
     *
     * @param ordresGroupes per-group ordering overrides (simulation)
     * @param vainqueurs    manual winner picks for undetermined knockout matches (numero -&gt; teamId)
     */
    @Transactional(readOnly = true)
    public BracketDto bracket(Map<String, List<Long>> ordresGroupes, Map<Integer, Long> vainqueurs) {
        Context ctx = buildContext(ordresGroupes, vainqueurs);
        boolean simule = (ordresGroupes != null && !ordresGroupes.isEmpty())
                || (vainqueurs != null && !vainqueurs.isEmpty());

        Map<Phase, List<MatchDto>> phases = new EnumMap<>(Phase.class);
        for (Phase phase : List.of(Phase.R32, Phase.R16, Phase.QF, Phase.SF, Phase.THIRD_PLACE, Phase.FINALE)) {
            List<MatchDto> dtos = new ArrayList<>();
            for (Match m : ctx.byPhase.getOrDefault(phase, List.of())) {
                dtos.add(toDto(m, ctx));
            }
            if (!dtos.isEmpty()) {
                phases.put(phase, dtos);
            }
        }
        return new BracketDto(simule, phases);
    }

    // ------------------------------------------------------------------ context

    private Context buildContext(Map<String, List<Long>> ordresGroupes, Map<Integer, Long> vainqueurs) {
        Context ctx = new Context();
        ctx.vainqueurs = vainqueurs == null ? Map.of() : vainqueurs;

        // 1. group standings (with overrides)
        for (Groupe g : groupeRepository.findAll()) {
            List<Long> override = ordresGroupes == null ? null : ordresGroupes.get(g.getLettre());
            ctx.standings.put(g.getLettre(), classementService.ordreEquipes(g, override));
        }

        // 2. all matches indexed by numero and phase
        for (Match m : matchRepository.findAllByOrderByNumeroAsc()) {
            ctx.byNumero.put(m.getNumero(), m);
            if (m.getPhase() != Phase.GROUPE) {
                ctx.byPhase.computeIfAbsent(m.getPhase(), p -> new ArrayList<>()).add(m);
            }
        }

        // 3. assign the 8 best third-placed teams to the third-consuming R32 slots
        ctx.thirdAssignment = assignerTroisiemes(ctx);
        return ctx;
    }

    /**
     * Ranks the 12 third-placed teams, keeps the best 8 and assigns them to the third-consuming
     * R32 slots following the <b>official FIFA 2026 Annex C table</b> (495 combinations, see
     * {@link ThirdPlaceCombinations}).
     *
     * <p>The qualifying combination is keyed by the eight group letters of the best thirds. When
     * that combination is known to the official table, each third-slot is filled with the team
     * the table dictates for the group <em>winner</em> it faces (the sibling {@code 1X} slot of
     * the same match). When fewer than eight groups have results yet — so no official combination
     * applies — we fall back to a greedy candidate-respecting assignment so the bracket can still
     * render partially during the group stage.
     */
    private Map<String, Equipe> assignerTroisiemes(Context ctx) {
        // Rank thirds across all groups.
        record Third(String lettre, Equipe equipe, ClassementLigneDto ligne) {}
        List<Third> thirds = new ArrayList<>();
        for (Map.Entry<String, List<Equipe>> e : ctx.standings.entrySet()) {
            if (e.getValue().size() >= 3) {
                // recompute the row for ranking metrics
                GroupeClassementDto gc = classementService.classementGroupe(
                        groupeRepository.findByLettre(e.getKey()).orElseThrow(), null);
                ClassementLigneDto thirdRow = gc.classement().get(2);
                thirds.add(new Third(e.getKey(), e.getValue().get(2), thirdRow));
            }
        }
        thirds.sort(Comparator
                .comparingInt((Third t) -> t.ligne().points()).reversed()
                .thenComparing(Comparator.comparingInt((Third t) -> t.ligne().difference()).reversed())
                .thenComparing(Comparator.comparingInt((Third t) -> t.ligne().butsPour()).reversed())
                .thenComparing(t -> t.lettre()));

        // Only the 8 best thirds qualify. (If fewer than 8 groups have played, we still expose
        // whatever is available so the bracket can render partially.)
        List<Third> qualified = thirds.stream().limit(8).collect(java.util.stream.Collectors.toList());

        // Official Annex C allocation, keyed by the eight qualifying group letters.
        Map<String, String> officielle = null;
        if (qualified.size() == 8) {
            officielle = thirdPlaceCombinations.allocation(
                    qualified.stream().map(Third::lettre).toList());
        }

        List<Match> r32 = ctx.byPhase.getOrDefault(Phase.R32, List.of()).stream()
                .sorted(Comparator.comparing(Match::getNumero))
                .toList();

        if (officielle != null) {
            // Index qualified thirds by their group letter for direct lookup.
            Map<String, Equipe> parGroupe = new HashMap<>();
            qualified.forEach(t -> parGroupe.put(t.lettre(), t.equipe()));

            Map<String, Equipe> assignment = new HashMap<>();
            for (Match m : r32) {
                boolean side1Third = isThirdRef(m.getSlot1Ref());
                boolean side2Third = isThirdRef(m.getSlot2Ref());
                if (!side1Third && !side2Third) {
                    continue;
                }
                // The other side carries the group winner slot ("1A", "1G", …) that keys the table.
                String winnerRef = side1Third ? m.getSlot2Ref() : m.getSlot1Ref();
                String groupe = officielle.get(winnerRef);
                Equipe troisieme = groupe == null ? null : parGroupe.get(groupe);
                if (troisieme != null) {
                    assignment.put(slotKey(m.getNumero(), side1Third), troisieme);
                }
            }
            return assignment;
        }

        // ---- Fallback (partial results): greedy, candidate-respecting assignment. ----
        record Slot(String key, Set<String> candidates) {}
        List<Slot> slots = new ArrayList<>();
        for (Match m : r32) {
            if (isThirdRef(m.getSlot1Ref())) {
                slots.add(new Slot(slotKey(m.getNumero(), true), candidateGroups(m.getSlot1Ref())));
            }
            if (isThirdRef(m.getSlot2Ref())) {
                slots.add(new Slot(slotKey(m.getNumero(), false), candidateGroups(m.getSlot2Ref())));
            }
        }

        Map<String, Equipe> assignment = new HashMap<>();
        List<Third> remaining = new ArrayList<>(qualified);
        for (Slot slot : slots) {
            Third chosen = remaining.stream()
                    .filter(t -> slot.candidates().isEmpty() || slot.candidates().contains(t.lettre()))
                    .findFirst()
                    .orElse(remaining.isEmpty() ? null : remaining.get(0));
            if (chosen != null) {
                assignment.put(slot.key(), chosen.equipe());
                remaining.remove(chosen);
            }
        }
        return assignment;
    }

    /** Stable key for a third-place slot occupied by a given match side. */
    private String slotKey(int numero, boolean side1) {
        return numero + ":" + (side1 ? 1 : 2);
    }

    private boolean isThirdRef(String ref) {
        return ref != null && ref.startsWith("3");
    }

    /** Candidate group letters encoded in a {@code 3ABCD} reference. */
    private Set<String> candidateGroups(String ref) {
        Set<String> set = new LinkedHashSet<>();
        for (int i = 1; i < ref.length(); i++) {
            set.add(String.valueOf(ref.charAt(i)));
        }
        return set;
    }

    // ------------------------------------------------------------------ resolution

    /** Resolves the team occupying a side of a match (null when still undetermined). */
    private Equipe resolve(Match m, boolean side1, Context ctx) {
        return resolve(m, side1, ctx, new HashSet<>());
    }

    private Equipe resolve(Match m, boolean side1, Context ctx, Set<Integer> guard) {
        Equipe direct = side1 ? m.getEquipe1() : m.getEquipe2();
        if (direct != null) {
            return direct;
        }
        String ref = side1 ? m.getSlot1Ref() : m.getSlot2Ref();
        // Third-place slots are keyed by the match side they occupy.
        if (isThirdRef(ref)) {
            return ctx.thirdAssignment.get(slotKey(m.getNumero(), side1));
        }
        return resolveRef(ref, ctx, guard);
    }

    private Equipe resolveRef(String ref, Context ctx, Set<Integer> guard) {
        if (ref == null || ref.isBlank()) {
            return null;
        }
        char kind = ref.charAt(0);
        switch (kind) {
            case '1', '2' -> {
                String letter = ref.substring(1);
                List<Equipe> ordered = ctx.standings.get(letter);
                int idx = kind == '1' ? 0 : 1;
                return (ordered != null && ordered.size() > idx) ? ordered.get(idx) : null;
            }
            case 'W' -> {
                return winner(Integer.parseInt(ref.substring(1)), ctx, guard);
            }
            case 'L' -> {
                return loser(Integer.parseInt(ref.substring(1)), ctx, guard);
            }
            default -> {
                return null;
            }
        }
    }

    /** Winner of a match by number: a manual pick, the recorded result, or null. */
    private Equipe winner(int numero, Context ctx, Set<Integer> guard) {
        if (!guard.add(numero)) {
            return null; // cycle guard
        }
        Match m = ctx.byNumero.get(numero);
        if (m == null) {
            return null;
        }
        // Manual simulation pick takes precedence.
        Long picked = ctx.vainqueurs.get(numero);
        Equipe e1 = resolve(m, true, ctx, guard);
        Equipe e2 = resolve(m, false, ctx, guard);
        if (picked != null) {
            if (e1 != null && picked.equals(e1.getId())) return e1;
            if (e2 != null && picked.equals(e2.getId())) return e2;
            // pick may reference a team not yet resolvable on this side; ignore if it doesn't match
        }
        if (m.isJoue() && m.getScore1() != null && m.getScore2() != null) {
            if (m.getScore1() > m.getScore2()) return e1;
            if (m.getScore2() > m.getScore1()) return e2;
        }
        return null;
    }

    /** Loser of a match by number (the participant that is not the winner). */
    private Equipe loser(int numero, Context ctx, Set<Integer> guard) {
        Match m = ctx.byNumero.get(numero);
        if (m == null) {
            return null;
        }
        Equipe w = winner(numero, ctx, new HashSet<>(guard));
        if (w == null) {
            return null;
        }
        Equipe e1 = resolve(m, true, ctx, new HashSet<>(guard));
        Equipe e2 = resolve(m, false, ctx, new HashSet<>(guard));
        if (w.equals(e1)) return e2;
        if (w.equals(e2)) return e1;
        return null;
    }

    // ------------------------------------------------------------------ DTO

    private static final DateTimeFormatter FMT = DateTimeFormatter.ISO_LOCAL_DATE_TIME;

    private MatchDto toDto(Match m, Context ctx) {
        Equipe e1 = resolve(m, true, ctx);
        Equipe e2 = resolve(m, false, ctx);
        return new MatchDto(
                m.getId(),
                m.getNumero(),
                m.getPhase(),
                m.getGroupe() == null ? null : m.getGroupe().getLettre(),
                EquipeDto.from(e1),
                EquipeDto.from(e2),
                e1 == null ? label(m.getSlot1Ref()) : null,
                e2 == null ? label(m.getSlot2Ref()) : null,
                m.getStade(),
                m.getVille(),
                m.getDateMatch() == null ? null : m.getDateMatch().format(FMT),
                m.getScore1(),
                m.getScore2(),
                m.isJoue()
        );
    }

    /** Human-readable placeholder for an unresolved slot. */
    private String label(String ref) {
        if (ref == null || ref.isBlank()) {
            return null;
        }
        char kind = ref.charAt(0);
        return switch (kind) {
            case '1' -> "1er Groupe " + ref.substring(1);
            case '2' -> "2e Groupe " + ref.substring(1);
            case '3' -> ref.length() > 1 ? "3e (Groupes " + ref.substring(1) + ")" : "3e de groupe";
            case 'W' -> "Vainqueur match " + ref.substring(1);
            case 'L' -> "Perdant match " + ref.substring(1);
            default -> ref;
        };
    }

    private static final class Context {
        final Map<String, List<Equipe>> standings = new HashMap<>();
        final Map<Integer, Match> byNumero = new HashMap<>();
        final Map<Phase, List<Match>> byPhase = new EnumMap<>(Phase.class);
        Map<String, Equipe> thirdAssignment = Map.of();
        Map<Integer, Long> vainqueurs = Map.of();
    }
}
