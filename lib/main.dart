import 'package:flutter/material.dart';

void main() {
  runApp(const ParkCavControlApp());
}

class ParkCavColors {
  static const Color fondoPrincipal = Color(0xFF070D19);
  static const Color superficieOscura = Color(0xFF0E1626);
  static const Color superficieSecundaria = Color(0xFF0B1220);
  static const Color campoInput = Color(0xFF162033);
  static const Color bordeSutil = Color(0xFF1E293B);
  static const Color verdePrimario = Color(0xFF16A34A);
  static const Color verdeClaro = Color(0xFF4ADE80);
  static const Color textoPrincipal = Color(0xFFF8FAFC);
  static const Color textoSecundario = Color(0xFF94A3B8);
}

class RegistroVehiculo {
  final String placa;
  final String tipo;
  final String conductor;
  final String plaza;
  final String fechaIngreso;
  String? fechaSalida;
  String estado;

  RegistroVehiculo({
    required this.placa,
    required this.tipo,
    required this.conductor,
    required this.plaza,
    required this.fechaIngreso,
    this.fechaSalida,
    required this.estado,
  });
}

class ParkCavControlApp extends StatelessWidget {
  const ParkCavControlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ParkCavControl Móvil',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ParkCavColors.fondoPrincipal,
        primaryColor: ParkCavColors.verdePrimario,
        colorScheme: const ColorScheme.dark(
          primary: ParkCavColors.verdePrimario,
          secondary: ParkCavColors.verdeClaro,
          surface: ParkCavColors.superficieOscura,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: ParkCavColors.superficieSecundaria,
          foregroundColor: ParkCavColors.textoPrincipal,
          elevation: 0,
        ),
      ),
      home: const BienvenidaScreen(),
    );
  }
}

