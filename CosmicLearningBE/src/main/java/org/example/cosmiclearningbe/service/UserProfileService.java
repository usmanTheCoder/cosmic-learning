package org.example.cosmiclearningbe.service;

import org.example.cosmiclearningbe.model.UserProfile;
import org.example.cosmiclearningbe.model.Users;
import org.example.cosmiclearningbe.repository.UserProfileRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Objects;
import java.util.Optional;
import java.util.stream.Stream;

@Component
public class UserProfileService {

  @Autowired
  UserProfileRepo profileRepo;


    public UserProfile userDetails(Long id){

      return profileRepo.findByForeignUserId_UserID(id).orElseThrow(() -> new RuntimeException("profile not found"));

    }

    public void addUserProfileData(UserProfile profile){

      profileRepo.save(profile);
    }


  public UserProfile updateProfileImage(Long id, byte[] imageData) {

  UserProfile existing = profileRepo.findByForeignUserId_UserID(id)
            .orElseThrow(() -> new RuntimeException("Profile not found"));

  existing.setImageUrl(imageData);

  return profileRepo.save(existing);

  }



    public UserProfile updateProfileDataService(Long id, UserProfile update) {

        UserProfile existing = profileRepo.findByForeignUserId_UserID(id)
                .orElseThrow(() -> new RuntimeException("Profile not found"));

        existing.setName(update.getName());
        existing.setEmail(update.getEmail());
        if (existing.getUser() != null) {
            existing.getUser().setUserName(update.getName());
            existing.getUser().setEmail(update.getEmail());
        }
        return profileRepo.save(existing);

    }

    public UserProfile findImageUsingId(Long id) {

        return profileRepo.findByForeignUserId_UserID(id)
                .orElseThrow(() -> new RuntimeException("Profile not found"));

    }


}
