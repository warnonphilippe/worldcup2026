package be.pwarnon.worldcup.web.dto;

import java.util.List;

/**
 * Matches d'une journée, regroupés par groupe (phase de groupes) et, à part, les matches
 * de phase finale éventuels du même jour.
 */
public record MatchJourDto(
        String date,
        List<GroupeMatchesDto> groupes,
        List<MatchDto> phaseFinale
) {}
