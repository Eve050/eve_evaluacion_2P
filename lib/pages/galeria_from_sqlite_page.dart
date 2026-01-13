import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/gallery_item.dart';
import '../widgets/gallery_list_item.dart';
import 'ver_foto_page.dart';

class GaleriaFromSqlitePage extends StatefulWidget {
  const GaleriaFromSqlitePage({super.key});

  @override
  State<GaleriaFromSqlitePage> createState() => _GaleriaFromSqlitePageState();
}

class _GaleriaFromSqlitePageState extends State<GaleriaFromSqlitePage> {
  final String autorActual = 'EPV-7';

  List<GalleryItem> items = [];
  bool mostrarLista = false;
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  Future<void> cargarDatos() async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'imagenes',
      where: 'autor = ?',
      whereArgs: [autorActual],
    );

    // 👀 DEBUG (puedes borrar luego)
    print('REGISTROS ENCONTRADOS: ${result.length}');

    setState(() {
      items = result.map((e) => GalleryItem.fromMap(e)).toList();
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galería desde SQLite')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 AUTOR
            Text(
              'Autor: $autorActual',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // 🔹 BOTÓN VER FOTOS
            ElevatedButton.icon(
              icon: const Icon(Icons.photo_library),
              label: const Text('Ver fotos'),
              onPressed: () {
                setState(() {
                  mostrarLista = true;
                });
              },
            ),

            const SizedBox(height: 16),

            // 🔹 ESTADO DE CARGA
            if (cargando)
              const Center(child: CircularProgressIndicator())
            // 🔹 LISTA VACÍA
            else if (mostrarLista && items.isEmpty)
              const Text(
                'No hay imágenes para este autor.',
                style: TextStyle(color: Colors.red),
              )
            // 🔹 LISTA DE IMÁGENES
            else if (mostrarLista)
              Expanded(
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];

                    return GalleryListItem(
                      item: item,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => VerFotoPage(
                              imageUrl: item.imageUrl,
                              titulo: item.titulo,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
