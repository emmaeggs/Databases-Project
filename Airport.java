package com.flightdb.Backend.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "Airport")
public class Airport {

    @Id
    private int airport_id;

    private String name;
    private String city;
    private String country;
    private String airport_code;

    // REQUIRED by JPA
    public Airport() {
    }

    // Optional constructor (helpful, not required)
    public Airport(int airport_id, String name, String city, String country, String airport_code) {
        this.airport_id = airport_id;
        this.name = name;
        this.city = city;
        this.country = country;
        this.airport_code = airport_code;
    }

    public int getAirport_id() {
        return airport_id;
    }

    public void setAirport_id(int airport_id) {
        this.airport_id = airport_id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getCountry() {
        return country;
    }

    public void setCountry(String country) {
        this.country = country;
    }

    public String getAirport_code() {
        return airport_code;
    }

    public void setAirport_code(String airport_code) {
        this.airport_code = airport_code;
    }
}