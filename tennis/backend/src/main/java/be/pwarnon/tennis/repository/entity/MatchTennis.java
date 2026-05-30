package be.pwarnon.tennis.repository.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Table(name = "match_tennis")
@Getter
@Setter
@NoArgsConstructor
public class MatchTennis {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true, nullable = false)
    private Integer numero;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Phase phase;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private Categorie categorie;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "joueur1_id", nullable = true)
    private Joueur joueur1;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "joueur2_id", nullable = true)
    private Joueur joueur2;

    @Column(nullable = true)
    private String slot1Ref;

    @Column(nullable = true)
    private String slot2Ref;

    @Column(nullable = true)
    private String terrain;

    @Column(nullable = true)
    private LocalDateTime dateMatch;

    @Column(nullable = true)
    private String score;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "vainqueur_id", nullable = true)
    private Joueur vainqueur;

    @Column(nullable = false)
    private boolean joue = false;
}
