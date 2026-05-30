package be.pwarnon.tennis.repository;

import be.pwarnon.tennis.repository.entity.Categorie;
import be.pwarnon.tennis.repository.entity.Joueur;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface JoueurRepository extends JpaRepository<Joueur, Long> {

    List<Joueur> findByCategorie(Categorie categorie);

    List<Joueur> findByCategorieOrderByTeteDeSerieAscClassementAsc(Categorie categorie);
}
