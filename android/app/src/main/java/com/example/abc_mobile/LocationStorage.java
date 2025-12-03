package com.example.abc_mobile;

import android.content.Context;
import android.content.SharedPreferences;

import com.example.abc_mobile.LocationLog;
import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;

import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;

public class LocationStorage {

    private static final String PREF = "location_cache";
    private static final String KEY = "pending_logs";

    private static final Gson gson = new Gson();

    public static void saveLogs(Context ctx, List<LocationLog> logs) {
        SharedPreferences sp = ctx.getSharedPreferences(PREF, Context.MODE_PRIVATE);
        String json = gson.toJson(logs);
        sp.edit().putString(KEY, json).apply();
    }

    public static List<LocationLog> loadLogs(Context ctx) {
        SharedPreferences sp = ctx.getSharedPreferences(PREF, Context.MODE_PRIVATE);
        String json = sp.getString(KEY, null);

        if (json == null) return new ArrayList<>();

        Type listType = new TypeToken<List<LocationLog>>() {}.getType();
        return gson.fromJson(json, listType);
    }

    public static void clear(Context ctx) {
        SharedPreferences sp = ctx.getSharedPreferences(PREF, Context.MODE_PRIVATE);
        sp.edit().remove(KEY).apply();
    }
}
