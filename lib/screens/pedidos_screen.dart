import 'package:flutter/material.dart';
import 'detalle_pedido_screen.dart';

class PedidosScreen extends StatefulWidget {
  final List<Map<String, String>> pedidos;
  final String choferActual;
  final Function(int) onTomarPedido;
  final VoidCallback onActualizar;

  const PedidosScreen({
    super.key,
    required this.pedidos,
    required this.choferActual,
    required this.onTomarPedido,
    required this.onActualizar,
  });

  @override
  State<PedidosScreen> createState() => _PedidosScreenState();
}

class _PedidosScreenState extends State<PedidosScreen> {
  Color obtenerColorEstado(String estado) {
    if (estado == 'Asignado') return Colors.blue;
    if (estado == 'En ruta') return Colors.purple;
    if (estado == 'Entregado') return Colors.green;
    if (estado == 'Recolectado') return Colors.teal;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    final misPedidos = widget.pedidos
        .asMap()
        .entries
        .where((entry) => entry.value['asignado'] == widget.choferActual)
        .toList();

    final pedidosDisponibles = widget.pedidos
        .asMap()
        .entries
        .where((entry) => entry.value['asignado']!.isEmpty)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Pedidos GMP',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFF31C37C),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hola 👷',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 5),
                Text(
                  widget.choferActual,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  '${misPedidos.length} pedidos asignados / ${pedidosDisponibles.length} disponibles',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Mis pedidos',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          if (misPedidos.isEmpty)
            emptyMessage('Aún no tienes pedidos asignados.'),

          ...misPedidos.map((entry) {
            return pedidoCard(
              context: context,
              index: entry.key,
              pedido: entry.value,
              mostrarBotonTomar: false,
            );
          }),

          const SizedBox(height: 15),

          const Text(
            'Pedidos disponibles',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          if (pedidosDisponibles.isEmpty)
            emptyMessage('No hay pedidos disponibles por el momento.'),

          ...pedidosDisponibles.map((entry) {
            return pedidoCard(
              context: context,
              index: entry.key,
              pedido: entry.value,
              mostrarBotonTomar: true,
            );
          }),
        ],
      ),
    );
  }

  Widget emptyMessage(String texto) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(texto, style: const TextStyle(color: Colors.black54)),
    );
  }

  Widget pedidoCard({
    required BuildContext context,
    required int index,
    required Map<String, String> pedido,
    required bool mostrarBotonTomar,
  }) {
    final colorEstado = obtenerColorEstado(pedido['estado']!);

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetallePedidoScreen(pedido: pedido),
          ),
        );

        widget.onActualizar();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  pedido['pedido']!,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF31C37C),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: colorEstado.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    pedido['estado']!,
                    style: TextStyle(
                      color: colorEstado,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                const Icon(Icons.business, color: Colors.black54),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    pedido['cliente']!,
                    style: const TextStyle(fontSize: 17),
                  ),
                ),
              ],
            ),

            if (pedido['asignado']!.isNotEmpty) ...[
              const SizedBox(height: 15),
              Row(
                children: [
                  const Icon(Icons.person, color: Color(0xFF31C37C)),
                  const SizedBox(width: 10),
                  Text(
                    'Asignado a: ${pedido['asignado']}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF31C37C),
                      side: const BorderSide(color: Color(0xFF31C37C)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              DetallePedidoScreen(pedido: pedido),
                        ),
                      );

                      widget.onActualizar();
                    },
                    child: const Text('Ver detalle'),
                  ),
                ),

                if (mostrarBotonTomar) ...[
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF31C37C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        widget.onTomarPedido(index);
                      },
                      child: const Text(
                        'Tomar',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
