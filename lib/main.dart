// Copyright 2023 The Flutter Authors. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.
import 'package:splash_master/core/splash_master.dart';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:window_size/window_size.dart';

import 'assets.dart';
import 'title_screen/title_screen.dart';

void main() {
  // <-- ¡Apertura de la función main!
  // 1. Inicializar Flutter Bindings UNA SOLA VEZ, primero.
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Configuración de escritorio/ventana (debe ir antes de runApp)
  if (!kIsWeb && (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
    // La segunda llamada a ensureInitialized() ha sido eliminada.
    setWindowMinSize(const Size(800, 500));
  }

  // 3. Inicializar el SplashMaster
  SplashMaster.initialize();

  // 4. Configurar animaciones y correr la aplicación.
  Animate.restartOnHotReload = true;
  runApp(
    FutureProvider<FragmentPrograms?>(
      create: (context) => loadFragmentPrograms(),
      initialData: null,
      child: const NextGenApp(),
    ),
  );

  // 5. Reanudar/Ocultar el Splash Screen (después de runApp).
  // Se suele hacer un poco más tarde, pero para un inicio simple, aquí es aceptable.
  SplashMaster.resume();
} // <-- Cierre de la función main.

class NextGenApp extends StatelessWidget {
  const NextGenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.dark,
      darkTheme: ThemeData(brightness: Brightness.dark),
      home: const TitleScreen(),
    );
  }
}
