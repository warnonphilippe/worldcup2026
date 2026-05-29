package be.pwarnon.worldcup.repository;

import be.pwarnon.worldcup.repository.entity.Match;
import be.pwarnon.worldcup.repository.entity.Phase;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

public interface MatchRepository extends JpaRepository<Match, Long> {

    Optional<Match> findByNumero(Integer numero);

    List<Match> findByPhaseOrderByNumeroAsc(Phase phase);

    List<Match> findByGroupeLettreOrderByNumeroAsc(String lettre);

    List<Match> findAllByOrderByNumeroAsc();

    List<Match> findByDateMatchBetweenOrderByNumeroAsc(LocalDateTime debut, LocalDateTime fin);

    /** Dates/heures distinctes programmées (les jours en sont dérivés côté service). */
    @Query("select distinct m.dateMatch from Match m where m.dateMatch is not null order by m.dateMatch")
    List<LocalDateTime> findDatesProgrammees();
}
