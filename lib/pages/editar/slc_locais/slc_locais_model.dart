import '/components/esta_ativo/esta_ativo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'slc_locais_widget.dart' show SlcLocaisWidget;
import 'package:flutter/material.dart';

class SlcLocaisModel extends FlutterFlowModel<SlcLocaisWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for estaAtivo dynamic component.
  late FlutterFlowDynamicModels<EstaAtivoModel> estaAtivoModels;

  @override
  void initState(BuildContext context) {
    estaAtivoModels = FlutterFlowDynamicModels(() => EstaAtivoModel());
  }

  @override
  void dispose() {
    estaAtivoModels.dispose();
  }
}
