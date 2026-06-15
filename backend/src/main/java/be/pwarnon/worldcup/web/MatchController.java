package be.pwarnon.worldcup.web;

import be.pwarnon.worldcup.repository.entity.Phase;
import be.pwarnon.worldcup.service.MatchService;
import be.pwarnon.worldcup.service.ResultatsAutoService;
import be.pwarnon.worldcup.web.dto.JourDto;
import be.pwarnon.worldcup.web.dto.MatchDto;
import be.pwarnon.worldcup.web.dto.MatchJourDto;
import be.pwarnon.worldcup.web.dto.ResultatDto;
import be.pwarnon.worldcup.web.dto.ResultatImportDto;
import be.pwarnon.worldcup.web.dto.ResultatSuggeréDto;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/matches")
@Tag(name = "Matches", description = "Consultation et import des résultats")
public class MatchController {

    private final MatchService matchService;
    private final ResultatsAutoService resultatsAutoService;

    public MatchController(MatchService matchService, ResultatsAutoService resultatsAutoService) {
        this.matchService = matchService;
        this.resultatsAutoService = resultatsAutoService;
    }

    @GetMapping
    @Operation(summary = "Matches d'une phase donnée")
    public List<MatchDto> matches(@RequestParam Phase phase) {
        return matchService.matchesPhase(phase);
    }

    @GetMapping("/jours")
    @Operation(summary = "Jours ayant au moins un match, avec leur phase dominante")
    public List<JourDto> jours() {
        return matchService.joursDisponibles();
    }

    @GetMapping("/jour")
    @Operation(summary = "Matches d'un jour, regroupés par groupe")
    public MatchJourDto matchesDuJour(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return matchService.matchesParJour(date);
    }

    @PutMapping("/{numero}/resultat")
    @Operation(summary = "Encode/corrige le résultat d'un match (réservé ADMIN)")
    @SecurityRequirement(name = "bearer")
    public MatchDto encoder(@PathVariable Integer numero, @RequestBody @Valid ResultatDto resultat) {
        return matchService.encoderResultat(numero, resultat);
    }

    @PostMapping("/import")
    @Operation(summary = "Import en bloc des résultats (réservé ADMIN)")
    @SecurityRequirement(name = "bearer")
    public List<MatchDto> importer(@RequestBody @Valid List<ResultatImportDto> resultats) {
        return matchService.importerResultats(resultats);
    }

    @GetMapping("/resultats-auto")
    @Operation(summary = "Recherche les résultats du jour via ESPN et les mappe aux matches (réservé ADMIN)")
    @SecurityRequirement(name = "bearer")
    public List<ResultatSuggeréDto> resultatsAuto(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return resultatsAutoService.rechercherResultats(date);
    }
}
