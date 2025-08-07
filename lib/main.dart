// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:flutter_quill/flutter_quill.dart';
// import 'package:notesapp/core/constants.dart';
// import 'package:notesapp/pages/main_page.dart';
// import 'package:provider/provider.dart';

// import 'change_notifiers/notes_providers.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (context) => NotesProviders(),
//       child: MaterialApp(
//         title: 'NoteShaala',
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//           useMaterial3: true,
//           fontFamily: 'Poppins',
//           scaffoldBackgroundColor: background,
//           appBarTheme: Theme.of(context).appBarTheme.copyWith(
//                 backgroundColor: Colors.transparent,
//                 titleTextStyle: const TextStyle(
//                   color: primary,
//                   fontSize: 32,
//                   fontFamily: 'Fredoka',
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//         ),
//         localizationsDelegates: const [
//           GlobalMaterialLocalizations.delegate,
//           GlobalCupertinoLocalizations.delegate,
//           GlobalWidgetsLocalizations.delegate,
//           FlutterQuillLocalizations.delegate,
//         ],
//         supportedLocales: const [
//           Locale('en'),
//           Locale('hi'), // Example: Add Hindi support if needed
//           // Add other locales you want to support
//         ],
//         home: MainPage(),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:flutter_quill/flutter_quill.dart';
// import 'package:notesapp/core/constants.dart';
// import 'package:notesapp/pages/main_page.dart';
// import 'package:provider/provider.dart';

// import 'change_notifiers/notes_providers.dart';
// import 'change_notifiers/new_note_controller.dart'; // Add this import

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => NotesProviders()),
//         ChangeNotifierProvider(
//             create: (_) => NewNoteController()), // ✅ Add this
//       ],
//       child: MaterialApp(
//         title: 'NoteShaala',
//         debugShowCheckedModeBanner: false,
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//           useMaterial3: true,
//           fontFamily: 'Poppins',
//           scaffoldBackgroundColor: background,
//           appBarTheme: Theme.of(context).appBarTheme.copyWith(
//                 backgroundColor: Colors.transparent,
//                 titleTextStyle: const TextStyle(
//                   color: primary,
//                   fontSize: 32,
//                   fontFamily: 'Fredoka',
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//         ),
//         localizationsDelegates: const [
//           GlobalMaterialLocalizations.delegate,
//           GlobalCupertinoLocalizations.delegate,
//           GlobalWidgetsLocalizations.delegate,
//           FlutterQuillLocalizations.delegate,
//         ],
//         supportedLocales: const [
//           Locale('en'),
//           Locale('hi'),
//         ],
//         home: MainPage(),
//       ),
//     );
//   }
// }
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:notesapp/change_notifiers/registraction_controller.dart';
import 'package:notesapp/core/constants.dart';
import 'package:notesapp/pages/registration.dart';
import 'package:provider/provider.dart';

import 'change_notifiers/notes_providers.dart';
import 'change_notifiers/new_note_controller.dart';
import 'firebase_options.dart';
import 'pages/splash__screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NotesProviders()),
        ChangeNotifierProvider(create: (_) => NewNoteController()),
        ChangeNotifierProvider(create: (_) => RegistractionController()),
      ],
      child: MaterialApp(
        title: 'NoteShaala',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: primary),
          useMaterial3: true,
          fontFamily: 'Poppins',
          scaffoldBackgroundColor: background,
          appBarTheme: Theme.of(context).appBarTheme.copyWith(
                backgroundColor: Colors.transparent,
                titleTextStyle: const TextStyle(
                  color: primary,
                  fontSize: 32,
                  fontFamily: 'Fredoka',
                  fontWeight: FontWeight.bold,
                ),
              ),
        ),
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          FlutterQuillLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('hi'),
        ],
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/main': (context) => const RegistrationPage(),
        },
      ),
    );
  }
}
