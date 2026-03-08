import 'package:flutter/material.dart';

void main() {
  runApp(const LimbusGuideApp());
}

class LimbusGuideApp extends StatelessWidget {
  const LimbusGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Guia',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.red[900],
        scaffoldBackgroundColor: const Color(0xFF121212),
        // Flutter 3.10+ uses CardThemeData for cardTheme property
        cardTheme: const CardThemeData(color: Color(0xFF1E1E1E)),
      ),
      home: const DashboardScreen(),
    );
  }
}

// --- 1. PANTALLA DE INICIO (DASHBOARD) ---
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guia'),
        centerTitle: true,
        backgroundColor: Colors.red[900],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2, // 2 columnas
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            _buildMenuCard(context, 'Identidades', Icons.people, Colors.red, const SinnersListScreen()),
            _buildMenuCard(context, 'E.G.O', Icons.psychology_outlined, Colors.purple, null),
            _buildMenuCard(context, 'Mazmorras Espejo', Icons.auto_awesome_motion, Colors.blue, null),
            _buildMenuCard(context, 'Consejos', Icons.lightbulb_outline, Colors.amber, null),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Color color, Widget? nextScreen) {
    return InkWell(
      onTap: () {
        if (nextScreen != null) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => nextScreen));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('La sección de $title estará disponible pronto.')),
          );
        }
      },
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// --- 2. LISTA DE LOS 12 PECADORES ---
class SinnersListScreen extends StatelessWidget {
  const SinnersListScreen({super.key});

  final List<String> sinners = const [
    'Yi Sang', 'Faust', 'Don Quixote', 'Ryōshū', 
    'Meursault', 'Hong Lu', 'Heathcliff', 'Ishmael', 
    'Rodion', 'Sinclair', 'Outis', 'Gregor'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Selecciona un Pecador')),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 por fila para que parezca el juego
          childAspectRatio: 0.8,
        ),
        itemCount: sinners.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => IdentityListScreen(sinnerName: sinners[index])),
              );
            },
            child: Card(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(backgroundColor: Colors.grey[800], child: Text('${index + 1}')),
                  const SizedBox(height: 10),
                  Text(sinners[index], style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- 3. LISTA DE IDENTIDADES (PROVISIONAL) ---
class IdentityListScreen extends StatelessWidget {
  final String sinnerName;
  const IdentityListScreen({super.key, required this.sinnerName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Identidades de $sinnerName')),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: [
          _buildIdentityTile(context, 'Identidad Base (LCB)'),
          _buildIdentityTile(context, 'Identidad de Temporada (2 Estrellas)'),
          _buildIdentityTile(context, 'Identidad Especial (3 Estrellas)'),
        ],
      ),
    );
  }

  Widget _buildIdentityTile(BuildContext context, String idName) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.style),
        title: Text(idName),
        subtitle: const Text('Toca para ver detalles técnicos'),
        onTap: () {
          // Aquí iría la pantalla de detalle final
        },
      ),
    );
  }
}