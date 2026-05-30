package be.pwarnon.tennis.web.controller;

import be.pwarnon.tennis.repository.entity.Categorie;
import be.pwarnon.tennis.service.BracketService;
import be.pwarnon.tennis.web.dto.SimulationRequest;
import be.pwarnon.tennis.web.dto.TourDto;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;
import java.util.List;

@RestController
@RequestMapping("/api/tableau")
@RequiredArgsConstructor
@Tag(name = "Tableau", description = "Bracket / draw endpoints")
public class BracketController {

    private final BracketService bracketService;

    @GetMapping
    @Operation(summary = "Get the full bracket for a category")
    public ResponseEntity<List<TourDto>> getTableau(
            @RequestParam Categorie categorie) {
        List<TourDto> bracket = bracketService.getBracket(categorie, Collections.emptyMap());
        return ResponseEntity.ok(bracket);
    }

    @PostMapping("/simulation")
    @Operation(summary = "Simulate bracket with winner overrides")
    public ResponseEntity<List<TourDto>> simulation(
            @RequestParam Categorie categorie,
            @RequestBody(required = false) SimulationRequest request) {
        var overrides = (request != null && request.getWinnersOverrides() != null)
                ? request.getWinnersOverrides()
                : Collections.<Integer, Long>emptyMap();
        List<TourDto> bracket = bracketService.getBracket(categorie, overrides);
        return ResponseEntity.ok(bracket);
    }
}
