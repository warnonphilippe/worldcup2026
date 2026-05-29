package be.pwarnon.worldcup.web.dto;

/**
 * One row of a group standings table.
 */
public record ClassementLigneDto(
        int position,
        EquipeDto equipe,
        int joues,
        int gagnes,
        int nuls,
        int perdus,
        int butsPour,
        int butsContre,
        int difference,
        int points
) {}
