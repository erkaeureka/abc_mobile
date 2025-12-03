import 'dart:convert';

import 'package:abc_mobile/login/indicator.dart';
import 'package:abc_mobile/service/api.dart';
import 'package:abc_mobile/service/auth.dart';
import 'package:abc_mobile/subwidgets/dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginPage extends StatefulWidget {
  final Function(bool) onLoggedIn;
  const LoginPage({Key? key, required this.onLoggedIn}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final googleSignIn = GoogleSignIn(
    clientId:
        '159590747219-r95kue0ev2vo691flism91hksvjs9rlp.apps.googleusercontent.com',
    scopes: ['email', 'openid', 'profile'],
  );
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _EmailValidated = false;
  bool _PasswordValidated = false;
  final _emailController = TextEditingController();
  bool _isLoading = false;
  static const platform = MethodChannel("com.example.abc_mobile/auth");

  @override
  void initState() {
    checkLogin();
    super.initState();

    _emailController.addListener(_validateEmail);
    _passwordController.addListener(_validatePassword);
  }

  checkLogin() async {
    var isSigned = await googleSignIn.isSignedIn();
    if (isSigned) {
      print("Google Signed In");
      googleSignIn.signOut();
    } else
      print("NOT Google Signed In");
  }

  Future<void> _handleGoogleSignIn() async {
    try {
      final account = await googleSignIn.signIn();
      if (account == null) {
        print('Sign-in cancelled');
        return;
      }

      final authGoogle = await account.authentication;

      final idToken = authGoogle.idToken;
      // final response = await http.post(
      //   Uri.parse('$baseUrl/api/auth/google'),
      //   headers: {'Content-Type': 'application/json'},
      //   body: jsonEncode({'AccessToken': authGoogle.accessToken}),
      // );
      final response = await postGoogleAuth(authGoogle.accessToken!);
      if (response != null) {
        auth().setResponse(response);
        widget.onLoggedIn(true);
      } else {
        await showMessageDialog(
          context,
          title: "Google sign-in failed",
          content:
              "We couldn’t complete sign-in with Google. Try again, or use your email and password. If this keeps happening, check your internet connection and allow pop-ups",
          type: MessageType.error,
          confirmText: "Continue",
        );
      }
    } catch (error) {
      print('Sign-in error: $error');
    }
  }

  void _validateEmail() {
    final value = _emailController.text.trim();
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

    setState(() {
      _EmailValidated = value.isNotEmpty && emailRegex.hasMatch(value);
    });
  }

  void _validatePassword() {
    final value = _passwordController.text.trim();

    setState(() {
      _PasswordValidated = value.isNotEmpty && value.length >= 8;
    });
  }

  void customLogin() async {
    try {
      setState(() => _isLoading = true);

      final response = await postLogin({
        "username": _emailController.text.trim(),
        "password": BaseSixtyFour.encodeBase64(_passwordController.text.trim()),
        'clientId': auth().clientId,
      });

      if (!mounted) return; // ✅ widget still in the tree?

      if (response != null) {
        auth.instance.setResponse(response);
        widget.onLoggedIn(true);
        await platform.invokeMethod("login", {
          "userId": auth().response!.user!.id!.toString(),
        });
      } else {
        // ScaffoldMessenger.of(
        //   context,
        // ).showSnackBar(const SnackBar(content: Text('Invalid credentials')));
        ToastNotification.show(
          context,
          message: "Invalid credentials",
          type: MessageType.error,
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Login failed: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset("assets/images/logo.png", height: 80),
                const SizedBox(height: 16),
                const Text(
                  "Welcome back! Please sign in to continue",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _handleGoogleSignIn,
                        icon: SvgPicture.asset(
                          'assets/svgs/google.svg',
                          height: 18,
                          width: 18,
                        ),
                        label: const Text("Google"),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          side: BorderSide(color: Colors.grey),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: const [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text("or"),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email is required';
                    }
                    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                    if (!emailRegex.hasMatch(value.trim())) {
                      return 'Enter a valid email';
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Email address",
                    hintText: "Enter your email address",
                    labelStyle: TextStyle(color: Colors.grey, fontSize: 14),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Password is required';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters long';
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Password",
                    hintText: "Enter your password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    // context.go('/auth/forget');
                  },
                  child: const Text("forget password?"),
                ),
                const SizedBox(height: 8),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _PasswordValidated && _EmailValidated
                        ? customLogin
                        : null,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: BorderSide(color: Colors.grey),
                      backgroundColor: _PasswordValidated && _EmailValidated
                          ? Colors.blue
                          : Colors.black54,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                    child: _isLoading
                        ? Center(
                            child: LoadingIndicator(
                              size: 25,
                              color: Colors.white,
                              text: "",
                            ),
                          )
                        : const Text(
                            "Login",
                            style: TextStyle(color: Colors.white),
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    // context.go('/auth/signup');
                  },
                  child: const Text("Don’t have an account? Sign up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BaseSixtyFour {
  static String decodeBase64(String base64EncodedString) {
    List<int> bytes = base64.decode(base64EncodedString);
    return utf8.decode(bytes);
  }

  static String encodeBase64(String plainText) {
    List<int> bytes = utf8.encode(plainText);
    return base64.encode(bytes);
  }
}
