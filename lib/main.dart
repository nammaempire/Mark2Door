import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/config/env.dart';
import 'core/storage/local_store.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // In the released app a screen that fails to draw shows a short message
  // instead of a blank grey box.
  if (kReleaseMode) {
    ErrorWidget.builder = (details) => const ColoredBox(
          color: Color(0xFFFFF7F8),
          child: Center(
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Something went wrong here. Please go back and try again.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF5D011A), fontSize: 14),
                ),
              ),
            ),
          ),
        );
  }
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  if (Env.useFirebase) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const Mart2DoorApp(),
    ),
  );
}
