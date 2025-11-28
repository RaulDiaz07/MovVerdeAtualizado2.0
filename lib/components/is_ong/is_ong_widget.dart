import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'is_ong_model.dart';
export 'is_ong_model.dart';

class IsOngWidget extends StatefulWidget {
  const IsOngWidget({
    super.key,
    this.isActivate,
    this.idOng,
  });

  final bool? isActivate;
  final int? idOng;

  @override
  State<IsOngWidget> createState() => _IsOngWidgetState();
}

class _IsOngWidgetState extends State<IsOngWidget> {
  late IsOngModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IsOngModel());

    _model.isOngValue = widget.isActivate!;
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
      alignment: AlignmentDirectional(0.91, 0.01),
      child: Switch.adaptive(
        value: _model.isOngValue!,
        onChanged: (newValue) async {
          safeSetState(() => _model.isOngValue = newValue);
          if (newValue) {
            await OngsTable().update(
              data: {
                'IsActive': true,
              },
              matchingRows: (rows) => rows.eqOrNull(
                'id',
                widget.idOng,
              ),
            );
            await showDialog(
              context: context,
              builder: (alertDialogContext) {
                return AlertDialog(
                  title: Text('A ONG foi ativada!'),
                  content: Text('Agora a ong será  exibida na tela principal'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext),
                      child: Text('Ok'),
                    ),
                  ],
                );
              },
            );

            FFAppState().update(() {});

            safeSetState(() {});
          } else {
            await OngsTable().update(
              data: {
                'IsActive': false,
              },
              matchingRows: (rows) => rows.eqOrNull(
                'id',
                widget.idOng,
              ),
            );
            await showDialog(
              context: context,
              builder: (alertDialogContext) {
                return AlertDialog(
                  title: Text('A ONG foi Desativada'),
                  content: Text(
                      'Agora a ong não será mais exibida na tela principal'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(alertDialogContext),
                      child: Text('Ok'),
                    ),
                  ],
                );
              },
            );

            FFAppState().update(() {});

            safeSetState(() {});
          }
        },
        activeColor: FlutterFlowTheme.of(context).primary,
        activeTrackColor: FlutterFlowTheme.of(context).secondary,
        inactiveTrackColor: FlutterFlowTheme.of(context).alternate,
        inactiveThumbColor: FlutterFlowTheme.of(context).secondaryBackground,
      ),
    );
  }
}
