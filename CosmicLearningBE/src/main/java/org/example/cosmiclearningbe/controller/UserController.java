package org.example.cosmiclearningbe.controller;

import org.example.cosmiclearningbe.model.UserProfile;
import org.example.cosmiclearningbe.model.Users;

import org.example.cosmiclearningbe.service.UserProfileService;
import org.example.cosmiclearningbe.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Optional;

@RestController
public class UserController {

       @Autowired
       UserService service;

       @Autowired
       UserProfileService  profile_add_service;

       @PostMapping("/UserAuthentication")
       public ResponseEntity<?> checkEmailAndPassword(@RequestBody Users user){

           Boolean result = service.authenticateUser(user.getEmail(), user.getPassword());
           Optional<Users> UID = service.singleId(user.getEmail());
           Long UniqueId = UID.get().getUserID();
           System.out.println(UniqueId);

           if(result){

               return new ResponseEntity<>(UniqueId, HttpStatus.OK);
           } else {

               return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(null);
           }

       }

       @PostMapping("/addUser")
       public ResponseEntity<?> addNewUser(@RequestBody Users user){

           try {
               Users savedUser = service.addUser(user);
               UserProfile profile = new UserProfile();
               profile.setEmail(user.getEmail());
               profile.setUser(savedUser);
               profile.setName(user.getUserName());

               Optional<Users> UID = service.singleId(user.getEmail());
               Long UniqueId = UID.get().getUserID();
               System.out.println(UniqueId);
               profile_add_service.addUserProfileData(profile);
               return new ResponseEntity<>(UniqueId, HttpStatus.CREATED);

           } catch (Exception e) {
               return new ResponseEntity<>(e.getMessage(),HttpStatus.INTERNAL_SERVER_ERROR);
           }

       }


    @PutMapping("/updatePassword/{id}")
    public ResponseEntity<?> updatePassword(@PathVariable Long id,@RequestBody Users userPassword) {


        try{

            Optional<Users> user = service.getUpdatePasswordStatus(id,userPassword);

            return new ResponseEntity<>(user, HttpStatus.OK);

        } catch (Exception e){

            return new ResponseEntity<>(e.getMessage(),HttpStatus.INTERNAL_SERVER_ERROR);

        }

   }


    @DeleteMapping("/delete/{id}")
    public ResponseEntity<?> deleteUser(@PathVariable Long id){
        boolean deleted = service.deleteUser(id);
        if(deleted){
            return ResponseEntity.ok("User deleted successfully");
        } else {
            return ResponseEntity.badRequest().body("User not found");
        }
    }

    @PatchMapping("/push/{id}")
    public ResponseEntity<Users> togglePush(@PathVariable Long id){
        return service.togglePushNotification(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PatchMapping("/dnd/{id}")
    public ResponseEntity<Users> toggleDND(@PathVariable Long id){
        return service.toggleDoNotDisturb(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/{id}")
    public ResponseEntity<Users> getUser(@PathVariable Long id){
        return service.getUser(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }
}


