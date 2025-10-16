import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:frontkudos/models/habit.dart';

class EditHabitView extends StatefulWidget {
  final Habit habit;

  const EditHabitView({super.key, required this.habit});

  @override
  State<EditHabitView> createState() => _EditHabitViewState();
}

class _EditHabitViewState extends State<EditHabitView> {
  final _formKey = GlobalKey<FormState>();
  late int? _selectedEmojiIndex;
  late Color _selectedColor;
  late String _frecuencia;
  late List<String> _diasSeleccionados;
  late TimeOfDay _horaPreferida;
  late DateTime _fechaInicio;
  late DateTime? _fechaFin;
  late bool _habilitarFechaFin;
  late bool _habito_activo;
  late int _vecesPorSemana;
  late int _objetivoDiario;
  
  // Controllers para los campos de texto
  late TextEditingController _nombreController;
  late TextEditingController _descripcionController;

  final List<String> _emojis = ['💧', '📖', '🚴', '🍽️', '🎵', '💰', '👥', '🧘', '🏋️', '📱'];
  final List<String> _diasSemana = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  @override
  void initState() {
    super.initState();
    // Inicializar controladores
    _nombreController = TextEditingController(text: widget.habit.nombre);
    _descripcionController = TextEditingController(text: widget.habit.descripcion);
    
    // Inicializar valores del hábito
    _selectedEmojiIndex = _emojis.indexOf(widget.habit.emoji);
    _selectedColor = _hexToColor(widget.habit.color);
    _frecuencia = widget.habit.frecuencia;
    _diasSeleccionados = widget.habit.diasSemana?.split(',') ?? [];
    _horaPreferida = TimeOfDay(
      hour: int.parse(widget.habit.horaPreferida.split(':')[0]),
      minute: int.parse(widget.habit.horaPreferida.split(':')[1])
    );
    _fechaInicio = widget.habit.fechaInicio;
    _fechaFin = widget.habit.fechaFin;
    _habilitarFechaFin = widget.habit.fechaFin != null;
    _habito_activo = widget.habit.activo;
    _vecesPorSemana = widget.habit.vecesPorSemana ?? 1;
    _objetivoDiario = widget.habit.objetivoDiario;
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _descripcionController.dispose();
    super.dispose();
  }

  Color _hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  String _colorToHex(Color color) {
    return '#${color.value.toRadixString(16).substring(2)}';
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF6E49C7);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: const Text(
          'Editar Hábito',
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Información básica'),
                const SizedBox(height: 16),
                // Nombre del hábito
                TextFormField(
                  controller: _nombreController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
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
                  controller: _descripcionController,
                  maxLines: 3,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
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
                // Botón editar hábito
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // TODO: Implementar la actualización del hábito
                        // Crear un nuevo objeto Habit con los datos actualizados
                        final updatedHabit = Habit(
                          id: widget.habit.id,
                          usuarioId: widget.habit.usuarioId,
                          nombre: _nombreController.text,
                          descripcion: _descripcionController.text,
                          emoji: _emojis[_selectedEmojiIndex!],
                          color: _colorToHex(_selectedColor),
                          frecuencia: _frecuencia,
                          diasSemana: _diasSeleccionados.join(','),
                          vecesPorSemana: _vecesPorSemana,
                          objetivoDiario: _objetivoDiario,
                          horaPreferida: '${_horaPreferida.hour.toString().padLeft(2, '0')}:${_horaPreferida.minute.toString().padLeft(2, '0')}:00',
                          rachaActual: widget.habit.rachaActual,
                          rachaMaxima: widget.habit.rachaMaxima,
                          activo: _habito_activo,
                          fechaInicio: _fechaInicio,
                          fechaFin: _fechaFin,
                          createdAt: widget.habit.createdAt,
                          updatedAt: DateTime.now(),
                        );
                        print('Actualizar hábito: ${updatedHabit.toJson()}');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'EDITAR HÁBITO',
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