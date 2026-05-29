package be.pwarnon.worldcup.web.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;

/**
 * One entry of a bulk result import.
 */
public record ResultatImportDto(
        @NotNull Integer matchNumero,
        @NotNull @Min(0) Integer score1,
        @NotNull @Min(0) Integer score2
) {}
