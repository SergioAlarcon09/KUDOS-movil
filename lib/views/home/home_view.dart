import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:frontkudos/models/habit.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF6E49C7);
    const lightPurple = Color(0xFFF3EFFF);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      // App Bar con logo y subtítulo
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        toolbarHeight: 100,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Kūdōs',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontFamily: 'InstrumentSans',
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '¡Construye tu mejor versión cada día!',
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      // Contenido principal
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tarjetas de estadísticas
              Row(
                children: [
                  // Tarjeta de racha
                  Expanded(
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: Column(
                          children: const [
                            Text(
                              '7',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'DÍAS DE RACHA',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Tarjeta de objetivos
                  Expanded(
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 16.0),
                        child: Column(
                          children: const [
                            Text(
                              '89%',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'OBJETIVOS DIARIOS',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              // Sección de hábitos
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Hábitos de hoy',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      // Botón para agregar hábitos
                      CircleAvatar(
                        backgroundColor: primaryColor,
                        child: IconButton(
                          icon: const Icon(Icons.add, color: Colors.white),
                          onPressed: () => context.push('/habits/create'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Botón para eliminar hábitos
                      CircleAvatar(
                        backgroundColor: Colors.grey[200],
                        child: IconButton(
                          icon: const Icon(Icons.remove, color: Colors.black54),
                          onPressed: () => context.push('/habits/delete'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Lista de hábitos
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  // Hábito 1
                  InkWell(
                    onTap: () {
                      final habit = Habit(
                        id: 1,
                        usuarioId: 1,
                        nombre: 'Beber agua',
                        descripcion: '400ml cada 2 horas',
                        emoji: '💧',
                        color: '#6E49C7',
                        frecuencia: 'diario',
                        objetivoDiario: 1,
                        horaPreferida: '08:00:00',
                        rachaActual: 0,
                        rachaMaxima: 0,
                        activo: true,
                        fechaInicio: DateTime.now(),
                        createdAt: DateTime.now(),
                        updatedAt: DateTime.now(),
                      );
                      context.push('/habits/edit', extra: habit);
                    },
                    child: Card(
                      color: lightPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: const Text(
                          '💧',
                          style: TextStyle(fontSize: 24),
                        ),
                        title: const Text(
                          'Beber agua',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: const Text('400ml cada 2 horas'),
                        trailing: Checkbox(
                          value: false,
                          onChanged: (value) {},
                          activeColor: primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Hábito 2
                  Card(
                    color: lightPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Text(
                        '📖',
                        style: TextStyle(fontSize: 24),
                      ),
                      title: const Text(
                        'Leer un libro',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: const Text('30 minutos por día'),
                      trailing: Checkbox(
                        value: false,
                        onChanged: (value) {},
                        activeColor: primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      // Barra de navegación inferior
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Stats',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Config',
          ),
        ],
        selectedItemColor: primaryColor,
      ),
    );
  }
}