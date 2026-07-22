import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';
import 'services/audio_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to landscape mode
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  // Full screen immersive mode
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  // Set status bar style for immersive dark experience
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: Color(0xFF08080F),
    systemNavigationBarIconBrightness: Brightness.light,
  ));

  runApp(const OpenChordApp());
}

class OpenChordApp extends StatefulWidget {
  const OpenChordApp({super.key});

  @override
  State<OpenChordApp> createState() => _OpenChordAppState();
}

class _OpenChordAppState extends State<OpenChordApp> {
  @override
  void initState() {
    super.initState();
    // Non-blocking asynchronous audio engine initialization
    AudioService.instance.initialize();
  }

  @override
  void dispose() {
    AudioService.instance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OpenChord Synthesizer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const HomeScreen(),
    );
  }
}
