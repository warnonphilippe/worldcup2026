package be.pwarnon.worldcup.repository;

import be.pwarnon.worldcup.repository.entity.Groupe;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface GroupeRepository extends JpaRepository<Groupe, Long> {
    Optional<Groupe> findByLettre(String lettre);
}
