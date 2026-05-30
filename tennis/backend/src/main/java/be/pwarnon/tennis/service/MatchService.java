package be.pwarnon.tennis.service;

import be.pwarnon.tennis.repository.JoueurRepository;
import be.pwarnon.tennis.repository.MatchTennisRepository;
import be.pwarnon.tennis.repository.entity.Joueur;
import be.pwarnon.tennis.repository.entity.MatchTennis;
import be.pwarnon.tennis.web.dto.JoueurDto;
import be.pwarnon.tennis.web.dto.JoursResponse;
import be.pwarnon.tennis.web.dto.MatchDto;
import be.pwarnon.tennis.web.dto.ResultatRequest;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Comparator;
import java.util.List;
import java.util.stream.Collectors;

@Slf4j
@Service
@RequiredArgsConstructor
public class MatchService {

    private final MatchTennisRepository matchTennisRepository;
    private final JoueurRepository joueurRepository;

    public List<MatchDto> getMatchesForDate(LocalDate date) {
        LocalDateTime start = date.atStartOfDay();
        LocalDateTime end = date.atTime(23, 59, 59);
        List<MatchTennis> matches = matchTennisRepository.findByDateMatchBetween(start, end);
        return matches.stream()
                .sorted(Comparator.comparing(m -> m.getDateMatch() != null ? m.getDateMatch() : LocalDateTime.MAX))
                .map(this::toDto)
                .collect(Collectors.toList());
    }

    public JoursResponse getJours() {
        List<String> dates = matchTennisRepository.findAll().stream()
                .filter(m -> m.getDateMatch() != null)
                .map(m -> m.getDateMatch().toLocalDate())
                .distinct()
                .sorted()
                .map(LocalDate::toString)
                .collect(Collectors.toList());
        return JoursResponse.builder().dates(dates).build();
    }

    @Transactional
    public MatchDto enregistrerResultat(Integer numero, ResultatRequest req) {
        MatchTennis match = matchTennisRepository.findByNumero(numero)
                .orElseThrow(() -> new IllegalArgumentException("Match introuvable: " + numero));

        Joueur vainqueur = joueurRepository.findById(req.getVainqueurId())
                .orElseThrow(() -> new IllegalArgumentException("Joueur introuvable: " + req.getVainqueurId()));

        match.setScore(req.getScore());
        match.setVainqueur(vainqueur);
        match.setJoue(true);

        MatchTennis saved = matchTennisRepository.save(match);
        log.debug("Résultat enregistré pour match {} : score={}, vainqueur={}", numero, req.getScore(), vainqueur.getNom());
        return toDto(saved);
    }

    private MatchDto toDto(MatchTennis match) {
        return MatchDto.builder()
                .numero(match.getNumero())
                .phase(match.getPhase())
                .categorie(match.getCategorie())
                .joueur1(toJoueurDto(match.getJoueur1()))
                .joueur2(toJoueurDto(match.getJoueur2()))
                .terrain(match.getTerrain())
                .dateMatch(match.getDateMatch() != null
                        ? match.getDateMatch().format(DateTimeFormatter.ISO_LOCAL_DATE_TIME)
                        : null)
                .score(match.getScore())
                .vainqueur(toJoueurDto(match.getVainqueur()))
                .joue(match.isJoue())
                .build();
    }

    private JoueurDto toJoueurDto(Joueur joueur) {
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
