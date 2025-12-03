package com.example.abc_mobile;

import android.content.Intent;
import android.os.Build;
import android.os.Bundle;

import androidx.annotation.NonNull;

import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

public class MainActivity extends FlutterActivity {

    private static final String CHANNEL = "com.example.abc_mobile/auth";

    @Override
    public void configureFlutterEngine(@NonNull FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
//        startBackgroundService();

        new MethodChannel(flutterEngine.getDartExecutor(), CHANNEL)
                .setMethodCallHandler((call, result) -> {

                    if (call.method.equals("login")) {
                        String userId = call.argument("userId");
                        assert userId != null;
                        CredentialsStore.save(this, Integer.parseInt(userId));
                        startBackgroundService();
                        result.success(true);
                    }
                });
    }

    private void startBackgroundService() {
        Intent service = new Intent(this, LocationService.class);

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
            this.startForegroundService(service);
        else
            this.startService(service);
    }
}
