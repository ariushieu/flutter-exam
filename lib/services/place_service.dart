import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place.dart';

class PlaceService {
  static const String baseUrl = 'http://localhost:8080/api/places';

  // Get all places
  Future<List<Place>> getAllPlace() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Place.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load places: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching places: $e');
    }
  }

  // Get place by ID
  Future<Place> getPlaceById(int id) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$id'));

      if (response.statusCode == 200) {
        return Place.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load place: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching place: $e');
    }
  }

  // Create new place
  Future<Place> createPlace(Place place) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(place.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Place.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create place: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error creating place: $e');
    }
  }

  // Update place
  Future<Place> updatePlace(int id, Place place) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(place.toJson()),
      );

      if (response.statusCode == 200) {
        return Place.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update place: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error updating place: $e');
    }
  }

  // Delete place
  Future<void> deletePlace(int id) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl/$id'));

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('Failed to delete place: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error deleting place: $e');
    }
  }
}
