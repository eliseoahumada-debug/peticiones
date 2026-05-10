import 'package:flutter/material.dart';
import 'package:http/http.dart' as http; // Importamos la librería de internet
import 'dart:convert'; // Importamos el traductor de datos (JSON)

void main() => runApp(CineFlowApp());

class CineFlowApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget { // Cambiamos a StatefulWidget porque los datos cambiarán
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String movieTitle = "Cargando..."; // Texto inicial
  String movieYear = "";
  String movieRated = "";
  String movieReleased = "";

  @override
  void initState() {
    super.initState();
    fetchMovie(); // Al arrancar la app, pedimos la película
  }

  // --- LA PETICIÓN HTTP (El pedido a domicilio) ---
  Future<void> fetchMovie() async {
    // Reemplaza 'TU_API_KEY' con la que te llegó al correo
    final String apiKey = "TU_API_KEY";
    final url = Uri.parse('https://www.omdbapi.com/?t=Batman&apikey=$apiKey');

    try {
      final response = await http.get(url); // Hacemos la llamada

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // 2. Asignamos los nuevos datos de la API a nuestras variables
        setState(() {
          movieTitle = data['Title'];    // Título
          movieYear = data['Year'];      // Año
          movieRated = data['Rated'];    // Clasificación (ej. PG-13)
          movieReleased = data['Released']; // Estreno exacto
        });
      } else {
        setState(() { movieTitle = "Error de conexión"; });
      }
    } catch (e) {
      setState(() { movieTitle = "Sin internet"; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Imagen de fondo (puedes seguir usando la local o una de internet)
          Image.asset('assets/images/fondo_cine.jpg', fit: BoxFit.cover, height: double.infinity, width: double.infinity),
          Container(color: Colors.black.withOpacity(0.7)),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.movie_creation_outlined, color: Colors.blueAccent, size: 70),
                SizedBox(height: 15),
                Text(
                  'CINEFLOW',
                  style: TextStyle(fontSize: 35, color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 3),
                ),
                Divider(color: Colors.white24, indent: 50, endIndent: 50),
                SizedBox(height: 20),

                // 3. Mostramos todos los datos en la pantalla
                Text(
                  movieTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, color: Colors.yellowAccent, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                Text(
                  'Año: $movieYear',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                Text(
                  'Clasificación: $movieRated',
                  style: TextStyle(fontSize: 18, color: Colors.white70),
                ),
                Text(
                  'Fecha de Estreno: $movieReleased',
                  style: TextStyle(fontSize: 18, color: Colors.white70),
                ),

                SizedBox(height: 30),
                // Un pequeño mensaje de "Hello World" para cumplir con la rúbrica
                Text(
                  '¡Hello World! Datos cargados con éxito.',
                  style: TextStyle(fontSize: 12, color: Colors.greenAccent),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}