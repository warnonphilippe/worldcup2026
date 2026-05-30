package be.pwarnon.tennis.web.dto;

import be.pwarnon.tennis.repository.entity.Phase;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class TourDto {

    private Phase phase;
    private String phaseLibelle;
    private List<MatchDto> matches;
}