// 1. VENTANA INICIAL DE BIENVENIDA
class BienvenidaScreen extends StatelessWidget {
  const BienvenidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 150,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: ParkCavColors.superficieOscura,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: ParkCavColors.bordeSutil),
                ),
                child: Image.asset(
                  'assets/images/logo_parkcav.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.local_parking,
                          size: 64,
                          color: ParkCavColors.verdeClaro,
                        ),
                        SizedBox(height: 6),
                        Text(
                          'PARK-CAV CONTROL',
                          style: TextStyle(
                            color: ParkCavColors.verdeClaro,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'Bienvenido a ParkCavControl',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: ParkCavColors.textoPrincipal,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Gestión operativa de parqueadero: registro de ingresos, asignación de plazas y consulta de vehículos.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: ParkCavColors.textoSecundario,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ParkCavColors.verdePrimario,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MenuPrincipalScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text(
                  'Ir al menú principal',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 2. MENÚ PRINCIPAL DE OPCIONES
class MenuPrincipalScreen extends StatefulWidget {
  const MenuPrincipalScreen({super.key});

  @override
  State<MenuPrincipalScreen> createState() => _MenuPrincipalScreenState();
}

class _MenuPrincipalScreenState extends State<MenuPrincipalScreen> {
  final List<RegistroVehiculo> _vehiculos = [
    RegistroVehiculo(
      placa: 'ABC123',
      tipo: 'CARRO',
      conductor: 'Laura Gomez',
      plaza: 'A-01',
      fechaIngreso: '2026-12-12 08:15',
      estado: 'EN PARQUEADERO',
    ),
    RegistroVehiculo(
      placa: 'XYZ789',
      tipo: 'MOTO',
      conductor: 'Andres Rojas',
      plaza: 'M-01',
      fechaIngreso: '2026-12-11 10:30',
      fechaSalida: '2026-12-11 13:00',
      estado: 'SALIDA',
    ),
  ];

  void _mostrarModalSede() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: ParkCavColors.superficieOscura,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Row(
          children: [
            Icon(Icons.storefront, color: ParkCavColors.verdeClaro),
            SizedBox(width: 8),
            Text('Sede Principal'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sede Centro · Bogotá', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 6),
            Text(
              'Zonas activas: Zona A - Sótano 1 y Zona B - Motos.',
              style: TextStyle(color: ParkCavColors.textoSecundario, fontSize: 13),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Cerrar',
              style: TextStyle(color: ParkCavColors.verdeClaro),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activos = _vehiculos.where((v) => v.estado == 'EN PARQUEADERO').length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Menú Principal'),
        actions: [
          IconButton(
            tooltip: 'Información de sede',
            onPressed: _mostrarModalSede,
            icon: const Icon(Icons.info_outline, color: ParkCavColors.verdeClaro),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: ParkCavColors.superficieOscura,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: ParkCavColors.bordeSutil),
            ),
            child: Row(
              children: [
                const Icon(Icons.directions_car, color: ParkCavColors.verdeClaro, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Operación del Parqueadero',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      Text(
                        'Vehículos en parqueadero: $activos',
                        style: const TextStyle(color: ParkCavColors.verdeClaro, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Card(
            color: ParkCavColors.superficieOscura,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: ParkCavColors.bordeSutil),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              leading: const CircleAvatar(
                backgroundColor: Color(0x2616A34A),
                child: Icon(Icons.login, color: ParkCavColors.verdeClaro),
              ),
              title: const Text(
                'Registrar Ingreso de Vehículo',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                'Asigna plaza y registra entrada del vehículo',
                style: TextStyle(color: ParkCavColors.textoSecundario),
              ),
              trailing: const Icon(Icons.chevron_right, color: ParkCavColors.textoSecundario),
              onTap: () async {
                final nuevo = await Navigator.push<RegistroVehiculo>(
                  context,
                  MaterialPageRoute(builder: (_) => const IngresoVehiculoScreen()),
                );
                if (nuevo != null) {
                  setState(() => _vehiculos.insert(0, nuevo));
                }
              },
            ),
          ),
          const SizedBox(height: 10),
          Card(
            color: ParkCavColors.superficieOscura,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: ParkCavColors.bordeSutil),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              leading: const CircleAvatar(
                backgroundColor: Color(0x2616A34A),
                child: Icon(Icons.search, color: ParkCavColors.verdeClaro),
              ),
              title: const Text(
                'Consultar Vehículos',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                'Busca por placa o conductor y revisa su estado',
                style: TextStyle(color: ParkCavColors.textoSecundario),
              ),
              trailing: const Icon(Icons.chevron_right, color: ParkCavColors.textoSecundario),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConsultaVehiculosScreen(vehiculos: _vehiculos),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// 3A. VENTANA FUNCIONAL 1: REGISTRAR INGRESO
class IngresoVehiculoScreen extends StatefulWidget {
  const IngresoVehiculoScreen({super.key});

  @override
  State<IngresoVehiculoScreen> createState() => _IngresoVehiculoScreenState();
}

class _IngresoVehiculoScreenState extends State<IngresoVehiculoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _placaCtrl = TextEditingController();
  final _conductorCtrl = TextEditingController();
  String _tipoVehiculo = 'CARRO';
  String _plazaAsignada = 'A-03';

  @override
  void dispose() {
    _placaCtrl.dispose();
    _conductorCtrl.dispose();
    super.dispose();
  }

  void _procesarIngreso() {
    if (!_formKey.currentState!.validate()) return;

    final registro = RegistroVehiculo(
      placa: _placaCtrl.text.trim().toUpperCase(),
      tipo: _tipoVehiculo,
      conductor: _conductorCtrl.text.trim().isEmpty
          ? 'Conductor no registrado'
          : _conductorCtrl.text.trim(),
      plaza: _tipoVehiculo == 'MOTO' ? 'M-03' : _plazaAsignada,
      fechaIngreso: '2026-12-12 14:15',
      estado: 'EN PARQUEADERO',
    );

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: ParkCavColors.superficieOscura,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Row(
          children: [
            Icon(Icons.check_circle, color: ParkCavColors.verdeClaro),
            SizedBox(width: 8),
            Text('Ingreso Registrado'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Placa: ${registro.placa}'),
            Text('Tipo: ${registro.tipo}'),
            Text('Conductor: ${registro.conductor}'),
            Text('Plaza asignada: ${registro.plaza}'),
          ],
        ),
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: ParkCavColors.verdePrimario,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context, registro);
            },
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrar Ingreso')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _placaCtrl,
                textCapitalization: TextCapitalization.characters,
                decoration: InputDecoration(
                  labelText: 'Placa del vehículo',
                  prefixIcon: const Icon(Icons.pin, color: ParkCavColors.verdeClaro),
                  filled: true,
                  fillColor: ParkCavColors.campoInput,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (val) =>
                    (val == null || val.trim().isEmpty) ? 'Ingresa la placa' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _tipoVehiculo,
                dropdownColor: ParkCavColors.campoInput,
                decoration: InputDecoration(
                  labelText: 'Tipo de vehículo',
                  prefixIcon: const Icon(Icons.category, color: ParkCavColors.verdeClaro),
                  filled: true,
                  fillColor: ParkCavColors.campoInput,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: const [
                  DropdownMenuItem(value: 'CARRO', child: Text('Automóvil (CARRO)')),
                  DropdownMenuItem(value: 'MOTO', child: Text('Motocicleta (MOTO)')),
                  DropdownMenuItem(value: 'CAMIONETA', child: Text('Camioneta')),
                  DropdownMenuItem(value: 'BICICLETA', child: Text('Bicicleta')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _tipoVehiculo = val);
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _plazaAsignada,
                dropdownColor: ParkCavColors.campoInput,
                decoration: InputDecoration(
                  labelText: 'Plaza disponible',
                  prefixIcon: const Icon(Icons.local_parking, color: ParkCavColors.verdeClaro),
                  filled: true,
                  fillColor: ParkCavColors.campoInput,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: const [
                  DropdownMenuItem(value: 'A-03', child: Text('A-03 (Zona A)')),
                  DropdownMenuItem(value: 'A-04', child: Text('A-04 (Zona A)')),
                  DropdownMenuItem(value: 'M-03', child: Text('M-03 (Zona B - Motos)')),
                ],
                onChanged: (val) {
                  if (val != null) setState(() => _plazaAsignada = val);
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _conductorCtrl,
                decoration: InputDecoration(
                  labelText: 'Nombre del conductor (opcional)',
                  prefixIcon: const Icon(Icons.person, color: ParkCavColors.verdeClaro),
                  filled: true,
                  fillColor: ParkCavColors.campoInput,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ParkCavColors.verdePrimario,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _procesarIngreso,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Guardar ingreso',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 3B. VENTANA FUNCIONAL 2: CONSULTA DE VEHÍCULOS (PLACA O CONDUCTOR)
class ConsultaVehiculosScreen extends StatefulWidget {
  final List<RegistroVehiculo> vehiculos;

  const ConsultaVehiculosScreen({super.key, required this.vehiculos});

  @override
  State<ConsultaVehiculosScreen> createState() => _ConsultaVehiculosScreenState();
}

class _ConsultaVehiculosScreenState extends State<ConsultaVehiculosScreen> {
  final TextEditingController _busquedaCtrl = TextEditingController();
  String _filtro = '';

  @override
  void dispose() {
    _busquedaCtrl.dispose();
    super.dispose();
  }

  void _abrirDetalleModal(RegistroVehiculo v) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: ParkCavColors.superficieOscura,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Text('${v.placa} · ${v.estado}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tipo: ${v.tipo}'),
            Text('Conductor: ${v.conductor}'),
            Text('Plaza: ${v.plaza}'),
            Text('Ingreso: ${v.fechaIngreso}'),
            Text('Salida: ${v.fechaSalida ?? "Aún en parqueadero"}'),
          ],
        ),
        actions: [
          if (v.estado == 'EN PARQUEADERO')
            TextButton(
              onPressed: () {
                setState(() {
                  v.estado = 'SALIDA';
                  v.fechaSalida = '2026-12-12 14:20';
                });
                Navigator.pop(ctx);
              },
              child: const Text(
                'Marcar salida',
                style: TextStyle(color: ParkCavColors.verdeClaro),
              ),
            ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtrados = widget.vehiculos.where((v) {
      final q = _filtro.trim().toUpperCase();
      if (q.isEmpty) return true;
      return v.placa.toUpperCase().contains(q) ||
          v.conductor.toUpperCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Consulta de Vehículos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _busquedaCtrl,
              onChanged: (val) => setState(() => _filtro = val),
              decoration: InputDecoration(
                hintText: 'Buscar por placa o nombre de conductor...',
                prefixIcon: const Icon(Icons.search, color: ParkCavColors.verdeClaro),
                suffixIcon: _filtro.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _busquedaCtrl.clear();
                          setState(() => _filtro = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: ParkCavColors.campoInput,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: filtrados.isEmpty
                ? const Center(
                    child: Text(
                      'No se encontraron vehículos con ese criterio.',
                      style: TextStyle(color: ParkCavColors.textoSecundario),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filtrados.length,
                    itemBuilder: (context, index) {
                      final v = filtrados[index];
                      final enParqueadero = v.estado == 'EN PARQUEADERO';
                      return Card(
                        color: ParkCavColors.superficieOscura,
                        margin: const EdgeInsets.only(bottom: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: ParkCavColors.bordeSutil),
                        ),
                        child: ListTile(
                          leading: Icon(
                            v.tipo == 'MOTO' ? Icons.two_wheeler : Icons.directions_car,
                            color: enParqueadero
                                ? ParkCavColors.verdeClaro
                                : ParkCavColors.textoSecundario,
                          ),
                          title: Text(
                            '${v.placa} · ${v.conductor}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${v.tipo} · Plaza ${v.plaza} · Ingreso: ${v.fechaIngreso}',
                            style: const TextStyle(
                              color: ParkCavColors.textoSecundario,
                              fontSize: 12,
                            ),
                          ),
                          trailing: Text(
                            v.estado,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: enParqueadero
                                  ? ParkCavColors.verdeClaro
                                  : ParkCavColors.textoSecundario,
                            ),
                          ),
                          onTap: () => _abrirDetalleModal(v),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}