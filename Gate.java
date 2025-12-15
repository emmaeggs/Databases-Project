package com.flightdb.Backend.entity;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "Gate")
public class Gate {

    @Id
    private int gate_id;

    private String gate_number;
    private String terminal;
    private int airport_id;

    public Gate() {}

    public int getGate_id() {
        return gate_id;
    }

    public void setGate_id(int gate_id) {
        this.gate_id = gate_id;
    }

    public String getGate_number() {
        return gate_number;
    }

    public void setGate_number(String gate_number) {
        this.gate_number = gate_number;
    }

    public String getTerminal() {
        return terminal;
    }

    public void setTerminal(String terminal) {
        this.terminal = terminal;
    }

    public int getAirport_id() {
        return airport_id;
    }

    public void setAirport_id(int airport_id) {
        this.airport_id = airport_id;
    }
}