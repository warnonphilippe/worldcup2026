package be.pwarnon.worldcup.service;

import be.pwarnon.worldcup.repository.MatchRepository;
import be.pwarnon.worldcup.repository.entity.Match;
import be.pwarnon.worldcup.repository.entity.Phase;
import be.pwarnon.worldcup.web.dto.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;

/**
 * Read access to matches, bulk import and per-day consultation/encoding of results.
 */
@Service
public class MatchService {

    private static final DateTimeFormatter FMT = DateTimeFormatter.ISO_LOCAL_DATE_TIME;

    private final MatchRepository matchRepository;
    private final BracketService bracketService;

    public MatchService(MatchRepository matchRepository, BracketService bracketService) {
        this.matchRepository = matchRepository;
        this.bracketService = bracketService;
    }

    /**
     * Jours ayant au moins un match, avec leur phase « dominante » (la plus avancée du jour,
     * d'après l'ordre de l'énumération {@link Phase}), triés chronologiquement.
     */
    @Transactional(readOnly = true)
    public List<JourDto> joursDisponibles() {
        Map<LocalDate, Phase> phaseParJour = new TreeMap<>();
        for (Match m : matchRepository.findAll()) {
            if (m.getDateMatch() == null) {
                continue;
            }
            LocalDate jour = m.getDateMatch().toLocalDate();
            Phase actuelle = phaseParJour.get(jour);
            if (actuelle == null || m.getPhase().ordinal() > actuelle.ordinal()) {
                phaseParJour.put(jour, m.getPhase());
            }
        }
        return phaseParJour.entrySet().stream()
                .map(e -> new JourDto(e.getKey().toString(), e.getValue()))
                .toList();
    }

    /**
     * Matches d'une journée, regroupés par groupe (phase de groupes) et, séparément, les
     * matches de phase finale (participants résolus d'après les classements/résultats connus).
     */
    @Transactional(readOnly = true)
    public MatchJourDto matchesParJour(LocalDate jour) {
        List<Match> matches = matchRepository.findByDateMatchBetweenOrderByNumeroAsc(
                jour.atStartOfDay(), jour.atTime(23, 59, 59));

        // Résolution des matches de phase finale (équipes via le tableau réel).
        Map<Integer, MatchDto> resolus = new HashMap<>();
        bracketService.bracketReel().phases().values()
                .forEach(list -> list.forEach(d -> resolus.put(d.numero(), d)));

        Map<String, List<MatchDto>> parGroupe = new TreeMap<>();
        List<MatchDto> phaseFinale = new ArrayList<>();
        for (Match m : matches) {
            if (m.getPhase() == Phase.GROUPE) {
                parGroupe.computeIfAbsent(m.getGroupe().getLettre(), k -> new ArrayList<>()).add(toDto(m));
            } else {
                phaseFinale.add(resolus.getOrDefault(m.getNumero(), toDto(m)));
            }
        }

        List<GroupeMatchesDto> groupes = parGroupe.entrySet().stream()
                .map(e -> new GroupeMatchesDto(e.getKey(), e.getValue()))
                .toList();
        return new MatchJourDto(jour.toString(), groupes, phaseFinale);
    }

    /** Saisie/correction du résultat d'un match unique. */
    @Transactional
    public MatchDto encoderResultat(Integer numero, ResultatDto resultat) {
        Match m = matchRepository.findByNumero(numero)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND,
                        "Match introuvable: " + numero));
        m.setScore1(resultat.score1());
        m.setScore2(resultat.score2());
        m.setJoue(true);
        return toDto(matchRepository.save(m));
    }

    @Transactional(readOnly = true)
    public List<MatchDto> matchesGroupe(String lettre) {
        return matchRepository.findByGroupeLettreOrderByNumeroAsc(lettre).stream()
                .map(this::toDto)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<MatchDto> matchesPhase(Phase phase) {
        return matchRepository.findByPhaseOrderByNumeroAsc(phase).stream()
                .map(this::toDto)
                .toList();
    }

    /**
     * Bulk import of results. Each entry targets a match by its number; the match is marked played.
     * Returns the updated matches. Unknown match numbers are reported as a 400.
     */
    @Transactional
    public List<MatchDto> importerResultats(List<ResultatImportDto> resultats) {
        List<MatchDto> updated = new ArrayList<>();
        List<Integer> inconnus = new ArrayList<>();
        for (ResultatImportDto r : resultats) {
            Match m = matchRepository.findByNumero(r.matchNumero()).orElse(null);
            if (m == null) {
                inconnus.add(r.matchNumero());
                continue;
            }
            m.setScore1(r.score1());
            m.setScore2(r.score2());
            m.setJoue(true);
            updated.add(toDto(matchRepository.save(m)));
        }
        if (!inconnus.isEmpty()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                    "Numéros de match inconnus: " + inconnus);
        }
        return updated;
    }

    /** Maps a match where participants are already set (group matches). */
    private MatchDto toDto(Match m) {
        return new MatchDto(
                m.getId(),
                m.getNumero(),
                m.getPhase(),
                m.getGroupe() == null ? null : m.getGroupe().getLettre(),
                EquipeDto.from(m.getEquipe1()),
                EquipeDto.from(m.getEquipe2()),
                m.getEquipe1() == null ? m.getSlot1Ref() : null,
                m.getEquipe2() == null ? m.getSlot2Ref() : null,
                m.getStade(),
                m.getVille(),
                m.getDateMatch() == null ? null : m.getDateMatch().format(FMT),
                m.getScore1(),
                m.getScore2(),
                m.isJoue()
        );
    }
}
