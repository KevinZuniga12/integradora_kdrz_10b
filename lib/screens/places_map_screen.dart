import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/place.dart';

class PlacesMapScreen extends StatefulWidget {
  final Place? place; // Para mostrar un solo lugar
  final List<Place>? places; // Para mostrar varios lugares

  const PlacesMapScreen({
    super.key,
    this.place,
    this.places,
  }) : assert(place != null || places != null,
            'Debe proporcionar al menos un lugar o una lista de lugares');

  @override
  State<PlacesMapScreen> createState() => _PlacesMapScreenState();
}

class _PlacesMapScreenState extends State<PlacesMapScreen> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _setupMarkers();
  }

  void _setupMarkers() {
    if (widget.place != null) {
      // Mostrar un solo lugar
      _markers = {
        Marker(
          markerId: MarkerId(widget.place!.id),
          position: LatLng(widget.place!.lat, widget.place!.lng),
          infoWindow: InfoWindow(
            title: widget.place!.name,
            snippet: widget.place!.description,
          ),
        ),
      };
    } else if (widget.places != null && widget.places!.isNotEmpty) {
      // Mostrar varios lugares
      _markers = widget.places!
          .map(
            (place) => Marker(
              markerId: MarkerId(place.id),
              position: LatLng(place.lat, place.lng),
              infoWindow: InfoWindow(
                title: place.name,
                snippet: place.description,
              ),
            ),
          )
          .toSet();
    }
  }

  LatLng _getInitialPosition() {
    if (widget.place != null) {
      return LatLng(widget.place!.lat, widget.place!.lng);
    } else if (widget.places != null && widget.places!.isNotEmpty) {
      // Calcular el centro promedio de todos los lugares
      double avgLat = 0;
      double avgLng = 0;
      for (var place in widget.places!) {
        avgLat += place.lat;
        avgLng += place.lng;
      }
      avgLat /= widget.places!.length;
      avgLng /= widget.places!.length;
      return LatLng(avgLat, avgLng);
    }
    // Valor por defecto (México)
    return const LatLng(19.4326, -99.1332);
  }

  double _getInitialZoom() {
    // Si es un solo lugar, hacer más zoom
    if (widget.place != null) {
      return 15.0;
    }
    // Si son varios lugares, zoom más alejado
    return 12.0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.place != null
              ? widget.place!.name
              : 'Mapa de lugares (${widget.places!.length})',
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _getInitialPosition(),
          zoom: _getInitialZoom(),
        ),
        markers: _markers,
        onMapCreated: (controller) {
          setState(() {
            _mapController = controller;
          });
        },
        myLocationButtonEnabled: true,
        myLocationEnabled: true,
        mapType: MapType.normal,
        zoomControlsEnabled: true,
      ),
      floatingActionButton: widget.places != null && widget.places!.length > 1
          ? FloatingActionButton(
              onPressed: () {
                // Centrar el mapa en el promedio de todos los lugares
                _mapController?.animateCamera(
                  CameraUpdate.newLatLng(_getInitialPosition()),
                );
              },
              backgroundColor: Colors.blue,
              child: const Icon(Icons.center_focus_strong),
            )
          : null,
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}
