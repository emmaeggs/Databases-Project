package com.flightdb.Backend.repository;

import com.flightdb.Backend.entity.Airport;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AirportRepository extends JpaRepository<Airport, Integer> {
}