package be.pwarnon.worldcup.service;

import be.pwarnon.worldcup.web.dto.BracketDto;
import be.pwarnon.worldcup.web.dto.GroupeClassementDto;
import be.pwarnon.worldcup.web.dto.SimulationRequestDto;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Orchestrates a simulation: applies the requested group-ordering overrides and manual winner
 * picks, then returns the resulting standings and bracket. Nothing is persisted.
 */
@Service
public class SimulationService {

    private final ClassementService classementService;
    private final BracketService bracketService;

    public SimulationService(ClassementService classementService, BracketService bracketService) {
        this.classementService = classementService;
        this.bracketService = bracketService;
    }

    public record SimulationResultDto(List<GroupeClassementDto> groupes, BracketDto bracket) {}

    @Transactional(readOnly = true)
    public SimulationResultDto simuler(SimulationRequestDto request) {
        List<GroupeClassementDto> groupes = classementService.classements(request.ordresGroupes());
        BracketDto bracket = bracketService.bracket(request.ordresGroupes(), request.vainqueurs());
        return new SimulationResultDto(groupes, bracket);
    }
}
