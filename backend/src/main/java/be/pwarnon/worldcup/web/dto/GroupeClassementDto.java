package be.pwarnon.worldcup.web.dto;

import java.util.List;

/**
 * Standings of one group, rows ordered from 1st to 4th.
 * {@code simule} is true when the ordering comes from a user override rather than real results.
 */
public record GroupeClassementDto(
        Long groupeId,
        String lettre,
        boolean simule,
        List<ClassementLigneDto> classement
) {}
