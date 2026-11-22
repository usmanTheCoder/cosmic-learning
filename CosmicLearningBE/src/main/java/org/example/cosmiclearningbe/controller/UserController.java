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
@CrossOrigin
public class UserController {

       @Autowired
       UserService service;

       @Autowired
       UserProfileService  profile_add_service;

       @PostMapping("/UserAuthentication")
       public ResponseEntity<?> checkEmailAndPassword(@RequestBody Users user){
           if (user.getEmail() == null || user.getPassword() == null) {
               return new ResponseEntity<>("Email and password required", HttpStatus.BAD_REQUEST);
           }

           Boolean result = service.authenticateUser(user.getEmail(), user.getPassword());

           if (result) {
               Optional<Users> UID = service.singleId(user.getEmail());
               if (!UID.isPresent()) {
                   return ResponseEntity.status(HttpStatus.NOT_FOUND).body("User not found");
               }
               return new ResponseEntity<>(UID.get().getUserID(), HttpStatus.OK);
           } else {
               return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(null);
           }
       }

       @PostMapping("/addUser")
       public ResponseEntity<?> addNewUser(@RequestBody Users user){
           try {
               Users savedUser = service.addUser(user);
               if (savedUser == null) {
                   return new ResponseEntity<>("Failed to create user", HttpStatus.INTERNAL_SERVER_ERROR);
               }
               UserProfile profile = new UserProfile();
               profile.setEmail(user.getEmail());
               profile.setUser(savedUser);
               profile.setName(user.getUserName());
               profile_add_service.addUserProfileData(profile);

               Optional<Users> UID = service.singleId(user.getEmail());
               if (!UID.isPresent()) {
                   return new ResponseEntity<>("User created but ID not found", HttpStatus.INTERNAL_SERVER_ERROR);
               }
               return new ResponseEntity<>(UID.get().getUserID(), HttpStatus.CREATED);
           } catch (Exception e) {
               return new ResponseEntity<>(e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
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


