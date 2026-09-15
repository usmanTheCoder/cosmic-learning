package org.example.cosmiclearningbe.service;

import org.example.cosmiclearningbe.model.Planet;
import org.example.cosmiclearningbe.repository.PlanetRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PlanetService {

    private final PlanetRepository repository;

    public PlanetService(PlanetRepository repository) {
        this.repository = repository;
    }

    public List<Planet> getAllPlanets() {
        return repository.findAll();
    }

    public Planet savePlanet(Planet planet) {
        return repository.save(planet);
    }
}