import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Card Widget',
      theme: AppTheme.light,
      home: const HomePage(),
    );
  }
}

class AppTheme {
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF00838F),
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF00838F),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: const Color(0xFF00838F)),
    ),
  );
}

class Pelicula {
  final String titulo;
  final String descripcion;
  final String imagen;
  const Pelicula({
    required this.titulo,
    required this.descripcion,
    required this.imagen,
  });
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<Pelicula> peliculas = [
    Pelicula(
      titulo: 'Justice League',
      descripcion: 'La liga de la justicia se une para enfrentar a Steppenwolf.',
      imagen:
          'https://image.tmdb.org/t/p/w780/eifGNCSDuxJeS1loAXil5bIGgvC.jpg',
    ),
    Pelicula(
      titulo: 'Wonder Woman',
      descripcion: 'Diana Prince protege al mundo de la amenaza de Ares.',
      imagen:
          'https://image.tmdb.org/t/p/w780/imekS7f1OuHyUP2LAiTEM0zBzUz.jpg',
    ),
    Pelicula(
      titulo: 'The Flash',
      descripcion: 'Barry Allen viaja en el tiempo y altera el universo DC.',
      imagen:
          'https://image.tmdb.org/t/p/w780/rktDFPbfHfUbArZ6OOOKsXcv0Bm.jpg',
    ),
    Pelicula(
      titulo: 'Aquaman',
      descripcion: 'Arthur Curry reclama el trono del reino submarino Atlantis.',
      imagen:
          'https://image.tmdb.org/t/p/w780/6KErczPBROQty7QoIsaa6wJYXZi.jpg',
    ),
    Pelicula(
      titulo: 'Batman',
      descripcion: 'El caballero oscuro protege Gotham de la criminalidad.',
      imagen:
          'https://image.tmdb.org/t/p/w780/74xTEgt7R36Fpooo50r9T25onhq.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: const Text('Card Widget <MNurena>'),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          const _CardInfoPeliculas(),
          ...peliculas.map((p) => _CardPelicula(pelicula: p)),
        ],
      ),
    );
  }
}

class _CardInfoPeliculas extends StatelessWidget {
  const _CardInfoPeliculas();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const ListTile(
            leading: Icon(Icons.video_library, color: Color(0xFF00838F)),
            title: Text(
              'Información de películas',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Esta es una descripción del título principal para mostrar',
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: () {}, child: const Text('Aceptar')),
                TextButton(onPressed: () {}, child: const Text('Cancelar')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CardPelicula extends StatelessWidget {
  final Pelicula pelicula;
  const _CardPelicula({required this.pelicula});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Seleccionaste: ${pelicula.titulo}'),
              duration: const Duration(seconds: 1),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                pelicula.imagen,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.broken_image, size: 48),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pelicula.titulo,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    pelicula.descripcion,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
