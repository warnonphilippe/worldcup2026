package be.pwarnon.worldcup.web;

import be.pwarnon.worldcup.service.BracketService;
import be.pwarnon.worldcup.web.dto.BracketDto;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/bracket")
@Tag(name = "Tableau final", description = "Tableau à élimination directe (R32 -> Finale)")
public class BracketController {

    private final BracketService bracketService;

    public BracketController(BracketService bracketService) {
        this.bracketService = bracketService;
    }

    @GetMapping
    @Operation(summary = "Tableau réel, résolu d'après les classements et résultats connus")
    public BracketDto bracket() {
        return bracketService.bracketReel();
    }
}
