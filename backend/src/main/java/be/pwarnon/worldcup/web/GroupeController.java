package be.pwarnon.worldcup.web;

import be.pwarnon.worldcup.repository.GroupeRepository;
import be.pwarnon.worldcup.service.ClassementService;
import be.pwarnon.worldcup.service.MatchService;
import be.pwarnon.worldcup.web.dto.GroupeClassementDto;
import be.pwarnon.worldcup.web.dto.GroupeDto;
import be.pwarnon.worldcup.web.dto.MatchDto;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.web.bind.annotation.*;

import java.util.Comparator;
import java.util.List;

@RestController
@RequestMapping("/api/groupes")
@Tag(name = "Groupes", description = "Composition des groupes et classements")
public class GroupeController {

    private final GroupeRepository groupeRepository;
    private final ClassementService classementService;
    private final MatchService matchService;

    public GroupeController(GroupeRepository groupeRepository, ClassementService classementService,
                           MatchService matchService) {
        this.groupeRepository = groupeRepository;
        this.classementService = classementService;
        this.matchService = matchService;
    }

    @GetMapping
    @Operation(summary = "Liste des 12 groupes et leurs équipes")
    public List<GroupeDto> groupes() {
        return groupeRepository.findAll().stream()
                .sorted(Comparator.comparing(g -> g.getLettre()))
                .map(GroupeDto::from)
                .toList();
    }

    @GetMapping("/classements")
    @Operation(summary = "Classements réels de tous les groupes")
    public List<GroupeClassementDto> classements() {
        return classementService.classementsReels();
    }

    @GetMapping("/{lettre}/matches")
    @Operation(summary = "Matches d'un groupe")
    public List<MatchDto> matches(@PathVariable String lettre) {
        return matchService.matchesGroupe(lettre.toUpperCase());
    }
}
