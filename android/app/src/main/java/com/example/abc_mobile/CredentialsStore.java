package com.example.abc_mobile;

import android.content.Context;
import android.content.SharedPreferences;

public class CredentialsStore {
    private static final String PREF = "user_prefs";

    public static void save(Context ctx, int userId) {
        SharedPreferences sp = ctx.getSharedPreferences(PREF, Context.MODE_PRIVATE);
        sp.edit()
                .putInt("userId", userId)
                .apply();
    }

    public static int getUserId(Context ctx) {
        return ctx.getSharedPreferences(PREF, Context.MODE_PRIVATE)
                .getInt("userId", 0);
    }

}
