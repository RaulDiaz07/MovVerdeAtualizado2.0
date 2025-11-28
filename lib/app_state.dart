import 'package:flutter/material.dart';
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _ImagemUrl = prefs.getString('ff_ImagemUrl') ?? _ImagemUrl;
    });
    _safeInit(() {
      _MostrarViravel = prefs.getBool('ff_MostrarViravel') ?? _MostrarViravel;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _MostrarMapa = false;
  bool get MostrarMapa => _MostrarMapa;
  set MostrarMapa(bool value) {
    _MostrarMapa = value;
  }

  bool _PesquisaActive = false;
  bool get PesquisaActive => _PesquisaActive;
  set PesquisaActive(bool value) {
    _PesquisaActive = value;
  }

  String _ImagemUrl = '';
  String get ImagemUrl => _ImagemUrl;
  set ImagemUrl(String value) {
    _ImagemUrl = value;
    prefs.setString('ff_ImagemUrl', value);
  }

  bool _MostrarViravel = false;
  bool get MostrarViravel => _MostrarViravel;
  set MostrarViravel(bool value) {
    _MostrarViravel = value;
    prefs.setBool('ff_MostrarViravel', value);
  }

  bool _IsOngs = false;
  bool get IsOngs => _IsOngs;
  set IsOngs(bool value) {
    _IsOngs = value;
  }

  List<LatLng> _rotaAtual = [];
  List<LatLng> get rotaAtual => _rotaAtual;
  set rotaAtual(List<LatLng> value) {
    _rotaAtual = value;
  }

  void addToRotaAtual(LatLng value) {
    rotaAtual.add(value);
  }

  void removeFromRotaAtual(LatLng value) {
    rotaAtual.remove(value);
  }

  void removeAtIndexFromRotaAtual(int index) {
    rotaAtual.removeAt(index);
  }

  void updateRotaAtualAtIndex(
    int index,
    LatLng Function(LatLng) updateFn,
  ) {
    rotaAtual[index] = updateFn(_rotaAtual[index]);
  }

  void insertAtIndexInRotaAtual(int index, LatLng value) {
    rotaAtual.insert(index, value);
  }

  List<String> _imagelocais = [];
  List<String> get imagelocais => _imagelocais;
  set imagelocais(List<String> value) {
    _imagelocais = value;
  }

  void addToImagelocais(String value) {
    imagelocais.add(value);
  }

  void removeFromImagelocais(String value) {
    imagelocais.remove(value);
  }

  void removeAtIndexFromImagelocais(int index) {
    imagelocais.removeAt(index);
  }

  void updateImagelocaisAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    imagelocais[index] = updateFn(_imagelocais[index]);
  }

  void insertAtIndexInImagelocais(int index, String value) {
    imagelocais.insert(index, value);
  }

  LatLng? _osmCenter;
  LatLng? get osmCenter => _osmCenter;
  set osmCenter(LatLng? value) {
    _osmCenter = value;
  }

  double _osmZoom = 14.0;
  double get osmZoom => _osmZoom;
  set osmZoom(double value) {
    _osmZoom = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
