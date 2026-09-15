package org.example.cosmiclearningbe.model;

import jakarta.persistence.*;

@Entity
public class Planet {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String name;

    private double mass;

    private double gravity;

    private double rotationSpeed;

    public Planet() {}

    public Planet(String name, double mass, double gravity, double rotationSpeed) {
        this.name = name;
        this.mass = mass;
        this.gravity = gravity;
        this.rotationSpeed = rotationSpeed;
    }

    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public double getMass() {
        return mass;
    }

    public double getGravity() {
        return gravity;
    }

    public double getRotationSpeed() {
        return rotationSpeed;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setMass(double mass) {
        this.mass = mass;
    }

    public void setGravity(double gravity) {
        this.gravity = gravity;
    }

    public void setRotationSpeed(double rotationSpeed) {
        this.rotationSpeed = rotationSpeed;
    }
}