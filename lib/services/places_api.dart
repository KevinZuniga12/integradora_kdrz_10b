import 'package:dio/dio.dart';
import '../models/place.dart';

class PlacesApi {
  // IMPORTANTE: Cambia esta URL por la de tu API backend
  // Ejemplo: "http://localhost:3000" o "http://10.0.2.2:3000" para Android emulator
  final Dio _dio = Dio(
    BaseOptions(baseUrl: "http://localhost:3000"),
  );

  /// Obtiene todos los lugares desde la API
  Future<List<Place>> getPlaces() async {
    try {
      final response = await _dio.get("/places");
      final data = response.data as List;
      return data.map((json) => Place.fromJson(json)).toList();
    } catch (e) {
      print("Error al obtener lugares: $e");
      rethrow;
    }
  }

  /// Crea un nuevo lugar en la API
  Future<Place> createPlace(
    String name,
    String description,
    double lat,
    double lng,
  ) async {
    try {
      final response = await _dio.post(
        "/places",
        data: {
          "name": name,
          "description": description,
          "lat": lat,
          "lng": lng,
        },
      );
      return Place.fromJson(response.data);
    } catch (e) {
      print("Error al crear lugar: $e");
      rethrow;
    }
  }

  /// (Opcional) Elimina un lugar por su ID
  Future<void> deletePlace(String id) async {
    try {
      await _dio.delete("/places/$id");
    } catch (e) {
      print("Error al eliminar lugar: $e");
      rethrow;
    }
  }
}
