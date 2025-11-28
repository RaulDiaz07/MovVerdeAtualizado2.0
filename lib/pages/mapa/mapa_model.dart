import '/components/nav_bar/nav_bar_widget.dart';
import '/components/pesquisa/pesquisa_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'mapa_widget.dart' show MapaWidget;
import 'package:flutter/material.dart';

class MapaModel extends FlutterFlowModel<MapaWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for NavBar component.
  late NavBarModel navBarModel;
  // Model for pesquisa component.
  late PesquisaModel pesquisaModel;

  @override
  void initState(BuildContext context) {
    navBarModel = createModel(context, () => NavBarModel());
    pesquisaModel = createModel(context, () => PesquisaModel());
  }

  @override
  void dispose() {
    navBarModel.dispose();
    pesquisaModel.dispose();
  }
}
