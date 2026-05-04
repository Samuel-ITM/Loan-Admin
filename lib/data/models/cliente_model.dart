// lib/data/models/cliente_model.dart
import 'package:isar/isar.dart';

part 'cliente_model.g.dart';

@collection
class ClienteModel {
  Id id = Isar.autoIncrement; // ID autogenerado por Isar

  late String identificacion;
  late String nombre;
  late String telefono;
  late String direccion;
}