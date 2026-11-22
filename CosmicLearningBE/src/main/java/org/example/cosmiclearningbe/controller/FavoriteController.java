package org.example.cosmiclearningbe.controller;

import org.example.cosmiclearningbe.model.Favorite;
import org.example.cosmiclearningbe.service.FavoriteService;
import org.hibernate.DuplicateMappingException;
import org.hibernate.NonUniqueResultException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.HttpServerErrorException;

import java.util.List;
import java.util.Map;

@RestController
@CrossOrigin
public class FavoriteController {

    @Autowired
    FavoriteService service;

    @PostMapping("/api/favorites/{id}")
    public ResponseEntity<?> saveFavorite(@PathVariable Long id ,@RequestBody Map<String,String> body){


      try{

          String planetName = body.get("planetName");

          Favorite favorites = service.saveFavorite(id, planetName);

          return new ResponseEntity<>(favorites, HttpStatus.OK);

      }  catch(IllegalStateException e){

          return new ResponseEntity<>(e.getMessage(), HttpStatus.CONFLICT);

      } catch(HttpServerErrorException.InternalServerError e){

          return new ResponseEntity<>(e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
      }
    }

    @GetMapping("/favorites/get/{id}")
    public List<Favorite> getFavorites(@PathVariable Long id){

        return service.getAllFavorites(id);
    }

    @DeleteMapping("/deleteFavorites/{planetName}/{id}")
    public ResponseEntity<?> deleteFavorite(
            @PathVariable String planetName,
            @PathVariable Long id){

        service.deleteFavorite(id, planetName);

        return ResponseEntity.ok("Favorite removed successfully");
    }

}