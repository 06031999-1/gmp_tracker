import 'package:flutter/material.dart';
import 'detalle_pedido_screen.dart';

class PedidosScreen extends StatefulWidget {
  const PedidosScreen({super.key});

  @override
  State<PedidosScreen> createState() => _PedidosScreenState();
}

class _PedidosScreenState extends State<PedidosScreen> {
  final String choferActual = 'Carlos Martínez';

  final List<Map<String, String>> pedidos = [
    {
      'pedido': '#PED-00048',
      'cliente': 'Constructora del Norte',
      'estado': 'Pendiente',
      'asignado': '',
      'direccion': 'Blvd. Benito Juárez, Playas de Rosarito, B.C.',
      'equipo': 'Retroexcavadora',
      'fecha': '18 de junio de 2026 - 08:00 AM',
      'telefono': '661-123-4567',
      'notas': 'Entregar equipo en acceso principal de obra.',
    },
    {
      'pedido': '#PED-00049',
      'cliente': 'Grupo Constructor MX',
      'estado': 'Pendiente',
      'asignado': '',
      'direccion': 'Zona Río, Tijuana, B.C.',
      'equipo': 'Andamios y tablones',
      'fecha': '18 de junio de 2026 - 10:30 AM',
      'telefono': '664-555-8899',
      'notas': 'Confirmar con encargado antes de descargar.',
    },
    {
      'pedido': '#PED-00050',
      'cliente': 'Infraestructura Global',
      'estado': 'Pendiente',
      'asignado': '',
      'direccion': 'Tecate Centro, Tecate, B.C.',
      'equipo': 'Generador eléctrico',
      'fecha': '19 de junio de 2026 - 09:00 AM',
      'telefono': '665-222-1144',
      'notas': 'Revisar que el generador lleve cableado completo.',
    },
  ];

  void tomarPedido(int index) {
    setState(() {
      pedidos[index]['estado'] = 'Asignado';
      pedidos[index]['asignado'] = choferActual;
    });
  }

  Color obtenerColorEstado(String estado) {
    if (estado == 'Asignado') {
      return Colors.blue;
    } else if (estado == 'Entregado') {
      return Colors.green;
    } else {
      return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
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
          // HEADER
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
                  choferActual,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Text(
                  '${pedidos.length} pedidos disponibles',

                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Lista de pedidos',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          ...pedidos.asMap().entries.map((entry) {
            final index = entry.key;
            final pedido = entry.value;

            final colorEstado = obtenerColorEstado(pedido['estado']!);

            return InkWell(
              borderRadius: BorderRadius.circular(22),

              onTap: () {
                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (context) => DetallePedidoScreen(pedido: pedido),
                  ),
                );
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

                            onPressed: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetallePedidoScreen(pedido: pedido),
                                ),
                              );
                            },

                            child: const Text('Ver detalle'),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF31C37C),

                              disabledBackgroundColor: Colors.grey.shade400,

                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),

                            onPressed: pedido['asignado']!.isEmpty
                                ? () {
                                    tomarPedido(index);
                                  }
                                : null,

                            child: Text(
                              pedido['asignado']!.isEmpty
                                  ? 'Tomar'
                                  : 'Asignado',

                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
