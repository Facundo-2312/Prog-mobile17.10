import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TravelCalculator(),
  ));
}

class TravelCalculator extends StatefulWidget {
  @override
  _TravelCalculatorState createState() => _TravelCalculatorState();
}

class _TravelCalculatorState extends State<TravelCalculator> {
  final _distanciaController = TextEditingController();
  final _precioController = TextEditingController();
  final _consumoController = TextEditingController();
  final _velocidadController = TextEditingController();

  String _resultadoCosto = '';
  String _resultadoTiempo = '';

  void _calcular() {
    final distancia = double.tryParse(_distanciaController.text);
    final precio = double.tryParse(_precioController.text);
    final consumo = double.tryParse(_consumoController.text);
    final velocidad = double.tryParse(_velocidadController.text);

    if (distancia == null || distancia <= 0) {
      _mostrarError('Distancia debe ser un número positivo');
      return;
    }
    if (precio == null || precio <= 0) {
      _mostrarError('Precio del combustible debe ser un número positivo');
      return;
    }
    if (consumo == null || consumo <= 0) {
      _mostrarError('Consumo del vehículo debe ser un número positivo');
      return;
    }
    if (velocidad == null || velocidad <= 0) {
      _mostrarError('Velocidad media debe ser un número positivo');
      return;
    }

    final costo = (distancia / consumo) * precio;
    final tiempo = distancia / velocidad;

    setState(() {
      _resultadoCosto = 'Costo estimado: R\$ ${costo.toStringAsFixed(2)}';
      _resultadoTiempo = 'Tiempo estimado: ${tiempo.toStringAsFixed(2)} horas';
    });
  }

  void _mostrarError(String mensaje) {
    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              title: Text('Error'),
              content: Text(mensaje),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cerrar'))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cálculo de Costo y Tiempo de Viaje')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _distanciaController,
              keyboardType:
                  TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Distancia (km)'),
            ),
            TextField(
              controller: _precioController,
              keyboardType:
                  TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Precio combustible (R\$/L)'),
            ),
            TextField(
              controller: _consumoController,
              keyboardType:
                  TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Consumo vehículo (km/L)'),
            ),
            TextField(
              controller: _velocidadController,
              keyboardType:
                  TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Velocidad media (km/h)'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _calcular,
              child: Text('Calcular'),
            ),
            SizedBox(height: 20),
            if (_resultadoCosto.isNotEmpty)
              Text(_resultadoCosto, style: TextStyle(fontSize: 18)),
            if (_resultadoTiempo.isNotEmpty)
              Text(_resultadoTiempo, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
