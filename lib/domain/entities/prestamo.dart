class Prestamo{
  final int id;
  final int idCliente;
  final double montoOriginal;
  final double tasaInteres;
  final String frecuenciaPago;
  String estado;
  double saldoPendiente;

  Prestamo({
    required this.id,
    required this.idCliente,
    required this.montoOriginal,
    required this.tasaInteres,
    required this.frecuenciaPago,
    required this.estado,
    required this.saldoPendiente,
  });
}