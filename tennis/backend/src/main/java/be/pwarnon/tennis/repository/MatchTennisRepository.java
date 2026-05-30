package be.pwarnon.tennis.repository;

import be.pwarnon.tennis.repository.entity.Categorie;
import be.pwarnon.tennis.repository.entity.MatchTennis;
import be.pwarnon.tennis.repository.entity.Phase;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface MatchTennisRepository extends JpaRepository<MatchTennis, Long> {

    List<MatchTennis> findByCategorie(Categorie categorie);

    List<MatchTennis> findByCategorieAndPhase(Categorie categorie, Phase phase);

    Optional<MatchTennis> findByNumero(Integer numero);

    List<MatchTennis> findByDateMatchBetween(LocalDateTime start, LocalDateTime end);

    @Query("SELECT DISTINCT CAST(m.dateMatch AS date) FROM MatchTennis m WHERE m.dateMatch IS NOT NULL ORDER BY 1 ASC")
    List<java.time.LocalDate> findDistinctDatesByCategorie(Categorie categorie);
}
