package com.example.abc_mobile;

public class LocationLog {
    public int userId;
    public double latitude;
    public double longitude;
    public long recordedAt;

    public LocationLog(int userId, double latitude, double longitude) {
        this.userId = userId;
        this.latitude = latitude;
        this.longitude = longitude;
        this.recordedAt =  System.currentTimeMillis();;
    }
}
