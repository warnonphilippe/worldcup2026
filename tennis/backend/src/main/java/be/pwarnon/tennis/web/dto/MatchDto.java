package be.pwarnon.tennis.web.dto;

import be.pwarnon.tennis.repository.entity.Categorie;
import be.pwarnon.tennis.repository.entity.Phase;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class MatchDto {

    private Integer numero;
    private Phase phase;
    private Categorie categorie;
    private JoueurDto joueur1;
    private JoueurDto joueur2;
    private String terrain;
    private String dateMatch; // ISO string
    private String score;
    private JoueurDto vainqueur;
    private boolean joue;
}
