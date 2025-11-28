// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latLng;
import 'dart:convert';

class CustomMap extends StatefulWidget {
  const CustomMap({Key? key, this.width, this.height}) : super(key: key);

  final double? width;
  final double? height;

  @override
  State<CustomMap> createState() => _CustomMapState();
}

class _CustomMapState extends State<CustomMap>
    with SingleTickerProviderStateMixin {
  List<latLng.LatLng> _routePoints = [];
  List<Marker> _markers = [];
  String? _errorMessage;
  latLng.LatLng? _userLocation;
  Map<String, dynamic>? _selectedMarker;

  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);

    loadUserLocationAndMarkers();
  }

  Future<void> loadUserLocationAndMarkers() async {
    await getUserLocationSafe();
    await loadMarkers();
  }

  Future<void> getUserLocationSafe() async {
    try {
      final result = await getUserLocation();
      final data = jsonDecode(result);
      final lat = data['latitude'];
      final lng = data['longitude'];

      if (lat != null && lng != null) {
        setState(() {
          _userLocation = latLng.LatLng(lat, lng);
        });
      }
    } catch (e) {
      setState(() {
        _userLocation = null;
      });
    }
  }

  Future<void> loadMarkers() async {
    try {
      final response =
          await Supabase.instance.client.from('locais_reciclagem').select();
      if (response.isEmpty) {
        setState(() => _errorMessage = 'Nenhum dado encontrado no Supabase.');
        return;
      }

      List<Marker> tempMarkers = [];

      for (var local in response) {
        final coordStr = local['Coordenadas'];
        if (coordStr == null || !coordStr.contains(',')) continue;
        final parts = coordStr.split(',');
        final lat = double.tryParse(parts[0].trim());
        final lng = double.tryParse(parts[1].trim());
        if (lat == null || lng == null) continue;

        final point = latLng.LatLng(lat, lng);

        tempMarkers.add(
          Marker(
            point: point,
            width: 120,
            height: 60,
            child: GestureDetector(
              onTap: () => _openInfo(local),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: const [
                        BoxShadow(color: Colors.black26, blurRadius: 2)
                      ],
                    ),
                    child: Text(
                      local['nome'] ?? 'Sem nome',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const Icon(Icons.location_on, color: Colors.green, size: 36),
                ],
              ),
            ),
          ),
        );
      }

      // Usuário
      if (_userLocation != null) {
        tempMarkers.add(
          Marker(
            point: _userLocation!,
            width: 100,
            height: 60,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 2)
                    ],
                  ),
                  child: const Text(
                    'Você está aqui',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(Icons.my_location, color: Colors.blue, size: 36),
              ],
            ),
          ),
        );
      }

      setState(() => _markers = tempMarkers);
    } catch (e) {
      setState(() => _errorMessage = 'Erro ao carregar dados do Supabase: $e');
    }
  }

  void _openInfo(Map<String, dynamic> local) {
    setState(() => _selectedMarker = local);
    _ctrl.forward();
  }

  void _closeInfo() {
    _ctrl.reverse().then((_) {
      setState(() => _selectedMarker = null);
    });
  }

  void _cancelRoute() {
    setState(() {
      _routePoints.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_errorMessage != null) {
      return Center(
        child: Text(
          _errorMessage!,
          style: TextStyle(color: Colors.red.shade700),
        ),
      );
    }

    return Stack(
      children: [
        FlutterMap(
          options: MapOptions(
            center: _userLocation ??
                (_markers.isNotEmpty
                    ? _markers.first.point
                    : latLng.LatLng(-21.4153661, -48.5001869)),
            zoom: 13,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
              subdomains: const ['a', 'b', 'c'],
            ),
            MarkerLayer(markers: _markers),
            PolylineLayer(
              polylines: [
                Polyline(
                  points: _routePoints,
                  strokeWidth: 4,
                  color: Colors.blue,
                ),
              ],
            ),
          ],
        ),

        // -----------------------------
        // BOTÃO CANCELAR ROTA
        // -----------------------------
        if (_routePoints.isNotEmpty)
          Positioned(
            top: 40,
            right: 20,
            child: FloatingActionButton.extended(
              onPressed: _cancelRoute,
              backgroundColor: Colors.red,
              label: const Text("Cancelar rota"),
              icon: const Icon(Icons.close),
            ),
          ),

        if (_selectedMarker != null) _buildInfoCard(),
      ],
    );
  }

  Widget _buildInfoCard() {
    final local = _selectedMarker!;
    final images =
        (local['imagens'] as List?)?.map((e) => e.toString()).toList() ?? [];

    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        final screenH = MediaQuery.of(context).size.height;
        final bottomPadding = MediaQuery.of(context).padding.bottom + 90;
        final top = screenH - bottomPadding - (420 * _anim.value);

        return Positioned(
          left: 0,
          right: 0,
          top: top,
          child: Material(
            elevation: 8,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: Container(
              height: 420,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Dados do Local",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: _closeInfo,
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    local["nome"] ?? "Sem nome",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w700),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    height: 80,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: images.map((img) {
                        return Container(
                          width: 120,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.grey.shade300,
                          ),
                          child: Image.network(
                            img,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.image_not_supported),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Text("Horário: ${local['Horario_Funcionamento'] ?? '---'}"),
                  const SizedBox(height: 8),
                  Text("Descrição: ${local['descricao'] ?? '---'}"),
                  const SizedBox(height: 8),
                  Text("Aceita: ${local['materiais_aceitos'] ?? '---'}"),

                  const SizedBox(height: 20),

                  /// 🔥 BOTÃO GERAR ROTA FECHA A ABA + MOSTRA A ROTA
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final coordStr = local['Coordenadas'];

                        if (coordStr == null || !coordStr.contains(',')) return;

                        final parts = coordStr.split(',');
                        final lat = double.tryParse(parts[0].trim());
                        final lng = double.tryParse(parts[1].trim());

                        if (lat == null || lng == null) return;

                        final coordenadas = "$lat,$lng";

                        final routePointsFF =
                            await generateRouteOSM(coordenadas);

                        final converted = routePointsFF
                            .map((p) => latLng.LatLng(p.latitude, p.longitude))
                            .toList();

                        setState(() {
                          _routePoints = converted;
                        });

                        _closeInfo(); // 🔥 FECHA A ABA
                      },
                      icon: const Icon(Icons.route),
                      label: const Text("Gerar rota"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        textStyle: const TextStyle(fontSize: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  Center(
                    child: Container(
                      width: 10,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
