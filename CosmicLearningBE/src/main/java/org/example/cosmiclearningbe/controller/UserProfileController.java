package org.example.cosmiclearningbe.controller;

import org.example.cosmiclearningbe.model.UserProfile;
import org.example.cosmiclearningbe.repository.UserProfileRepo;
import org.example.cosmiclearningbe.service.UserProfileService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.Optional;


@RestController
@CrossOrigin
public class UserProfileController {

    @Autowired
    UserProfileService profileService;

    @GetMapping("/profile/{userId}")
    public ResponseEntity<UserProfile> getProfile(@PathVariable Long userId){

        UserProfile profile = profileService.userDetails(userId);

        return ResponseEntity.ok(profile);
    }

    @PutMapping(path = "/profile/update/{id}",consumes = { MediaType.MULTIPART_FORM_DATA_VALUE })
    public ResponseEntity<?> updateProfile(@PathVariable Long id,
                                           @RequestPart("imageUrl") MultipartFile imageUrl) {
       try{

           System.out.println("the id is: "+id);
         UserProfile updatedProfile = profileService.updateProfileImage(id, imageUrl.getBytes());

         return new ResponseEntity<>(updatedProfile, HttpStatus.OK);

       } catch (Exception e){

           return new ResponseEntity<>(e.getMessage(),HttpStatus.INTERNAL_SERVER_ERROR);

       }

    }
    @PutMapping(path = "/profile/updateData/{id}")
    public ResponseEntity<?> updateProfileData(@PathVariable Long id, @RequestBody UserProfile update){

        try{

            UserProfile updateData = profileService.updateProfileDataService(id, update);

            return new ResponseEntity<>(updateData, HttpStatus.OK);

        } catch(Exception e){

            return new ResponseEntity<>(e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }

    }

    @GetMapping("/profile/image/{id}")
    public ResponseEntity<byte[]> getProfileImage(@PathVariable Long id) {

        UserProfile profile = profileService.findImageUsingId(id);

        return ResponseEntity.ok()
                .body(profile.getImageUrl());
    }




}
