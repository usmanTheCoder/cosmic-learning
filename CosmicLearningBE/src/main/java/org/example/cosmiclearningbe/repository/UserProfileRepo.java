package org.example.cosmiclearningbe.repository;

import org.example.cosmiclearningbe.model.UserProfile;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.stream.Stream;

@Repository
public interface UserProfileRepo extends JpaRepository<UserProfile,Integer> {


    Optional<UserProfile> findByForeignUserId_UserID(Long userID);


}
