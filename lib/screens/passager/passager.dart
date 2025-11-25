import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

// Modèles fictifs pour bus et arrêts (remplacer par Firebase plus tard)
class Bus {
  final String id;
  final double lat;
  final double lng;

  Bus({required this.id, required this.lat, required this.lng});
}

class Arret {
  final String id;
  final double lat;
  final double lng;

  Arret({required this.id, required this.lat, required this.lng});
}

class PassagerScreen extends StatefulWidget {
  const PassagerScreen({super.key});

  @override
  _PassagerScreenState createState() => _PassagerScreenState();
}

class _PassagerScreenState extends State<PassagerScreen> {
  // Position initiale de Dakar
  final LatLng initialPosition = LatLng(14.7167, -17.4677);

  // Placeholder données
  List<Bus> buses = [
    Bus(id: "bus1", lat: 14.72, lng: -17.46),
    Bus(id: "bus2", lat: 14.715, lng: -17.465),
  ];

  List<Arret> arrets = [
    Arret(id: "arret1", lat: 14.718, lng: -17.462),
    Arret(id: "arret2", lat: 14.714, lng: -17.468),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Passager - Carte OSM"),
      ),
      body: FlutterMap(
        options: MapOptions(
          center: initialPosition,
          zoom: 14.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.keren.ddd_tracker',
          ),
          MarkerLayer(
            markers: [
              // Marqueurs des bus
              ...buses.map((bus) => Marker(
                    point: LatLng(bus.lat, bus.lng),
                    width: 40,
                    height: 40,
                    builder: (context) =>
                        Icon(Icons.directions_bus, color: Colors.blue),
                  )),
              // Marqueurs des arrêts
              ...arrets.map((arret) => Marker(
                    point: LatLng(arret.lat, arret.lng),
                    width: 30,
                    height: 30,
                    builder: (context) =>
                        Icon(Icons.location_on, color: Colors.red),
                  )),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Placeholder pour planification itinéraire
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Planification itinéraire (placeholder)")),
          );
        },
        child: Icon(Icons.directions),
        tooltip: "Planifier un itinéraire",
      ),
    );
  }
}
