package com.flightdb.Backend.repository;

import com.flightdb.Backend.entity.Gate;
import org.springframework.data.jpa.repository.JpaRepository;

public interface GateRepository extends JpaRepository<Gate, Integer> {
}