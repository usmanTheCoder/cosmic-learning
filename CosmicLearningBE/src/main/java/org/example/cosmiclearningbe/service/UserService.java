package org.example.cosmiclearningbe.service;

import org.example.cosmiclearningbe.model.Users;
import org.example.cosmiclearningbe.repository.UserRepos;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.orm.jpa.JpaObjectRetrievalFailureException;
import org.springframework.stereotype.Component;
import java.util.*;
import java.sql.SQLException;
import java.util.Optional;

@Component
public class UserService {

   @Autowired
   UserRepos repos;

   public Boolean authenticateUser(String email, String password){
       Optional<Users> user = repos.findByEmail(email);
       return user.isPresent() && password != null && password.equals(user.get().getPassword());
   }

   public Users addUser(Users user){

     try{
         UUID uuid = UUID.randomUUID();
         // Keep ID within JavaScript safe integer range (< 2^53) for web compatibility
         Long uniqueNumber = Math.abs(uuid.getMostSignificantBits()) % 999_999_999L;

         user.setUserID(uniqueNumber);

        return repos.save(user);
     } catch (Exception exception){
         exception.printStackTrace();
        return null;
     }

   }

   public Optional<Users> singleId(String email){

      return repos.findByEmail(email);

   }

   public Optional<Users> getUpdatePasswordStatus(Long id, Users userPassword) {

        Optional<Users> user = repos.findByUserID(id);
       System.out.println(userPassword.getPassword());
       user.ifPresent(users ->{
           users.setPassword(userPassword.getPassword());
           repos.save(users);
       } );

        return user;
    }


    public boolean deleteUser(Long id) {
        if(repos.existsById(id)){
            repos.deleteById(id);
            return true;
        }
        return false;
    }

    public Optional<Users> togglePushNotification(Long id) {
        return repos.findById(id).map(user -> {
            user.setPushNotifications(!user.isPushNotifications());
            return repos.save(user);
        });
    }

    public Optional<Users> toggleDoNotDisturb(Long id) {
        return repos.findById(id).map(user -> {
            user.setDoNotDisturb(!user.isDoNotDisturb());
            return repos.save(user);
        });
    }

    public Optional<Users> getUser(Long id){
        return repos.findById(id);
    }

}
