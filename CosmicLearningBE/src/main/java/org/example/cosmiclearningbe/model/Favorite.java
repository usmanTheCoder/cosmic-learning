package org.example.cosmiclearningbe.model;

import com.fasterxml.jackson.annotation.JsonIgnore;
import jakarta.persistence.*;

@Entity
public class Favorite {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;


    @ManyToOne
    @JoinColumn(name = "userID")
    @JsonIgnore
    private Users user;

    private String planetName;

    public Favorite() {}

    public Favorite(String planetName) {
        this.planetName = planetName;
    }

    public Long getId() {
        return id;
    }

    public String getPlanetName() {
        return planetName;
    }

    public Users getUser() {
        return user;
    }

    public void setUser(Users user) {
        this.user = user;
    }

    public void setPlanetName(String planetName) {
        this.planetName = planetName;
    }

    public void setId(Long id) {
        this.id = id;
    }
}