package org.example.cosmiclearningbe.model;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;
import lombok.Getter;

import java.util.Arrays;


@Entity
public class UserProfile {

    @Lob
    @Column(columnDefinition = "LONGBLOB")
    private byte[] imageUrl;
    @Getter
    private String name;

    private String email;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int profileId;
    private int favourites;
    private int bookmarks;

    @OneToOne
    @JoinColumn(name = "userID")
    @JsonIgnore
    Users foreignUserId;

    public UserProfile(){}

    public UserProfile(int profileId, byte[] imageUrl, String name, String email, int favourites, int bookmarks,Users foreignUserId) {
        this.imageUrl = imageUrl;
        this.profileId = profileId;
        this.name = name;
        this.email = email;
        this.favourites = favourites;
        this.bookmarks = bookmarks;
        this.foreignUserId = foreignUserId;
    }

    public byte[] getImageUrl() {
        return imageUrl;
    }

    public Users getUser(){

        return foreignUserId;
    }
    public void setImageUrl(byte[] imageUrl) {
        this.imageUrl = imageUrl;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public int getFavourites() {
        return favourites;
    }

    public void setFavourites(int favourites) {
        this.favourites = favourites;
    }

    public int getBookmarks() {
        return bookmarks;
    }

    public void setBookmarks(int bookmarks) {
        this.bookmarks = bookmarks;
    }

    public void setUser(Users foreignUserId){

        this.foreignUserId = foreignUserId;
    }

    public int getProfileId() {
        return profileId;
    }

    public void setProfileId(int profileId) {
        this.profileId = profileId;
    }

    @Override
    public String toString() {
        return "UserProfile{" +
                "imageUrl='" + Arrays.toString(imageUrl) + '\'' +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", favourites=" + favourites +
                ", bookmarks=" + bookmarks +
                '}';
    }

}
