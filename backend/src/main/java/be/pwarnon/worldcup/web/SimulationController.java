package be.pwarnon.worldcup.web;

import be.pwarnon.worldcup.service.SimulationService;
import be.pwarnon.worldcup.service.SimulationService.SimulationResultDto;
import be.pwarnon.worldcup.web.dto.SimulationRequestDto;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/simulation")
@Tag(name = "Simulation", description = "Simulations sans persistance")
public class SimulationController {

    private final SimulationService simulationService;

    public SimulationController(SimulationService simulationService) {
        this.simulationService = simulationService;
    }

    @PostMapping
    @Operation(summary = "Simule classements de groupe et tableau d'après les overrides fournis")
    public SimulationResultDto simuler(@RequestBody SimulationRequestDto request) {
        return simulationService.simuler(request);
    }
}
