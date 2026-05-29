package be.pwarnon.worldcup.web.dto;

import be.pwarnon.worldcup.repository.entity.Groupe;

import java.util.Comparator;
import java.util.List;

public record GroupeDto(Long id, String lettre, List<EquipeDto> equipes) {

    public static GroupeDto from(Groupe g) {
        return new GroupeDto(
                g.getId(),
                g.getLettre(),
                g.getEquipes().stream()
                        .sorted(Comparator.comparing(e -> e.getNom()))
                        .map(EquipeDto::from)
                        .toList());
    }
}
