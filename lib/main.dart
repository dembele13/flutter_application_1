import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Providers
import 'package:flutter_application_1/providers/auth_provider.dart';

// Écrans existants
import 'package:flutter_application_1/screens/login_screen.dart';
import 'package:flutter_application_1/screens/register_screen.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/screens/creer_trajet_screen.dart';
import 'package:flutter_application_1/screens/liste_trajets_screen.dart';
import 'package:flutter_application_1/screens/creer_vehicule_screen.dart';
import 'package:flutter_application_1/screens/liste_vehicule_screen.dart';

// Nouveaux écrans de réservation
import 'package:flutter_application_1/screens/reservation_list_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        title: 'Mon App',
        initialRoute: '/login',
        onGenerateRoute: (settings) {
          // Routes sans paramètre
          switch (settings.name) {
            case '/login':
              return MaterialPageRoute(builder: (_) => LoginScreen());
            case '/register':
              return MaterialPageRoute(builder: (_) => RegisterScreen());
            case '/home':
              return MaterialPageRoute(builder: (_) => HomeScreen());
            case '/create-trajet':
              return MaterialPageRoute(builder: (_) => CreerTrajetScreen());
            case '/liste-trajet':
              return MaterialPageRoute(builder: (_) => ListeTrajetsScreen());
            case '/liste-vehicule':
              return MaterialPageRoute(builder: (_) => ListeVehiculeScreen());
            case '/create-vehicule':
              return MaterialPageRoute(builder: (_) => CreerVehiculeScreen());
            case '/reservations':
              return MaterialPageRoute(builder: (_) => ReservationListScreen());
            default:
              return MaterialPageRoute(builder: (_) => LoginScreen());
          }
        },
      ),
    );
  }
}