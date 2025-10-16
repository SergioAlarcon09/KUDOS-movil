import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class CreateHabitView extends StatefulWidget {
  const CreateHabitView({super.key});

  @override
  State<CreateHabitView> createState() => _CreateHabitViewState();
}

class _CreateHabitViewState extends State<CreateHabitView> {
  final _formKey = GlobalKey<FormState>();
  int? _selectedEmojiIndex;
  Color _selectedColor = const Color(0xFF6E49C7);
  String _frecuencia = 'diario';
  List<String> _diasSeleccionados = [];
  TimeOfDay _horaPreferida = TimeOfDay.now();
  DateTime _fechaInicio = DateTime.now();
  DateTime? _fechaFin;
  bool _habilitarFechaFin = false;
  bool _habito_activo = true;
  int _vecesPorSemana = 1;
  int _objetivoDiario = 1;

  final List<String> _emojis = ['💧', '📖', '🚴', '🍽️', '🎵', '💰', '👥', '🧘', '🏋️', '📱'];
  final List<String> _diasSemana = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF6E49C7);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: const Text(
          'Crear Hábito',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontFamily: 'InstrumentSans',
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Información básica'),
                const SizedBox(height: 16),
                // Nombre del hábito
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    hintText: 'Ej: Recuperar Panamá',
                    labelText: 'Nombre del hábito',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresa un nombre';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Descripción
                TextFormField(
                  maxLines: 3,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    hintText: '¿Por qué es importante para ti este hábito?',
                    labelText: 'Descripción (Opcional)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildSectionTitle('Personalización'),
                const SizedBox(height: 16),
                // Grid de emojis
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: _emojis.length,
                  itemBuilder: (context, index) {
                    final isSelected = _selectedEmojiIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedEmojiIndex = index;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected ? primaryColor : Colors.grey[200],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: Text(
                            _emojis[index],
                            style: TextStyle(
                              fontSize: 24,
                              color: isSelected ? Colors.white : Colors.black,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                _buildSectionTitle('Color del hábito'),
                const SizedBox(height: 16),
                // Selector de color
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text('Selecciona un color'),
                          content: SingleChildScrollView(
                            child: ColorPicker(
                              pickerColor: _selectedColor,
                              onColorChanged: (Color color) {
                                setState(() {
                                  _selectedColor = color;
                                });
                              },
                              enableAlpha: false,
                              displayThumbColor: true,
                              pickerAreaHeightPercent: 0.8,
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text('Listo'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: _selectedColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildSectionTitle('Frecuencia'),
                const SizedBox(height: 16),
                // Selector de frecuencia
                DropdownButtonFormField<String>(
                  value: _frecuencia,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'diario', child: Text('Diario')),
                    DropdownMenuItem(value: 'semanal', child: Text('Semanal')),
                    DropdownMenuItem(value: 'mensual', child: Text('Mensual')),
                    DropdownMenuItem(value: 'personalizado', child: Text('Personalizado')),
                  ],
                  onChanged: (String? value) {
                    setState(() {
                      _frecuencia = value!;
                    });
                  },
                ),
                if (_frecuencia == 'semanal' || _frecuencia == 'personalizado') ...[
                  const SizedBox(height: 16),
                  _buildSectionTitle('Días de la semana'),
                  const SizedBox(height: 16),
                  // Selector de días
                  Wrap(
                    spacing: 8,
                    children: _diasSemana.map((dia) {
                      final isSelected = _diasSeleccionados.contains(dia);
                      return FilterChip(
                        selected: isSelected,
                        label: Text(dia),
                        onSelected: (bool selected) {
                          setState(() {
                            if (selected) {
                              _diasSeleccionados.add(dia);
                            } else {
                              _diasSeleccionados.remove(dia);
                            }
                          });
                        },
                        selectedColor: primaryColor,
                        checkmarkColor: Colors.white,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  // Veces por semana
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Veces por semana: $_vecesPorSemana',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (_vecesPorSemana > 1) {
                                setState(() {
                                  _vecesPorSemana--;
                                });
                              }
                            },
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          Text('$_vecesPorSemana'),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _vecesPorSemana++;
                              });
                            },
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                // Objetivo diario
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Objetivo diario: $_objetivoDiario',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            if (_objetivoDiario > 1) {
                              setState(() {
                                _objetivoDiario--;
                              });
                            }
                          },
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('$_objetivoDiario'),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _objetivoDiario++;
                            });
                          },
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                _buildSectionTitle('Hora preferida'),
                const SizedBox(height: 16),
                // Selector de hora
                GestureDetector(
                  onTap: () async {
                    final TimeOfDay? picked = await showTimePicker(
                      context: context,
                      initialTime: _horaPreferida,
                    );
                    if (picked != null && picked != _horaPreferida) {
                      setState(() {
                        _horaPreferida = picked;
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${_horaPreferida.format(context)}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const Icon(Icons.access_time),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                _buildSectionTitle('Fechas'),
                const SizedBox(height: 16),
                // Fecha de inicio
                GestureDetector(
                  onTap: () async {
                    final DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: _fechaInicio,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2101),
                    );
                    if (picked != null && picked != _fechaInicio) {
                      setState(() {
                        _fechaInicio = picked;
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Fecha de inicio: ${_fechaInicio.toLocal().toString().split(' ')[0]}',
                          style: const TextStyle(fontSize: 16),
                        ),
                        const Icon(Icons.calendar_today),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                // Switch para habilitar fecha fin
                Row(
                  children: [
                    Switch(
                      value: _habilitarFechaFin,
                      onChanged: (bool value) {
                        setState(() {
                          _habilitarFechaFin = value;
                          if (!value) {
                            _fechaFin = null;
                          }
                        });
                      },
                      activeColor: primaryColor,
                    ),
                    const Text('Establecer fecha de finalización'),
                  ],
                ),
                if (_habilitarFechaFin) ...[
                  const SizedBox(height: 16),
                  // Fecha fin
                  GestureDetector(
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: _fechaFin ?? _fechaInicio.add(const Duration(days: 1)),
                        firstDate: _fechaInicio.add(const Duration(days: 1)),
                        lastDate: DateTime(2101),
                      );
                      if (picked != null) {
                        setState(() {
                          _fechaFin = picked;
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Fecha de fin: ${_fechaFin?.toLocal().toString().split(' ')[0] ?? 'No seleccionada'}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          const Icon(Icons.calendar_today),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                // Switch para hábito activo
                Row(
                  children: [
                    Switch(
                      value: _habito_activo,
                      onChanged: (bool value) {
                        setState(() {
                          _habito_activo = value;
                        });
                      },
                      activeColor: primaryColor,
                    ),
                    const Text('Hábito activo'),
                  ],
                ),
                const SizedBox(height: 32),
                // Botón crear hábito
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // TODO: Implementar la creación del hábito
                        // Aquí se enviará la información al backend
                        print('Crear hábito');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'CREAR HÁBITO',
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
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}