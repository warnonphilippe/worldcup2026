package be.pwarnon.worldcup.web.dto;

import be.pwarnon.worldcup.repository.entity.Phase;

/**
 * Un jour ayant des matches, avec sa phase « dominante » (la plus avancée du jour),
 * utilisée pour la navigation par tour côté frontend.
 */
public record JourDto(String date, Phase phase) {}
