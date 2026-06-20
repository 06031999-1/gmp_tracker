import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'mapa_screen.dart';

class DetallePedidoScreen extends StatefulWidget {
  final Map<String, String> pedido;

  const DetallePedidoScreen({super.key, required this.pedido});

  @override
  State<DetallePedidoScreen> createState() => _DetallePedidoScreenState();
}

class _DetallePedidoScreenState extends State<DetallePedidoScreen> {
  late String estado;

  File? evidenciaImagen;
  final ImagePicker picker = ImagePicker();

  Future<void> tomarEvidencia() async {
    final XFile? imagen = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 70,
    );

    if (imagen != null) {
      setState(() {
        evidenciaImagen = File(imagen.path);
      });
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Evidencia capturada correctamente'),
          backgroundColor: Color(0xFF31C37C),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    estado = widget.pedido['estado']!;
  }

  void cambiarEstado(String nuevoEstado) {
    setState(() {
      estado = nuevoEstado;
      widget.pedido['estado'] = nuevoEstado;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Estado actualizado a: $nuevoEstado'),
        backgroundColor: const Color(0xFF31C37C),
      ),
    );
  }

  Color obtenerColorEstado(String estado) {
    if (estado == 'Asignado') return Colors.blue;
    if (estado == 'En ruta') return Colors.purple;
    if (estado == 'Entregado') return Colors.green;
    if (estado == 'Recolectado') return Colors.teal;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    final colorEstado = obtenerColorEstado(estado);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Detalle del pedido',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            widget.pedido['pedido']!,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF31C37C),
            ),
          ),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: colorEstado.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              estado,
              style: TextStyle(
                color: colorEstado,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),

          const SizedBox(height: 20),

          infoCard(
            icon: Icons.business,
            title: 'Cliente',
            content: widget.pedido['cliente']!,
          ),

          infoCard(
            icon: Icons.person,
            title: 'Chofer asignado',
            content: widget.pedido['asignado']!.isEmpty
                ? 'Sin asignar'
                : widget.pedido['asignado']!,
          ),

          infoCard(
            icon: Icons.location_on,
            title: 'Dirección',
            content: widget.pedido['direccion']!,
          ),

          infoCard(
            icon: Icons.construction,
            title: 'Equipo rentado',
            content: widget.pedido['equipo']!,
          ),

          infoCard(
            icon: Icons.calendar_month,
            title: 'Fecha de entrega',
            content: widget.pedido['fecha']!,
          ),

          infoCard(
            icon: Icons.phone,
            title: 'Teléfono',
            content: widget.pedido['telefono']!,
          ),

          infoCard(
            icon: Icons.notes,
            title: 'Notas',
            content: widget.pedido['notas']!,
          ),
          const SizedBox(height: 10),

          const Text(
            'Actualizar estado',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          estadoButton(
            texto: 'Iniciar ruta',
            icono: Icons.local_shipping,
            color: Colors.purple,
            onPressed: () {
              cambiarEstado('En ruta');
            },
          ),

          estadoButton(
            texto: 'Marcar entregado',
            icono: Icons.check_circle,
            color: Colors.green,
            onPressed: () {
              cambiarEstado('Entregado');
            },
          ),

          estadoButton(
            texto: 'Marcar recolectado',
            icono: Icons.inventory,
            color: Colors.teal,
            onPressed: () {
              cambiarEstado('Recolectado');
            },
          ),

          const SizedBox(height: 15),

          const SizedBox(height: 10),

          const Text(
            'Evidencia de entrega',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          if (evidenciaImagen != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(18),

              child: Image.file(
                evidenciaImagen!,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
          else
            Container(
              height: 150,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: const Center(
                child: Text(
                  'Sin evidencia capturada',
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            ),

          const SizedBox(height: 15),

          SizedBox(
            height: 55,

            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF31C37C),

                side: const BorderSide(color: Color(0xFF31C37C)),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),

              onPressed: tomarEvidencia,

              icon: const Icon(Icons.camera_alt),

              label: const Text(
                'TOMAR EVIDENCIA',

                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 55,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF31C37C),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MapaScreen()),
                );
              },
              icon: const Icon(Icons.map, color: Colors.white),
              label: const Text(
                'VER UBICACIÓN EN MAPA',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoCard({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF31C37C)),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF31C37C),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(content, style: const TextStyle(fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget estadoButton({
    required String texto,
    required IconData icono,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      height: 52,
      child: OutlinedButton.icon(
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icono),
        label: Text(texto, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
