import 'dart:convert';

import 'package:abc_mobile/objects/auth.dart';
import 'package:abc_mobile/service/api.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AuthType {
  login,
  submissionupdate,
  screenchange,
  showAppbar,
  devicelimit,
  updateavatar,
  menuchange,
}

typedef AuthCallBack = void Function(AuthType, {dynamic item});

class auth {
  auth._privateConstructor();

  static final auth _instance = auth._privateConstructor();
  factory auth() {
    return _instance;
  }
  static auth get instance => _instance;
  final List<AuthCallBack> _singleListener = [];
  AuthResponse? response;
  String clientId = "";
  // bool isSubscribed = false;
  bool isMobile = false;
  void checkMobile(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    // final isPhonePlatform =
    //     defaultTargetPlatform == TargetPlatform.iOS ||
    //     defaultTargetPlatform == TargetPlatform.android;
    isMobile = w < 700;
    notifySingleListeners(AuthType.screenchange);
  }

  Future<void> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = prefs.getString('auth');
    clientId = await getAndroidId();

    if (jsonString != null) {
      final decoded = json.decode(jsonString);
      response = AuthResponse.fromJson(decoded);
    }
  }

  getAndroidId() async {
    if (isMobile) {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id; // ANDROID_ID
    } else {
      return "random_id";
    }
  }

  Future<void> saveTokens({required String accessToken}) async {
    final prefs = await SharedPreferences.getInstance();
    response!.accessToken = accessToken;
    prefs.setString('auth', jsonEncode(response!.toJson()));
  }

  void signOut() async {
    await postSignOut();
    final prefs = await SharedPreferences.getInstance();
    prefs.remove("auth");
    response = null;
    notifySingleListeners(AuthType.login);
  }

  void setResponse(AuthResponse res) {
    response = res;
    // isSubscribed = auth().response?.isSubscribed ?? false;
    notifySingleListeners(AuthType.login);
  }

  void updateSubscription(UserSubscription subscription) async {
    final prefs = await SharedPreferences.getInstance();
    response!.subscription = subscription;
    response!.isSubscribed = true;
    // isSubscribed = true;
    prefs.setString('auth', jsonEncode(response!.toJson()));
    notifySingleListeners(AuthType.login); //xmbe-joct-vdft-bvjg-vkao
  }

  void updateUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    response!.user?.username = name;
    prefs.setString('auth', jsonEncode(response!.toJson()));
    // notifySingleListeners(AuthType.login);
  }

  void addSingleListener(AuthCallBack listener) {
    _singleListener.add(listener);
  }

  void removeSingleListener(AuthCallBack listener) {
    _singleListener.remove(listener);
  }

  void notifySingleListeners(AuthType control, {dynamic item}) {
    for (final listener in _singleListener) {
      listener(control, item: item);
    }
  }
}
