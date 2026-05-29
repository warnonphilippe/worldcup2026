package be.pwarnon.worldcup.repository.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * One of the 48 teams of the tournament.
 */
@Entity
@Table(name = "equipe")
@Getter
@Setter
@NoArgsConstructor
public class Equipe {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** FIFA 3-letter code, e.g. "BRA", "MEX". */
    @Column(nullable = false, unique = true, length = 3)
    private String code;

    @Column(nullable = false)
    private String nom;

    /** Confederation, e.g. UEFA, CONMEBOL, ... */
    @Column
    private String confederation;

    /** Flag reference (emoji, ISO code or URL). */
    @Column
    private String drapeau;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "groupe_id")
    private Groupe groupe;
}
