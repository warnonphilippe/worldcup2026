package be.pwarnon.tennis.web.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Map;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SimulationRequest {

    /**
     * Maps matchNumero -> joueurId (the simulated winner override).
     */
    private Map<Integer, Long> winnersOverrides;
}
