package org.example.cosmiclearningbe.repository;

import org.example.cosmiclearningbe.model.Planet;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PlanetRepository extends JpaRepository<Planet, Long> {
}