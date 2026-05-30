package be.pwarnon.tennis.web.controller;

import be.pwarnon.tennis.repository.JoueurRepository;
import be.pwarnon.tennis.repository.entity.Categorie;
import be.pwarnon.tennis.repository.entity.Joueur;
import be.pwarnon.tennis.web.dto.JoueurDto;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/joueurs")
@RequiredArgsConstructor
@Tag(name = "Joueurs", description = "Player endpoints")
public class JoueurController {

    private final JoueurRepository joueurRepository;

    @GetMapping
    @Operation(summary = "Get all players for a category, sorted by seed then ranking")
    public ResponseEntity<List<JoueurDto>> getJoueurs(@RequestParam Categorie categorie) {
        List<Joueur> joueurs = joueurRepository.findByCategorieOrderByTeteDeSerieAscClassementAsc(categorie);
        List<JoueurDto> dtos = joueurs.stream()
                .map(j -> JoueurDto.builder()
                        .id(j.getId())
                        .prenom(j.getPrenom())
                        .nom(j.getNom())
                        .nationalite(j.getNationalite())
                        .code(j.getCode())
                        .drapeau(j.getDrapeau())
                        .classement(j.getClassement())
                        .teteDeSerie(j.getTeteDeSerie())
                        .categorie(j.getCategorie())
                        .build())
                .collect(Collectors.toList());
        return ResponseEntity.ok(dtos);
    }
}
