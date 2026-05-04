// lib/core/database/isar_service.dart
import 'package:isar/isar.dart';
import 'package:loan_admin/data/models/pago_model.dart';
import 'package:path_provider/path_provider.dart';
import '../../data/models/cliente_model.dart';
import '../../data/models/prestamo_model.dart';

class IsarService {
  // 1. Instancia privada y estática
  static late Isar _db;
  static bool _isInitialized = false;

  // 2. Constructor privado
  IsarService._();

  // 3. Método global de acceso
  static Future<Isar> getInstance() async {
    if (!_isInitialized) {
      final dir = await getApplicationDocumentsDirectory();
      _db = await Isar.open(
        [ClienteModelSchema, PrestamoModelSchema, PagoModelSchema], // Aquí agregarás ClienteModelSchema luego
        directory: dir.path,
      );
      _isInitialized = true;
    }
    return _db;
  }
}