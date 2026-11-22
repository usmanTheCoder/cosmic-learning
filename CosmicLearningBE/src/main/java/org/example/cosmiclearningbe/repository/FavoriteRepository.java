package org.example.cosmiclearningbe.repository;

import org.example.cosmiclearningbe.model.Favorite;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.Optional;

import java.util.List;

@Repository
public interface FavoriteRepository extends JpaRepository<Favorite, Long> {

    List<Favorite> findByUser_UserID(Long id);
    int countByUser_UserID(Long id);

    Optional<Favorite> findByUser_UserIDAndPlanetName(Long userId, String planetName);
}