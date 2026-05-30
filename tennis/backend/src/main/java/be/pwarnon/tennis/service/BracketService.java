package be.pwarnon.tennis.service;

import be.pwarnon.tennis.repository.JoueurRepository;
import be.pwarnon.tennis.repository.MatchTennisRepository;
import be.pwarnon.tennis.repository.entity.Categorie;
import be.pwarnon.tennis.repository.entity.Joueur;
import be.pwarnon.tennis.repository.entity.MatchTennis;
import be.pwarnon.tennis.repository.entity.Phase;
import be.pwarnon.tennis.web.dto.JoueurDto;
import be.pwarnon.tennis.web.dto.MatchDto;
import be.pwarnon.tennis.web.dto.TourDto;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class BracketService {

    private static final List<Phase> PHASE_ORDER = List.of(
            Phase.PREMIER_TOUR,
            Phase.DEUXIEME_TOUR,
            Phase.TROISIEME_TOUR,
            Phase.HUITIEME,
            Phase.QUART,
            Phase.DEMI,
            Phase.FINALE
    );

    private static final Map<Phase, String> PHASE_LIBELLES = Map.of(
            Phase.PREMIER_TOUR, "1er Tour",
            Phase.DEUXIEME_TOUR, "2ème Tour",
            Phase.TROISIEME_TOUR, "3ème Tour",
            Phase.HUITIEME, "Huitièmes",
            Phase.QUART, "Quarts",
            Phase.DEMI, "Demi-finales",
            Phase.FINALE, "Finale"
    );

    private final MatchTennisRepository matchTennisRepository;
    private final JoueurRepository joueurRepository;

    public List<TourDto> getBracket(Categorie categorie, Map<Integer, Long> overrides) {
        if (overrides == null) {
            overrides = Collections.emptyMap();
        }

        List<MatchTennis> allMatches = matchTennisRepository.findByCategorie(categorie);

        // Index matches by numero for quick lookup
        Map<Integer, MatchTennis> matchByNumero = allMatches.stream()
                .collect(Collectors.toMap(MatchTennis::getNumero, m -> m));

        // Index joueurs by id for override resolution
        Map<Long, Joueur> joueurById = joueurRepository.findAll().stream()
                .collect(Collectors.toMap(Joueur::getId, j -> j));

        // Group by phase
        Map<Phase, List<MatchTennis>> byPhase = allMatches.stream()
                .collect(Collectors.groupingBy(MatchTennis::getPhase));

        List<TourDto> result = new ArrayList<>();

        for (Phase phase : PHASE_ORDER) {
            List<MatchTennis> phaseMatches = byPhase.getOrDefault(phase, Collections.emptyList());
            if (phaseMatches.isEmpty()) {
                continue;
            }

            // Sort matches by numero within the phase
            phaseMatches.sort(Comparator.comparing(MatchTennis::getNumero));

            List<MatchDto> matchDtos = new ArrayList<>();
            for (MatchTennis match : phaseMatches) {
                Joueur j1;
                Joueur j2;

                if (phase == Phase.PREMIER_TOUR) {
                    j1 = match.getJoueur1();
                    j2 = match.getJoueur2();
                } else {
                    j1 = resolveSlot(match.getSlot1Ref(), match.getJoueur1(), matchByNumero, joueurById, overrides);
                    j2 = resolveSlot(match.getSlot2Ref(), match.getJoueur2(), matchByNumero, joueurById, overrides);
                }

                matchDtos.add(MatchDto.builder()
                        .numero(match.getNumero())
                        .phase(match.getPhase())
                        .categorie(match.getCategorie())
                        .joueur1(toDto(j1))
                        .joueur2(toDto(j2))
                        .terrain(match.getTerrain())
                        .dateMatch(match.getDateMatch() != null
                                ? match.getDateMatch().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME)
                                : null)
                        .score(match.getScore())
                        .vainqueur(toDto(match.getVainqueur()))
                        .joue(match.isJoue())
                        .build());
            }

            result.add(TourDto.builder()
                    .phase(phase)
                    .phaseLibelle(PHASE_LIBELLES.get(phase))
                    .matches(matchDtos)
                    .build());
        }

        return result;
    }

    /**
     * Resolve a slot reference to a Joueur.
     * If slotRef is null, fall back to the directly-set joueur field.
     * If slotRef starts with "W", look up winner of that match number.
     */
    private Joueur resolveSlot(String slotRef, Joueur directJoueur,
                               Map<Integer, MatchTennis> matchByNumero,
                               Map<Long, Joueur> joueurById,
                               Map<Integer, Long> overrides) {
        if (slotRef == null) {
            return directJoueur;
        }

        if (slotRef.startsWith("W")) {
            try {
                int refNumero = Integer.parseInt(slotRef.substring(1));
                MatchTennis refMatch = matchByNumero.get(refNumero);
                if (refMatch == null) {
                    log.warn("Slot ref {} refers to unknown match {}", slotRef, refNumero);
                    return null;
                }
                if (refMatch.isJoue() && refMatch.getVainqueur() != null) {
                    return refMatch.getVainqueur();
                }
                // Check overrides
                Long overrideId = overrides.get(refNumero);
                if (overrideId != null) {
                    return joueurById.get(overrideId);
                }
                return null;
            } catch (NumberFormatException e) {
                log.warn("Invalid slot ref format: {}", slotRef);
                return null;
            }
        }

        // Unknown format, fall back to direct joueur
        return directJoueur;
    }

    private JoueurDto toDto(Joueur joueur) {
        if (joueur == null) {
            return null;
        }
        return JoueurDto.builder()
                .id(joueur.getId())
                .prenom(joueur.getPrenom())
                .nom(joueur.getNom())
                .nationalite(joueur.getNationalite())
                .code(joueur.getCode())
                .drapeau(joueur.getDrapeau())
                .classement(joueur.getClassement())
                .teteDeSerie(joueur.getTeteDeSerie())
                .categorie(joueur.getCategorie())
                .build();
    }
}
