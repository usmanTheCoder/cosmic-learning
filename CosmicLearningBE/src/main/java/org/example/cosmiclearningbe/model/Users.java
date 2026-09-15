package org.example.cosmiclearningbe.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonManagedReference;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.Setter;
import org.example.cosmiclearningbe.model.Bookmark;
import org.example.cosmiclearningbe.model.UserProfile;

import java.util.List;

@Entity
@Getter
@Setter
public class Users {

    @Id
    private Long userID;
    private String userName;
    private String password;
    private String email;

    @OneToOne(mappedBy = "foreignUserId", cascade = CascadeType.ALL)
    @JsonIgnore
    private UserProfile profile;

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
    @JsonIgnore
    private List<Bookmark> bookmarks;


    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL)
    @JsonIgnore
    private List<Favorite>  favorites;

    private boolean pushNotifications = true;
    private boolean doNotDisturb = false;

    public Users() {}

    public Users(Long userID, String userName, String password, String email) {
        this.userID = userID;
        this.userName = userName;
        this.password = password;
        this.email = email;
        this.pushNotifications = true;
        this.doNotDisturb = false;
    }
}