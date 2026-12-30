package com.blooddonor.model;

import java.time.LocalDate;

public class BloodRequest {

    public int requestId;
    public String patientName;
    public String bloodGroup;
    public String location;
    public String status;
    public int unitsRequired;
    public LocalDate requestDate;

}