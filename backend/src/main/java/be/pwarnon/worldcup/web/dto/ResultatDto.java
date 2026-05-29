package be.pwarnon.worldcup.web.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;

/** Saisie/correction du résultat d'un seul match. */
public record ResultatDto(
        @NotNull @Min(0) Integer score1,
        @NotNull @Min(0) Integer score2
) {}
