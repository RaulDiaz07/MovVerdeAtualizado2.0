import '/components/is_ong/is_ong_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'slc_ong_widget.dart' show SlcOngWidget;
import 'package:flutter/material.dart';

class SlcOngModel extends FlutterFlowModel<SlcOngWidget> {
  ///  State fields for stateful widgets in this page.

  // Models for IsOng dynamic component.
  late FlutterFlowDynamicModels<IsOngModel> isOngModels;

  @override
  void initState(BuildContext context) {
    isOngModels = FlutterFlowDynamicModels(() => IsOngModel());
  }

  @override
  void dispose() {
    isOngModels.dispose();
  }
}
