package com.flightdb.Backend.controller;

import com.flightdb.Backend.entity.Airport;
import com.flightdb.Backend.repository.AirportRepository;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@CrossOrigin(origins = "*")  // Allows front-end to fetch from any origin
public class AirportController {

    private final AirportRepository airportRepository;

    // Constructor injection of repository
    public AirportController(AirportRepository airportRepository) {
        this.airportRepository = airportRepository;
    }

    // GET /airports
    @GetMapping("/airports")
    public List<Airport> getAllAirports() {
        return airportRepository.findAll();
    }
}