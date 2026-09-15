package org.example.cosmiclearningbe.controller;

import org.example.cosmiclearningbe.model.Planet;
import org.example.cosmiclearningbe.service.PlanetService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/planets")
@CrossOrigin(origins = "*")
public class PlanetController {

    private final PlanetService planetService;

    public PlanetController(PlanetService planetService) {
        this.planetService = planetService;
    }

    @GetMapping("/getPlanets/api")
    public List<Planet> getAllPlanets() {
        return planetService.getAllPlanets();
    }

    @PostMapping
    public Planet createPlanet(@RequestBody Planet planet) {
        return planetService.savePlanet(planet);
    }



}