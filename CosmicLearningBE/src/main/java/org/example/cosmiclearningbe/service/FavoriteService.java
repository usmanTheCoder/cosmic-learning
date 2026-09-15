package org.example.cosmiclearningbe.service;

import org.example.cosmiclearningbe.model.Favorite;
import org.example.cosmiclearningbe.model.UserProfile;
import org.example.cosmiclearningbe.model.Users;
import org.example.cosmiclearningbe.repository.FavoriteRepository;
import org.example.cosmiclearningbe.repository.UserProfileRepo;
import org.example.cosmiclearningbe.repository.UserRepos;
import org.hibernate.NonUniqueResultException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class FavoriteService {

    @Autowired
    FavoriteRepository repository;


    @Autowired
    UserRepos userRepository;



    @Autowired
    UserProfileRepo profileRepository;

    public Favorite saveFavorite(Long id, String planetName){

        Users findUser = userRepository.findByUserID(id)
                .orElseThrow(() -> new RuntimeException("User not found"));


       Optional<Favorite> checkDuplicate = repository.findByUser_UserIDAndPlanetName(id, planetName);

       if(checkDuplicate.isPresent()){

           throw new IllegalStateException("favorite already present");

       }

        Favorite favorite = new Favorite();
        favorite.setUser(findUser);
        favorite.setPlanetName(planetName);

        Favorite savedFavorite = repository.save(favorite);

        int favoriteCount = repository.countByUser_userID(id);

        UserProfile profile = profileRepository
                .findByForeignUserId_UserID(id)
                .orElseThrow(() -> new RuntimeException("profile not found"));

        profile.setFavourites(favoriteCount);

        profileRepository.save(profile);

        return savedFavorite;

    }

    public List<Favorite> getAllFavorites(Long id){

        userRepository.findByUserID(id).orElseThrow(() ->
                new RuntimeException("User not found")
        );

        return repository.findByUser_userID(id);
    }


    public void deleteFavorite(Long userId, String planetName){

        Favorite favorite = repository
                .findByUser_UserIDAndPlanetName(userId, planetName)
                .orElseThrow(() ->
                        new RuntimeException("Favorite not found"));

        repository.delete(favorite);

        int count = repository.countByUser_userID(userId);

        UserProfile profile = profileRepository
                .findByForeignUserId_UserID(userId)
                .orElseThrow(() ->
                        new RuntimeException("Profile not found"));

        profile.setFavourites(count);

        profileRepository.save(profile);
    }

}