package be.pwarnon.worldcup.web.dto;

import java.util.List;
import java.util.Map;

/**
 * Input of a simulation. Nothing is persisted.
 *
 * @param ordresGroupes optional per-group ordering override (drag &amp; drop). Key = group letter,
 *                      value = team ids from 1st to 4th. Groups not present keep their real standings.
 * @param vainqueurs    optional manual winner picks for knockout matches whose result is unknown.
 *                      Key = match numero, value = chosen team id.
 */
public record SimulationRequestDto(
        Map<String, List<Long>> ordresGroupes,
        Map<Integer, Long> vainqueurs
) {
    public SimulationRequestDto {
        if (ordresGroupes == null) {
            ordresGroupes = Map.of();
        }
        if (vainqueurs == null) {
            vainqueurs = Map.of();
        }
    }
}
