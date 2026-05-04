// lib/presentation/screens/reportes_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/prestamo_notifier.dart';

class ReportesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final notifier = context.watch<PrestamoNotifier>();

    return Scaffold(
      appBar: AppBar(title: Text('Reportes de Cartera'), backgroundColor: Colors.blue[900]),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Estado Financiero", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            // Indicador de Progreso Circular (Visualización de Recuperación)
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 150, height: 150,
                    child: CircularProgressIndicator(
                      value: notifier.porcentajeRecuperacion,
                      strokeWidth: 12,
                      backgroundColor: Colors.grey[200],
                      color: Colors.green,
                    ),
                  ),
                  Column(
                    children: [
                      Text("${(notifier.porcentajeRecuperacion * 100).toStringAsFixed(1)}%",
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      Text("Recuperado", style: TextStyle(color: Colors.grey)),
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 30),

            // Tarjetas de Resumen Dinámicas
            _ReportCard(
              titulo: "Capital en la Calle",
              valor: "\$${notifier.totalPendiente.toStringAsFixed(2)}",
              color: Colors.orange,
              icon: Icons.trending_up,
            ),
            _ReportCard(
              titulo: "Total Recuperado",
              valor: "\$${notifier.totalRecuperado.toStringAsFixed(2)}",
              color: Colors.green,
              icon: Icons.account_balance_wallet,
            ),
            _ReportCard(
              titulo: "Clientes en Mora",
              valor: "${notifier.cantidadEnMora}",
              color: Colors.red,
              icon: Icons.warning_amber_rounded,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final String titulo;
  final String valor;
  final Color color;
  final IconData icon;

  const _ReportCard({required this.titulo, required this.valor, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(icon, color: color, size: 30),
        title: Text(titulo, style: TextStyle(color: Colors.grey[700])),
        trailing: Text(valor, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
      ),
    );
  }
}