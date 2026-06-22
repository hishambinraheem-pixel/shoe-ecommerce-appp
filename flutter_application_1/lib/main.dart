import 'package:firebase_core/firebase_core.dart';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/remoteconfiq/remote.dart';

import 'package:flutter_application_1/splashscreen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://ubuwzpxpqzgxepgeqeml.supabase.co',
    anonKey: 'sb_publishable_lByKw0awgpZozpvTko6IWw_YR_hAjb7',
  );

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final remoteservice = Remoteconfiq();
  await remoteservice.initialise();
  print(remoteservice.isDarkTheme);

  runApp(ProviderScope(child: MyApp(isDark: remoteservice.isDarkTheme)));
}

class MyApp extends StatelessWidget {
  final bool isDark;
  const MyApp({super.key, required this.isDark});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Splashqadify(),
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
    );  
  }
}
