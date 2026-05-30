package be.pwarnon.tennis.web.controller;

import be.pwarnon.tennis.service.MatchService;
import be.pwarnon.tennis.web.dto.JoursResponse;
import be.pwarnon.tennis.web.dto.MatchDto;
import be.pwarnon.tennis.web.dto.ResultatRequest;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;

@RestController
@RequestMapping("/api/matches")
@RequiredArgsConstructor
@Tag(name = "Matches", description = "Match scheduling and results endpoints")
public class MatchController {

    private final MatchService matchService;

    @GetMapping("/jours")
    @Operation(summary = "Get all distinct match days")
    public ResponseEntity<JoursResponse> getJours() {
        return ResponseEntity.ok(matchService.getJours());
    }

    @GetMapping("/jour")
    @Operation(summary = "Get all matches for a given date")
    public ResponseEntity<List<MatchDto>> getMatchesForDate(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate date) {
        return ResponseEntity.ok(matchService.getMatchesForDate(date));
    }

    @PutMapping("/{numero}/resultat")
    @PreAuthorize("hasRole('ADMIN')")
    @Operation(summary = "Record result for a match (ADMIN only)")
    public ResponseEntity<MatchDto> enregistrerResultat(
            @PathVariable Integer numero,
            @RequestBody ResultatRequest request) {
        return ResponseEntity.ok(matchService.enregistrerResultat(numero, request));
    }
}
