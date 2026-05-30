package be.pwarnon.tennis.web.dto;

import be.pwarnon.tennis.repository.entity.Categorie;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class JoueurDto {

    private Long id;
    private String prenom;
    private String nom;
    private String nationalite;
    private String code;
    private String drapeau;
    private Integer classement;
    private Integer teteDeSerie;
    private Categorie categorie;
}
