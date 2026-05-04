// lib/presentation/screens/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:loan_admin/presentation/screens/clientes_screen.dart';
import 'package:loan_admin/presentation/screens/pantalla_reportes_screen.dart';
import 'package:loan_admin/presentation/screens/prestamos_screen.dart';
import 'package:loan_admin/presentation/screens/registro_cliente_screen.dart';
import 'package:provider/provider.dart';
import '../state/prestamo_notifier.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  int _currentIndex = 0;

  // ✅ Pantallas del BottomNavigation (SIN recursión)
  late final List<Widget> _screens = [
    _buildDashboardContent(),
    ClientesScreen(),
    ReportesScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PrestamoNotifier>().cargarPrestamos();
    });
  }

  // ✅ CONTENIDO DEL DASHBOARD (lo que ya tenías)
  Widget _buildDashboardContent() {
    return Consumer<PrestamoNotifier>(
      builder: (context, notifier, child) {
        if (notifier.isLoading) {
          return Center(
            child: CircularProgressIndicator(color: Colors.white),
          );
        }

        double capitalPrestado = notifier.prestamos.fold(
          0,
              (sum, item) => sum + item.montoOriginal,
        );

        int prestamosActivos = notifier.prestamos
            .where((p) => p.estado == 'ACTIVO')
            .length;

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: ListView(
            padding: EdgeInsets.all(20),
            children: [
              Text(
                "Resumen General",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),

              Card(
                elevation: 2,
                child: ListTile(
                  leading: Icon(Icons.attach_money, color: Colors.green),
                  title: Text("Capital Prestado"),
                  trailing: Text(
                    "\$${capitalPrestado.toStringAsFixed(2)}",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              Card(
                elevation: 2,
                child: ListTile(
                  leading: Icon(Icons.assignment, color: Colors.blue),
                  title: Text("Préstamos Activos"),
                  trailing: Text("$prestamosActivos"),
                ),
              ),

              SizedBox(height: 20),

              Text(
                "Actividad Reciente",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),

              notifier.prestamos.isEmpty
                  ? Center(child: Text("No hay actividad aún"))
                  : Column(
                children: notifier.prestamos.take(5).map((p) {
                  return Card(
                    child: ListTile(
                      leading: Icon(Icons.person_outline),
                      title: Text("Préstamo"),
                      subtitle:
                      Text("Saldo: \$${p.saldoPendiente}"),
                      trailing: Text(
                        p.estado,
                        style: TextStyle(
                          color: p.estado == 'MORA'
                              ? Colors.red
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[800],

      appBar: AppBar(
        title: Text(
          'Administrador',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      // ✅ CLAVE: usar el índice
      body: _screens[_currentIndex],

      floatingActionButton: SpeedDial(
        child: Icon(Icons.remove_red_eye_sharp),
        children: [
          SpeedDialChild(
            child: Icon(Icons.person_add),
            label: 'Registrar cliente',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RegistroClienteScreen(),
                ),
              );
            },
          ),
          SpeedDialChild(
            child: Icon(Icons.credit_card),
            label: 'Ver prestamos',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PrestamosScreen(),
                ),
              );
            },
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Clientes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Reportes',
          ),
        ],
      ),
    );
  }
}