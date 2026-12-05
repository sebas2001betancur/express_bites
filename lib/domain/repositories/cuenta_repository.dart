import 'package:express_bites/domain/entities/usuario.dart';

abstract interface class CuentaRepository {
  Stream<Usuario?> sesion();

  /// Desde la app solo se crean clientes; el personal lo asigna el administrador.
  Future<void> registrar(String correo, String clave);
  Future<void> iniciar(String correo, String clave);
  Future<void> salir();
}
