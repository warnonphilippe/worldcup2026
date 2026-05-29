package be.pwarnon.worldcup.web.dto;

import java.util.List;

/** Matches d'un groupe pour une journée donnée. */
public record GroupeMatchesDto(String lettre, List<MatchDto> matches) {}
