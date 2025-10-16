import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:frontkudos/models/habit.dart';

class DeleteHabitView extends StatefulWidget {
  const DeleteHabitView({super.key});

  @override
  State<DeleteHabitView> createState() => _DeleteHabitViewState();
}

class _DeleteHabitViewState extends State<DeleteHabitView> {
  Habit? _selectedHabit;

  // Lista simulada de hábitos
  final List<Habit> _habits = [
    Habit(
      id: 1,
      usuarioId: 1,
      nombre: 'Beber agua',
      descripcion: '400ml cada 2 horas',
      emoji: '💧',
      color: '#6E49C7',
      frecuencia: 'diario',
      objetivoDiario: 1,
      horaPreferida: '08:00:00',
      rachaActual: 3,
      rachaMaxima: 5,
      activo: true,
      fechaInicio: DateTime.now(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Habit(
      id: 2,
      usuarioId: 1,
      nombre: 'Leer un libro',
      descripcion: '30 minutos por día',
      emoji: '📖',
      color: '#4CAF50',
      frecuencia: 'diario',
      objetivoDiario: 1,
      horaPreferida: '20:00:00',
      rachaActual: 7,
      rachaMaxima: 7,
      activo: true,
      fechaInicio: DateTime.now(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Habit(
      id: 3,
      usuarioId: 1,
      nombre: 'Ejercicio',
      descripcion: '45 minutos de cardio',
      emoji: '🏋️',
      color: '#FF5722',
      frecuencia: 'semanal',
      diasSemana: 'L,X,V',
      objetivoDiario: 1,
      horaPreferida: '06:00:00',
      rachaActual: 2,
      rachaMaxima: 4,
      activo: true,
      fechaInicio: DateTime.now(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF6E49C7);
    const lightPurple = Color(0xFFF3EFFF);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: const Text(
          'Eliminar Hábito',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontFamily: 'InstrumentSans',
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Selecciona el hábito que deseas eliminar',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _habits.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final habit = _habits[index];
                  final isSelected = _selectedHabit?.id == habit.id;

                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedHabit = isSelected ? null : habit;
                      });
                    },
                    child: Card(
                      color: isSelected ? lightPurple : Colors.white,
                      elevation: isSelected ? 2 : 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: isSelected
                            ? const BorderSide(color: primaryColor, width: 2)
                            : BorderSide.none,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            // Emoji
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? primaryColor
                                    : Colors.grey.shade200,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  habit.emoji,
                                  style: const TextStyle(fontSize: 24),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Información del hábito
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    habit.nombre,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    habit.descripcion,
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Checkbox
                            Checkbox(
                              value: isSelected,
                              onChanged: (bool? value) {
                                setState(() {
                                  _selectedHabit = value! ? habit : null;
                                });
                              },
                              activeColor: primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              // Botón eliminar
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _selectedHabit == null
                      ? null
                      : () {
                          // TODO: Implementar la eliminación del hábito
                          print('Eliminar hábito: ${_selectedHabit?.toJson()}');
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    disabledBackgroundColor: Colors.grey.shade300,
                  ),
                  child: const Text(
                    'ELIMINAR HÁBITO',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}