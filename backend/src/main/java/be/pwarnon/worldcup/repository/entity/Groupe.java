package be.pwarnon.worldcup.repository.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.ArrayList;
import java.util.List;

/**
 * One of the 12 groups (A..L), each holding 4 teams.
 */
@Entity
@Table(name = "groupe")
@Getter
@Setter
@NoArgsConstructor
public class Groupe {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    /** Group letter, A..L. */
    @Column(nullable = false, unique = true, length = 1)
    private String lettre;

    @OneToMany(mappedBy = "groupe", fetch = FetchType.LAZY)
    private List<Equipe> equipes = new ArrayList<>();
}
