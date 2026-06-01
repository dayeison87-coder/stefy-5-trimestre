import 'package:flutter/material.dart';

void main() {
  runApp(const MiAppEjercicios());
}

class MiAppEjercicios extends StatelessWidget {
  const MiAppEjercicios({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ejercicios StatefulWidget',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const AsistenciaScreen(),
    );
  }
}


// ==========================================
// EJERCICIO 1: CONTADOR DE ASISTENCIA
// ==========================================
class AsistenciaScreen extends StatefulWidget {
  const AsistenciaScreen({super.key});

  @override
  State<AsistenciaScreen> createState() => _AsistenciaScreenState();
}

class _AsistenciaScreenState extends State<AsistenciaScreen> {
  int _asistentes = 0;

  void _ingresoPersona() {
    setState(() {
      _asistentes++;
    });
  }

  void _salioPersona() {
    if (_asistentes > 0) {
      setState(() {
        _asistentes--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contador de Asistencia')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Título del Evento: Conferencia Flutter 2026',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            const Text('Número actual de asistentes:', style: TextStyle(fontSize: 16)),
            Text(
              '$_asistentes',
              style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: _salioPersona,
                  icon: const Icon(Icons.remove),
                  label: const Text('Salió persona'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade100),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: _ingresoPersona,
                  icon: const Icon(Icons.add),
                  label: const Text('Ingresó persona'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green.shade100),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// EJERCICIO 2: SELECTOR DE COLOR DE FONDO
// ==========================================
class SelectorColorScreen extends StatefulWidget {
  const SelectorColorScreen({super.key});

  @override
  State<SelectorColorScreen> createState() => _SelectorColorScreenState();
}

class _SelectorColorScreenState extends State<SelectorColorScreen> {
  Color _colorFondo = Colors.white;

  void _cambiarColor(Color nuevoColor) {
    setState(() {
      _colorFondo = nuevoColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _colorFondo,
      appBar: AppBar(title: const Text('Selector de Color de Fondo')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'El texto permanece visible',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ),
            const SizedBox(height: 40),
            Wrap(
              spacing: 15,
              runSpacing: 15,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                  onPressed: () => _cambiarColor(Colors.blue),
                  child: const Text('Azul'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                  onPressed: () => _cambiarColor(Colors.green),
                  child: const Text('Verde'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
                  onPressed: () => _cambiarColor(Colors.orange),
                  child: const Text('Naranja'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// EJERCICIO 3: REGISTRO RÁPIDO DE TAREAS
// ==========================================
class ListaTareasScreen extends StatefulWidget {
  const ListaTareasScreen({super.key});

  @override
  State<ListaTareasScreen> createState() => _ListaTareasScreenState();
}

class _ListaTareasScreenState extends State<ListaTareasScreen> {
  final TextEditingController _tareaController = TextEditingController();
  final List<String> _tareas = ['Comprar materiales', 'Revisar proyecto', 'Preparar exposición'];

  void _agregarTarea() {
    if (_tareaController.text.trim().isNotEmpty) {
      setState(() {
        _tareas.add(_tareaController.text.trim());
        _tareaController.clear();
      });
    }
  }

  @override
  void dispose() {
    _tareaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro Rápido de Tareas')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _tareaController,
                    decoration: const InputDecoration(
                      labelText: 'Escribe una tarea...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _agregarTarea,
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)),
                  child: const Text('Agregar'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _tareas.isEmpty
                  ? const Center(child: Text('Lista vacía'))
                  : ListView.builder(
                      itemCount: _tareas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          child: ListTile(
                            leading: CircleAvatar(child: Text('${index + 1}')),
                            title: Text(_tareas[index]),
                          ),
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

// ==========================================
// EJERCICIO 4: SIMULADOR DE TEMPERATURA
// ==========================================
class TemperaturaScreen extends StatefulWidget {
  const TemperaturaScreen({super.key});

  @override
  State<TemperaturaScreen> createState() => _TemperaturaScreenState();
}

class _TemperaturaScreenState extends State<TemperaturaScreen> {
  int _temperatura = 20;

  String _obtenerMensaje() {
    if (_temperatura < 18) {
      return 'Frío ❄️';
    } else if (_temperatura >= 18 && _temperatura <= 25) {
      return 'Agradable ☀️';
    } else {
      return 'Caluroso 🔥';
    }
  }

  Color _obtenerColorClima() {
    if (_temperatura < 18) return Colors.blue;
    if (_temperatura >= 18 && _temperatura <= 25) return Colors.green;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simulador de Temperatura')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Temperatura de la habitación:', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text(
              '$_temperatura°C',
              style: const TextStyle(fontSize: 70, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              _obtenerMensaje(),
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600, color: _obtenerColorClima()),
            ),
            const SizedBox(height: 45),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'btn_menos',
                  onPressed: () => setState(() => _temperatura--),
                  child: const Icon(Icons.remove, size: 30),
                ),
                const SizedBox(width: 40),
                FloatingActionButton(
                  heroTag: 'btn_mas',
                  onPressed: () => setState(() => _temperatura++),
                  child: const Icon(Icons.add, size: 30),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// EJERCICIO 5: CATÁLOGO DE PELÍCULAS FAVORITAS
// ==========================================
class CatalogoPeliculasScreen extends StatefulWidget {
  const CatalogoPeliculasScreen({super.key});

  @override
  State<CatalogoPeliculasScreen> createState() => _CatalogoPeliculasScreenState();
}

class _CatalogoPeliculasScreenState extends State<CatalogoPeliculasScreen> {
  final List<Map<String, dynamic>> _peliculas = [
    {'nombre': 'Avatar', 'esFavorito': false},
    {'nombre': 'Interestelar', 'esFavorito': false},
    {'nombre': 'Titanic', 'esFavorito': false},
    {'nombre': 'Minecraft Movie', 'esFavorito': false},
    {'nombre': 'Deadpool', 'esFavorito': false},
  ];

  void _conmutarFavorito(int index) {
    setState(() {
      _peliculas[index]['esFavorito'] = !_peliculas[index]['esFavorito'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo de Películas')),
      body: ListView.builder(
        itemCount: _peliculas.length,
        itemBuilder: (context, index) {
          final pelicula = _peliculas[index];
          final bool favorito = pelicula['esFavorito'];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.movie, color: Colors.blueGrey),
              title: Text(
                pelicula['nombre'],
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              trailing: IconButton(
                icon: Icon(
                  favorito ? Icons.favorite : Icons.favorite_border,
                  color: favorito ? Colors.red : null,
                  size: 28,
                ),
                onPressed: () => _conmutarFavorito(index),
              ),
            ),
          );
        },
      ),
    );
  }
}