import 'package:express_bites/domain/entities/pedido.dart';

/// Pedidos que la barra tiene por atender en un momento dado.
/// [sinConexion] es true cuando los datos salen de la copia del teléfono.
class PedidosActivos {
  const PedidosActivos(this.pedidos, {this.sinConexion = false});

  final List<Pedido> pedidos;
  final bool sinConexion;
}
