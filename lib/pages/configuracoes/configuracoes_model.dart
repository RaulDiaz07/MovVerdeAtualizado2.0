import '/components/darkmode/darkmode_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'configuracoes_widget.dart' show ConfiguracoesWidget;
import 'package:flutter/material.dart';

class ConfiguracoesModel extends FlutterFlowModel<ConfiguracoesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for darkmode component.
  late DarkmodeModel darkmodeModel;

  @override
  void initState(BuildContext context) {
    darkmodeModel = createModel(context, () => DarkmodeModel());
  }

  @override
  void dispose() {
    darkmodeModel.dispose();
  }
}
