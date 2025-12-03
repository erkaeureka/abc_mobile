// import 'dart:io' as html;

import 'package:abc_mobile/objects/auth.dart';
import 'package:abc_mobile/service/auth.dart';
import 'package:flutter/foundation.dart' hide Category;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

// String get clientId => WebInstallId.getOrCreate();
// final baseUrl = 'https://localhost:7036';
// final baseAuthUrl = 'https://localhost:7036/api/auth';
final baseUrl = 'https://abcemballuxe.complexpay.ca';
final baseAuthUrl = 'https://abcemballuxe.complexpay.ca/api/auth';

Map<String, String> getHttpHeader() {
  return {
    'Content-Type': 'application/json',
    'Authorization': "Bearer ${auth().response?.accessToken}",
    'X-Client-Id': 'mobile_device',
  };
}

Map<String, String> getAudioHeader() {
  return {
    'Content-Type': 'audio/mpeg',
    'Authorization': "Bearer ${auth().response!.accessToken}",
    'X-Client-Id': auth().clientId,
  };
}

final httpClient = http.Client();

final dio = Dio(
  BaseOptions(
    baseUrl: "$baseUrl/api", // <- change
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 60),
  ),
);

Future<bool> _refreshTokens() async {
  final refreshToken = auth().response!.accessToken;
  if (refreshToken == null) return false;

  final resp = await httpClient.post(
    Uri.parse('$baseUrl/api/auth/refresh'),
    headers: {
      'Content-Type': 'application/json',
      'X-Client-Id': auth().clientId,
    },
  );

  if (resp.statusCode == 200) {
    final data = jsonDecode(resp.body) as Map<String, dynamic>;
    final newAccess = data['accessToken'] as String?;
    final newRefresh = (data['refreshToken'] as String?) ?? refreshToken;
    if (newAccess == null) return false;

    await auth().saveTokens(accessToken: newAccess);
    return true;
  }

  return false;
}

Future<bool> refreshTokensDedup(int statusCode) async {
  if (statusCode == 419) {
    var isUpdated = await _refreshTokens();
    if (!isUpdated) {
      auth().signOut();
    }
    return isUpdated;
  } else {
    return false;
  }
}

Future<bool> postSignOut() async {
  try {
    final response = await httpClient.post(
      Uri.parse("$baseAuthUrl/signout"),
      headers: getHttpHeader(),
    );
    if (response.statusCode == 200) {
      return true;
    } else if (response.statusCode == 419 || response.statusCode == 440) {
      var isUpdated = await refreshTokensDedup(response.statusCode);
      if (isUpdated) {
        return postSignOut();
      } else {
        return false;
      }
    }
    return false;
  } catch (e) {
    print("❌ Error: $e");
    return false;
  }
}

Future<AuthResponse?> postGoogleAuth(String googleToken) async {
  try {
    final response = await httpClient.post(
      Uri.parse('$baseUrl/api/auth/google'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'AccessToken': googleToken,
        'ClientId': auth().clientId,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("✅ Success 11: ${response.statusCode}, ${response.body}");
      final decoded = json.decode(response.body);
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('auth', response.body);
      return AuthResponse.fromJson(decoded);
    }
    // else if (response.statusCode == 419 || response.statusCode == 440) {
    //   var isUpdated = await refreshTokensDedup(response.statusCode);
    //   if (isUpdated) {
    //     return getSubmissions();
    //   } else {
    //     return [];
    //   }
    // }
    else {
      print("❌ Failed: ${response.statusCode}, ${response.body}");
      return null;
    }
  } catch (e) {
    print("❌ Error: $e");
    return null;
  }
}

Future<AuthResponse?> postLogin(Map<String, dynamic> requestData) async {
  try {
    final response = await httpClient.post(
      Uri.parse("$baseAuthUrl/login"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(requestData),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      print("✅ Success 12: ${response.statusCode}, ${response.body}");
      final decoded = json.decode(response.body);
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('auth', response.body);
      return AuthResponse.fromJson(decoded);
    } else {
      print("❌ Failed: ${response.statusCode}, ${response.body}");
      return null;
    }
  } catch (e) {
    print("❌ Error: $e");
    return null;
  }
}
