package be.pwarnon.worldcup.repository.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

/**
 * A single match of the tournament.
 *
 * <p>For group matches, {@link #equipe1} / {@link #equipe2} are set directly.
 * For knockout matches the participants are not necessarily known yet, so each side is
 * described by a textual <em>slot reference</em> that is resolved at runtime:</p>
 * <ul>
 *   <li>{@code 1A}..{@code 1L} : winner of group A..L</li>
 *   <li>{@code 2A}..{@code 2L} : runner-up of group A..L</li>
 *   <li>{@code 3ABCD...}        : best third-placed team among the listed groups (FIFA annex)</li>
 *   <li>{@code W74}             : winner of match number 74</li>
 * </ul>
 */
@Entity
@Table(name = "matche")
@Getter
@Setter
@NoArgsConstructor
public class Match {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** Official match number (stable identifier used by slot references). */
    @Column(nullable = false, unique = true)
    private Integer numero;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 16)
    private Phase phase;

    /** Non-null only for group-phase matches. */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "groupe_id")
    private Groupe groupe;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "equipe1_id")
    private Equipe equipe1;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "equipe2_id")
    private Equipe equipe2;

    /** Slot reference for side 1 (knockout only). */
    @Column(name = "slot1_ref", length = 16)
    private String slot1Ref;

    /** Slot reference for side 2 (knockout only). */
    @Column(name = "slot2_ref", length = 16)
    private String slot2Ref;

    @Column
    private String stade;

    @Column
    private String ville;

    @Column
    private LocalDateTime dateMatch;

    @Column
    private Integer score1;

    @Column
    private Integer score2;

    /** True once a real result has been recorded. */
    @Column(nullable = false)
    private boolean joue = false;
}
