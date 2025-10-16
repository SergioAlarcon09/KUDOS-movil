class Habit {
  final int id;
  final int usuarioId;
  final String nombre;
  final String descripcion;
  final String emoji;
  final String color;
  final String frecuencia;
  final String? diasSemana;
  final int? vecesPorSemana;
  final int objetivoDiario;
  final String horaPreferida;
  final int rachaActual;
  final int rachaMaxima;
  final bool activo;
  final DateTime fechaInicio;
  final DateTime? fechaFin;
  final DateTime createdAt;
  final DateTime updatedAt;

  Habit({
    required this.id,
    required this.usuarioId,
    required this.nombre,
    required this.descripcion,
    required this.emoji,
    required this.color,
    required this.frecuencia,
    this.diasSemana,
    this.vecesPorSemana,
    required this.objetivoDiario,
    required this.horaPreferida,
    required this.rachaActual,
    required this.rachaMaxima,
    required this.activo,
    required this.fechaInicio,
    this.fechaFin,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Habit.fromJson(Map<String, dynamic> json) {
    return Habit(
      id: json['id'],
      usuarioId: json['usuarioId'],
      nombre: json['nombre'],
      descripcion: json['descripcion'],
      emoji: json['emoji'],
      color: json['color'],
      frecuencia: json['frecuencia'],
      diasSemana: json['diasSemana'],
      vecesPorSemana: json['vecesPorSemana'],
      objetivoDiario: json['objetivoDiario'],
      horaPreferida: json['horaPreferida'],
      rachaActual: json['rachaActual'],
      rachaMaxima: json['rachaMaxima'],
      activo: json['activo'],
      fechaInicio: DateTime.parse(json['fechaInicio']),
      fechaFin: json['fechaFin'] != null ? DateTime.parse(json['fechaFin']) : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'usuarioId': usuarioId,
      'nombre': nombre,
      'descripcion': descripcion,
      'emoji': emoji,
      'color': color,
      'frecuencia': frecuencia,
      'diasSemana': diasSemana,
      'vecesPorSemana': vecesPorSemana,
      'objetivoDiario': objetivoDiario,
      'horaPreferida': horaPreferida,
      'rachaActual': rachaActual,
      'rachaMaxima': rachaMaxima,
      'activo': activo,
      'fechaInicio': fechaInicio.toIso8601String(),
      'fechaFin': fechaFin?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}