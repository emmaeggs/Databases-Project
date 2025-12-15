package com.flightdb.Backend.repository;

import com.flightdb.Backend.entity.Airline;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AirlineRepository extends JpaRepository<Airline, Integer> {
}