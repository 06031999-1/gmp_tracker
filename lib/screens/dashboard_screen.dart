import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  final int pendientes;
  final int asignados;
  final int enRuta;
  final int entregados;
  final int recolectados;

  const DashboardScreen({
    super.key,
    required this.pendientes,
    required this.asignados,
    required this.enRuta,
    required this.entregados,
    required this.recolectados,
  });

  @override
  Widget build(BuildContext context) {
    final int totalPedidos =
        pendientes + asignados + enRuta + entregados + recolectados;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Dashboard GMP',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF31C37C),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Resumen operativo',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 8),
                const Text(
                  'GMP Tracker',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Total de pedidos registrados: $totalPedidos',
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Indicadores del día',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: statCard(
                  icon: Icons.pending_actions,
                  title: 'Pendientes',
                  value: pendientes.toString(),
                  color: Colors.orange,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: statCard(
                  icon: Icons.assignment_ind,
                  title: 'Asignados',
                  value: asignados.toString(),
                  color: Colors.blue,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: statCard(
                  icon: Icons.local_shipping,
                  title: 'En ruta',
                  value: enRuta.toString(),
                  color: Colors.purple,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: statCard(
                  icon: Icons.check_circle,
                  title: 'Entregados',
                  value: entregados.toString(),
                  color: Colors.green,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              Expanded(
                child: statCard(
                  icon: Icons.inventory,
                  title: 'Recolectados',
                  value: recolectados.toString(),
                  color: Colors.teal,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: statCard(
                  icon: Icons.list_alt,
                  title: 'Total',
                  value: totalPedidos.toString(),
                  color: const Color(0xFF31C37C),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          const Text(
            'Actividad reciente',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          activityCard(
            icon: Icons.assignment,
            title: 'Pedidos registrados',
            subtitle:
                'Actualmente existen $totalPedidos pedidos en el sistema.',
          ),

          activityCard(
            icon: Icons.person,
            title: 'Pedidos asignados',
            subtitle: '$asignados pedidos fueron asignados a chofer.',
          ),

          activityCard(
            icon: Icons.check_circle,
            title: 'Pedidos entregados',
            subtitle: '$entregados pedidos se encuentran entregados.',
          ),
        ],
      ),
    );
  }

  static Widget statCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 35),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  static Widget activityCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF31C37C)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                Text(subtitle, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
