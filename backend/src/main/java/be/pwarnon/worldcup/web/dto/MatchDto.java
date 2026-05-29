package be.pwarnon.worldcup.web.dto;

import be.pwarnon.worldcup.repository.entity.Phase;

/**
 * A match exposed to the client. For knockout matches whose participants are not yet
 * determined, {@code equipe1}/{@code equipe2} may be null and {@code label1}/{@code label2}
 * carry the human-readable placeholder (e.g. "1er Groupe A", "Vainqueur match 74").
 */
public record MatchDto(
        Long id,
        Integer numero,
        Phase phase,
        String groupeLettre,
        EquipeDto equipe1,
        EquipeDto equipe2,
        String label1,
        String label2,
        String stade,
        String ville,
        String dateMatch,
        Integer score1,
        Integer score2,
        boolean joue
) {}
