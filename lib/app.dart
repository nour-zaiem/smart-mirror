import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'utils/theme.dart';
import 'providers/user_provider.dart';
import 'package:provider/provider.dart';

class SmartMirrorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        // ajouter ici les autres providers si nécessaire
      ],
      child: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Smart Mirror',
            theme: userProvider.isFemale ? femaleTheme : maleTheme,
            home: WelcomeScreen(),
          );
        },
      ),
    );
  }
}
