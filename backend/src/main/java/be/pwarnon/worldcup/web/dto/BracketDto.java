package be.pwarnon.worldcup.web.dto;

import be.pwarnon.worldcup.repository.entity.Phase;

import java.util.List;
import java.util.Map;

/**
 * The full knockout bracket, grouped by phase, with all slots resolved as far as the
 * current results (and any simulation overrides) allow.
 */
public record BracketDto(
        boolean simule,
        Map<Phase, List<MatchDto>> phases
) {}
