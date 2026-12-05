import 'package:express_bites/domain/entities/nuevo_pedido.dart';
import 'package:express_bites/domain/entities/pedido.dart';
import 'package:express_bites/domain/entities/pedidos_activos.dart';

abstract interface class PedidosRepository {
  /// Id para un pedido nuevo. Reutilizarlo al reintentar evita duplicados.
  String nuevoId();
  Future<Pedido> crear(String id, String uid, NuevoPedido nuevo);
  Stream<List<Pedido>> observarMios(String uid);
  Stream<PedidosActivos> observarActivos();
  Future<void> cambiarEstado(String id, EstadoPedido estado);
}
