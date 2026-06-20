import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import 'pedidos_screen.dart';
import 'mapa_screen.dart';
import 'perfil_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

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

  int contarEstado(String estado) {
    return pedidos.where((pedido) => pedido['estado'] == estado).length;
  }

  void tomarPedido(int index) {
    setState(() {
      pedidos[index]['estado'] = 'Asignado';
      pedidos[index]['asignado'] = choferActual;
    });
  }

  void actualizarPantalla() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      DashboardScreen(
        pendientes: contarEstado('Pendiente'),
        asignados: contarEstado('Asignado'),
        enRuta: contarEstado('En ruta'),
        entregados: contarEstado('Entregado'),
        recolectados: contarEstado('Recolectado'),
      ),
      PedidosScreen(
        pedidos: pedidos,
        choferActual: choferActual,
        onTomarPedido: tomarPedido,
        onActualizar: actualizarPantalla,
      ),
      const MapaScreen(),
      const PerfilScreen(),
    ];

    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF31C37C),
        unselectedItemColor: Colors.black45,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Pedidos'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Mapa'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
