package com.vsu.Entity;

public class Car {
    private long id;
    private String number;
    private int year;
    private String vehiclePassport;
    private String vehicleRegistration;
    private long profileId;

    public long getId() {
        return id;
    }

    public void setId(long id) {
        this.id = id;
    }

    public String getNumber() {
        return number;
    }

    public void setNumber(String number) {
        this.number = number;
    }

    public int getYear() {
        return year;
    }

    public void setYear(int year) {
        this.year = year;
    }

    public String getVehiclePassport() {
        return vehiclePassport;
    }

    public void setVehiclePassport(String vehiclePassport) {
        this.vehiclePassport = vehiclePassport;
    }

    public String getVehicleRegistration() {
        return vehicleRegistration;
    }

    public void setVehicleRegistration(String vehicleRegistration) {
        this.vehicleRegistration = vehicleRegistration;
    }

    public long getProfileId() {
        return profileId;
    }

    public void setProfileId(long profileId) {
        this.profileId = profileId;
    }
}