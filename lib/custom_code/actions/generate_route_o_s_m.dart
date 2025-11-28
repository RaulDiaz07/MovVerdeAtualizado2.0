// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:latlong2/latlong.dart' as osm; // LatLng do latlong2
import '/flutter_flow/lat_lng.dart' as ff; // LatLng do FlutterFlow

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';

/// Função principal — agora retorna List<ff.LatLng>
Future<List<ff.LatLng>> generateRouteOSM(String coordenadas) async {
  try {
    final parts = coordenadas.split(',');
    if (parts.length != 2) throw Exception("Coordenadas inválidas");

    final destLat = double.parse(parts[0].trim());
    final destLng = double.parse(parts[1].trim());

    // Posição atual do usuário
    Position pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final userLat = pos.latitude;
    final userLng = pos.longitude;

    // URL OSRM
    final url =
        "https://router.project-osrm.org/route/v1/driving/$userLng,$userLat;$destLng,$destLat?overview=full&geometries=geojson";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("Erro ao buscar rota");
    }

    final data = jsonDecode(response.body);
    final coords = data["routes"][0]["geometry"]["coordinates"];

    // Primeiro cria uma lista com osm.LatLng
    List<osm.LatLng> osmPoints = coords
        .map<osm.LatLng>((c) => osm.LatLng(c[1].toDouble(), c[0].toDouble()))
        .toList();

    // Converte para LatLng do FlutterFlow
    return osmPoints.map((p) => ff.LatLng(p.latitude, p.longitude)).toList();
  } catch (e) {
    print("Erro ao gerar rota: $e");
    return [];
  }
}
