package org.example.cosmiclearningbe.model;

import com.fasterxml.jackson.annotation.JsonBackReference;
import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import org.example.cosmiclearningbe.model.Users;

@Entity
public class Bookmark {

    @Id
    private Long articleId;
    private String title;
    private String imageUrl;
    private String url;

    @ManyToOne
    @JoinColumn(name = "userID")
    @JsonIgnore
    private Users user;

    // Getters & setters
    public Users getUser() { return user; }
    public void setUser(Users user) { this.user = user; }

    public Long getArticleId() { return articleId; }
    public void setArticleId(Long articleId) { this.articleId = articleId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getUrl() { return url; }
    public void setUrl(String url) { this.url = url; }
}