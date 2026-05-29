package be.pwarnon.worldcup.service;

import be.pwarnon.worldcup.repository.GroupeRepository;
import be.pwarnon.worldcup.repository.MatchRepository;
import be.pwarnon.worldcup.repository.entity.Equipe;
import be.pwarnon.worldcup.repository.entity.Groupe;
import be.pwarnon.worldcup.repository.entity.Match;
import be.pwarnon.worldcup.repository.entity.Phase;
import be.pwarnon.worldcup.web.dto.ClassementLigneDto;
import be.pwarnon.worldcup.web.dto.EquipeDto;
import be.pwarnon.worldcup.web.dto.GroupeClassementDto;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

/**
 * Computes group standings from recorded results, with optional per-group ordering overrides
 * (used by the simulation feature).
 */
@Service
public class ClassementService {

    private final GroupeRepository groupeRepository;
    private final MatchRepository matchRepository;

    public ClassementService(GroupeRepository groupeRepository, MatchRepository matchRepository) {
        this.groupeRepository = groupeRepository;
        this.matchRepository = matchRepository;
    }

    /** Standings of every group, real results only. */
    @Transactional(readOnly = true)
    public List<GroupeClassementDto> classementsReels() {
        return classements(Map.of());
    }

    /**
     * Standings of every group, applying the supplied ordering overrides.
     *
     * @param ordresGroupes key = group letter, value = team ids ordered 1st..4th
     */
    @Transactional(readOnly = true)
    public List<GroupeClassementDto> classements(Map<String, List<Long>> ordresGroupes) {
        List<Groupe> groupes = groupeRepository.findAll().stream()
                .sorted(Comparator.comparing(Groupe::getLettre))
                .toList();
        List<GroupeClassementDto> result = new ArrayList<>();
        for (Groupe g : groupes) {
            List<Long> override = ordresGroupes == null ? null : ordresGroupes.get(g.getLettre());
            result.add(classementGroupe(g, override));
        }
        return result;
    }

    /** Standings of a single group. */
    @Transactional(readOnly = true)
    public GroupeClassementDto classementGroupe(Groupe groupe, List<Long> override) {
        List<Match> matches = matchRepository.findByGroupeLettreOrderByNumeroAsc(groupe.getLettre());
        Map<Long, Stat> stats = new LinkedHashMap<>();
        for (Equipe e : groupe.getEquipes()) {
            stats.put(e.getId(), new Stat(e));
        }

        for (Match m : matches) {
            if (!m.isJoue() || m.getEquipe1() == null || m.getEquipe2() == null
                    || m.getScore1() == null || m.getScore2() == null) {
                continue;
            }
            Stat s1 = stats.get(m.getEquipe1().getId());
            Stat s2 = stats.get(m.getEquipe2().getId());
            if (s1 == null || s2 == null) {
                continue;
            }
            s1.apply(m.getScore1(), m.getScore2());
            s2.apply(m.getScore2(), m.getScore1());
        }

        List<Stat> ordered;
        boolean simule = false;
        if (override != null && !override.isEmpty()) {
            simule = true;
            ordered = applyOverride(stats, override);
        } else {
            ordered = stats.values().stream().sorted(STANDINGS_ORDER).collect(Collectors.toList());
        }

        List<ClassementLigneDto> lignes = new ArrayList<>();
        int pos = 1;
        for (Stat s : ordered) {
            lignes.add(s.toLigne(pos++));
        }
        return new GroupeClassementDto(groupe.getId(), groupe.getLettre(), simule, lignes);
    }

    /**
     * Returns the teams of a group ordered by the current standings (or override),
     * keyed for slot resolution. Index 0 = winner, 1 = runner-up, 2 = third, 3 = fourth.
     */
    @Transactional(readOnly = true)
    public List<Equipe> ordreEquipes(Groupe groupe, List<Long> override) {
        return classementGroupe(groupe, override).classement().stream()
                .map(l -> findEquipe(groupe, l.equipe().id()))
                .toList();
    }

    private Equipe findEquipe(Groupe groupe, Long id) {
        return groupe.getEquipes().stream()
                .filter(e -> e.getId().equals(id))
                .findFirst()
                .orElseThrow();
    }

    private List<Stat> applyOverride(Map<Long, Stat> stats, List<Long> override) {
        List<Stat> ordered = new ArrayList<>();
        for (Long id : override) {
            Stat s = stats.get(id);
            if (s != null) {
                ordered.add(s);
            }
        }
        // Append any team missing from the override, keeping standings order, so the result
        // always lists the 4 teams.
        stats.values().stream()
                .filter(s -> !override.contains(s.equipe.getId()))
                .sorted(STANDINGS_ORDER)
                .forEach(ordered::add);
        return ordered;
    }

    /** FIFA tiebreakers (simplified): points, goal difference, goals for, then code. */
    private static final Comparator<Stat> STANDINGS_ORDER = Comparator
            .comparingInt((Stat s) -> s.points).reversed()
            .thenComparing(Comparator.comparingInt((Stat s) -> s.butsPour - s.butsContre).reversed())
            .thenComparing(Comparator.comparingInt((Stat s) -> s.butsPour).reversed())
            .thenComparing(s -> s.equipe.getCode());

    /** Mutable per-team accumulator. */
    static final class Stat {
        final Equipe equipe;
        int joues, gagnes, nuls, perdus, butsPour, butsContre, points;

        Stat(Equipe equipe) {
            this.equipe = equipe;
        }

        void apply(int pour, int contre) {
            joues++;
            butsPour += pour;
            butsContre += contre;
            if (pour > contre) {
                gagnes++;
                points += 3;
            } else if (pour == contre) {
                nuls++;
                points += 1;
            } else {
                perdus++;
            }
        }

        ClassementLigneDto toLigne(int position) {
            return new ClassementLigneDto(position, EquipeDto.from(equipe), joues, gagnes, nuls,
                    perdus, butsPour, butsContre, butsPour - butsContre, points);
        }
    }
}
