package com.example.abc_mobile;

import android.Manifest;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.location.Location;
import android.os.Build;
import android.os.IBinder;
import android.os.Looper;

import androidx.annotation.Nullable;
import androidx.core.app.NotificationCompat;

import com.google.android.gms.location.*;
import com.google.android.gms.location.FusedLocationProviderClient;
import com.google.gson.Gson;

import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;

public class LocationService extends Service {

    private static final String CHANNEL_ID = "location_channel";
    private FusedLocationProviderClient fusedClient;
    private LocationRequest locationRequest;
    private boolean isUploading = false;

    @Override
    public void onCreate() {
        setupLocationRequest();
        fusedClient = LocationServices.getFusedLocationProviderClient(this);
        createNotificationChannel();
    }

    private void setupLocationRequest() {
        locationRequest = LocationRequest.create()
                .setInterval(1 * 60 * 1000)         // 5 minutes
                .setFastestInterval(1 * 60 * 1000)
                .setSmallestDisplacement(1)       // 10 meters
                .setPriority(LocationRequest.PRIORITY_HIGH_ACCURACY);
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {

        Notification notification = new NotificationCompat.Builder(this, CHANNEL_ID)
                .setContentTitle("Tracking Location")
                .setContentText("Service running")
                .setSmallIcon(android.R.drawable.ic_menu_mylocation)
                .build();

        startForeground(1, notification);

        startLocationUpdates();

        return START_STICKY;
    }

    private void startLocationUpdates() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            if (checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION)
                    != PackageManager.PERMISSION_GRANTED)
                return;
        }

        fusedClient.requestLocationUpdates(locationRequest,
                new LocationCallback() {
                    @Override
                    public void onLocationResult(LocationResult result) {
                        Location loc = result.getLastLocation();
                        if (loc != null)
                            sendLocationToServer(loc.getLatitude(), loc.getLongitude());
                    }
                }, Looper.getMainLooper());
    }

    private void sendLocationToServer(double lat, double lng) {
        int userId = CredentialsStore.getUserId(this);

        if (userId == 0) return;
        List<LocationLog> pendingLogs = LocationStorage.loadLogs(this);
        pendingLogs.add(new LocationLog(userId,lat,lng));
        LocationStorage.saveLogs(this, pendingLogs);
        tryUploadAll(pendingLogs);
    }

    private void createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationChannel channel = new NotificationChannel(
                    CHANNEL_ID, "Location Tracking", NotificationManager.IMPORTANCE_LOW);
            ((NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE))
                    .createNotificationChannel(channel);
        }
    }

    private void tryUploadAll(List<LocationLog> pendingLogs) {
        synchronized (this) {
            if (isUploading) return;
            isUploading = true;
        }

        new Thread(() -> {

            boolean success = uploadLogList(pendingLogs);

            if (success) {
                synchronized (pendingLogs) {
                    pendingLogs.clear();
                    LocationStorage.clear(this); // CLEARS MEMORY
                }
            }

            isUploading = false;
        }).start();
    }

    private boolean uploadLogList(List<LocationLog> logs) {
        try {
            URL url = new URL("https://abcemballuxe.complexpay.ca/api/users/createlocation");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();

            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true);

            String json = new Gson().toJson(logs);

            conn.getOutputStream().write(json.getBytes());

            int code = conn.getResponseCode();

            return code >= 200 && code < 300;

        } catch (Exception ex) {
            ex.printStackTrace();
            return false;
        }
    }


    @Nullable
    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }
}
