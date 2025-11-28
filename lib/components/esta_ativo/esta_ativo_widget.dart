import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'esta_ativo_model.dart';
export 'esta_ativo_model.dart';

class EstaAtivoWidget extends StatefulWidget {
  const EstaAtivoWidget({
    super.key,
    this.parameter1,
    this.parameter2,
    this.parameter3,
  });

  final String? parameter1;
  final bool? parameter2;
  final bool? parameter3;

  @override
  State<EstaAtivoWidget> createState() => _EstaAtivoWidgetState();
}

class _EstaAtivoWidgetState extends State<EstaAtivoWidget> {
  late EstaAtivoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EstaAtivoModel());

    _model.switchValue = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.87, -0.11),
      child: Switch.adaptive(
        value: _model.switchValue!,
        onChanged: (newValue) async {
          safeSetState(() => _model.switchValue = newValue);
          if (newValue) {
            await OngsTable().update(
              data: {
                'IsActive': false,
              },
              matchingRows: (rows) => rows,
            );
          }
        },
        activeColor: Color(0xFFA39E9E),
        activeTrackColor: FlutterFlowTheme.of(context).secondary,
        inactiveTrackColor: FlutterFlowTheme.of(context).alternate,
        inactiveThumbColor: FlutterFlowTheme.of(context).secondaryBackground,
      ),
    );
  }
}
