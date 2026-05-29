package be.pwarnon.worldcup.repository;

import be.pwarnon.worldcup.repository.entity.Equipe;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface EquipeRepository extends JpaRepository<Equipe, Long> {
    Optional<Equipe> findByCode(String code);
}
