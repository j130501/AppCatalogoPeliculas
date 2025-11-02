import 'package:flutter/material.dart';

class DetallePeliculaScreen extends StatelessWidget {
  final String peliculaId;
  final Map<String, dynamic> peliculaData;

  const DetallePeliculaScreen({
    super.key,
    required this.peliculaId,
    required this.peliculaData,
  });

  String convertirEnlaceDriveADirecto(String enlaceDrive) {
    final regExp = RegExp(r'/d/([a-zA-Z0-9_-]+)');
    final match = regExp.firstMatch(enlaceDrive);

    if (match != null) {
      final id = match.group(1);
      return 'https://drive.google.com/uc?export=view&id=$id';
    }
    return enlaceDrive;
  }

  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Card(
      color: Colors.grey[900],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: Colors.red, size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final urlImagenOriginal = peliculaData['imagen'] ?? '';
    final urlImagenDirecta = convertirEnlaceDriveADirecto(urlImagenOriginal);

    return Scaffold(
      backgroundColor: Colors.black,
      body: CustomScrollView(
        slivers: [
          // HEADER CON IMAGEN
          SliverAppBar(
            expandedHeight: 300,
            flexibleSpace: FlexibleSpaceBar(
              background: urlImagenOriginal.isNotEmpty
                  ? Image.network(
                      urlImagenDirecta,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Container(
                        color: Colors.grey[900],
                        child: const Icon(
                          Icons.broken_image,
                          color: Colors.grey,
                          size: 100,
                        ),
                      ),
                    )
                  : Container(
                      color: Colors.grey[900],
                      child: const Icon(
                        Icons.movie,
                        color: Colors.grey,
                        size: 100,
                      ),
                    ),
            ),
            backgroundColor: Colors.black,
            pinned: true,
          ),

          // CONTENIDO
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // TÍTULO Y RATING
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          peliculaData['titulo'] ?? 'Sin título',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.white,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              peliculaData['rating'] ?? 'N/A',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // GÉNERO
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        label: Text(
                          peliculaData['genero'] ?? 'Género',
                          style: const TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.red,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // INFORMACIÓN EN CARDS
                  _buildInfoCard(
                    'Año',
                    peliculaData['año'] ?? 'No especificado',
                    Icons.calendar_today,
                  ),

                  const SizedBox(height: 12),

                  _buildInfoCard(
                    'Duración',
                    peliculaData['duracion'] ?? 'No especificado',
                    Icons.access_time,
                  ),

                  const SizedBox(height: 12),

                  _buildInfoCard(
                    'Idioma',
                    peliculaData['idioma'] ?? 'No especificado',
                    Icons.language,
                  ),

                  const SizedBox(height: 24),

                  // DESCRIPCIÓN
                  const Text(
                    'Sinopsis',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    peliculaData['descripcion'] ?? 'No hay descripción disponible.',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}