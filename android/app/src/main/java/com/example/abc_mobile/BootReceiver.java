package com.example.abc_mobile;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;

public class BootReceiver extends BroadcastReceiver {

    @Override
    public void onReceive(Context context, Intent intent) {

        if (intent.getAction().equals(Intent.ACTION_BOOT_COMPLETED)) {

            // Only restart if user previously logged in
            if (CredentialsStore.getUserId(context) != 0) {

                Intent service = new Intent(context, LocationService.class);

                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O)
                    context.startForegroundService(service);
                else
                    context.startService(service);
            }
        }
    }
}
