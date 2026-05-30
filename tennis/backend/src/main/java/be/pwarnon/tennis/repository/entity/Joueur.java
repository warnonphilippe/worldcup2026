package be.pwarnon.tennis.repository.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "joueur")
@Getter
@Setter
@NoArgsConstructor
public class Joueur {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String prenom;

    @Column(nullable = false)
    private String nom;

    private String nationalite;

    @Column(length = 3)
    private String code;

    private String drapeau;

    private Integer classement;

    @Column(nullable = true)
    private Integer teteDeSerie;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Categorie categorie;
}
