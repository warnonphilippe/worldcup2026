package be.pwarnon.worldcup.web.dto;

import be.pwarnon.worldcup.repository.entity.Equipe;

public record EquipeDto(Long id, String code, String nom, String confederation, String drapeau) {

    public static EquipeDto from(Equipe e) {
        if (e == null) {
            return null;
        }
        return new EquipeDto(e.getId(), e.getCode(), e.getNom(), e.getConfederation(), e.getDrapeau());
    }
}
