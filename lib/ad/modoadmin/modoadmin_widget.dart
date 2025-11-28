import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:sticky_headers/sticky_headers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'modoadmin_model.dart';
export 'modoadmin_model.dart';

class ModoadminWidget extends StatefulWidget {
  const ModoadminWidget({super.key});

  static String routeName = 'modoadmin';
  static String routePath = '/modoadmin';

  @override
  State<ModoadminWidget> createState() => _ModoadminWidgetState();
}

class _ModoadminWidgetState extends State<ModoadminWidget>
    with TickerProviderStateMixin {
  late ModoadminModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ModoadminModel());

    animationsMap.addAll({
      'iconButtonOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    width: 393.5,
                    height: 117.7,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: CachedNetworkImageProvider(
                          'data:image/jpeg;base64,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',
                        ),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Flexible(
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                5.0, 0.0, 0.0, 0.0),
                            child: Container(
                              width: 100.0,
                              height: 100.0,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: Image.asset(
                                    'assets/images/WhatsApp_Image_2025-02-20_at_08.24.22.jpeg',
                                  ).image,
                                ),
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                80.0, 20.0, 10.0, 40.0),
                            child: Text(
                              'Modo administrador ',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w900,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 20.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w900,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Flexible(
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 1.0,
                            height: MediaQuery.sizeOf(context).height * 1.0,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF026B15), Color(0xFF3BE372)],
                                stops: [0.0, 1.0],
                                begin: AlignmentDirectional(0.0, -1.0),
                                end: AlignmentDirectional(0, 1.0),
                              ),
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  StickyHeader(
                                    overlapHeaders: false,
                                    header: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          10.0, 40.0, 10.0, 10.0),
                                      child: Container(
                                        width: double.infinity,
                                        height: 50.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(14.0),
                                        ),
                                        alignment:
                                            AlignmentDirectional(-1.0, 0.0),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional(-1.0, 0.0),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 0.0, 0.0),
                                            child: Text(
                                              'Local',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleLarge
                                                  .override(
                                                    font:
                                                        GoogleFonts.interTight(
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleLarge
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleLarge
                                                              .fontStyle,
                                                    ),
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  15.0, 0.0, 15.0, 1.0),
                                          child: InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              context.pushNamed(
                                                  AddmapWidget.routeName);
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 70.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 0.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                    offset: Offset(
                                                      0.0,
                                                      1.0,
                                                    ),
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                                shape: BoxShape.rectangle,
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                ),
                                              ),
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 12.0, 16.0, 12.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Container(
                                                        width: 50.0,
                                                        height: 50.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .success,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Icon(
                                                          Icons.add,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                          size: 24.0,
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    0.0,
                                                                    12.0,
                                                                    0.0),
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            context.pushNamed(
                                                                AddmapWidget
                                                                    .routeName);
                                                          },
                                                          child: Container(
                                                            width: 100.0,
                                                            height: 100.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          0.0),
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      0.0),
                                                              child: Text(
                                                                'Adicionar',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    FlutterFlowIconButton(
                                                      borderRadius: 8.0,
                                                      buttonSize: 48.0,
                                                      icon: Icon(
                                                        Icons
                                                            .arrow_forward_ios_sharp,
                                                        size: 18.0,
                                                      ),
                                                      onPressed: () async {
                                                        context.pushNamed(
                                                          AddmapWidget
                                                              .routeName,
                                                          extra: <String,
                                                              dynamic>{
                                                            kTransitionInfoKey:
                                                                TransitionInfo(
                                                              hasTransition:
                                                                  true,
                                                              transitionType:
                                                                  PageTransitionType
                                                                      .leftToRight,
                                                              duration: Duration(
                                                                  milliseconds:
                                                                      200),
                                                            ),
                                                          },
                                                        );
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  15.0, 4.0, 15.0, 1.0),
                                          child: InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              context.pushNamed(
                                                  SlcLocaisWidget.routeName);
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 70.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 0.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                    offset: Offset(
                                                      0.0,
                                                      1.0,
                                                    ),
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                ),
                                              ),
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 12.0, 16.0, 12.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Container(
                                                        width: 50.0,
                                                        height: 50.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .success,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Icon(
                                                          Icons.edit_square,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                          size: 24.0,
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    0.0,
                                                                    12.0,
                                                                    0.0),
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            context.pushNamed(
                                                                SlcLocaisWidget
                                                                    .routeName);
                                                          },
                                                          child: Container(
                                                            width: 100.0,
                                                            height: 100.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      0.0),
                                                              child: Text(
                                                                'Editar',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    FlutterFlowIconButton(
                                                      borderRadius: 8.0,
                                                      buttonSize: 48.0,
                                                      icon: Icon(
                                                        Icons.arrow_forward_ios,
                                                        size: 18.0,
                                                      ),
                                                      onPressed: () async {
                                                        context.pushNamed(
                                                            SlcLocaisWidget
                                                                .routeName);
                                                      },
                                                    ).animateOnPageLoad(
                                                        animationsMap[
                                                            'iconButtonOnPageLoadAnimation']!),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  StickyHeader(
                                    overlapHeaders: false,
                                    header: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          10.0, 40.0, 10.0, 10.0),
                                      child: Container(
                                        width: double.infinity,
                                        height: 50.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(14.0),
                                        ),
                                        alignment:
                                            AlignmentDirectional(-1.0, 0.0),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional(-1.0, 0.0),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    16.0, 0.0, 0.0, 0.0),
                                            child: Text(
                                              'Ongs',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleLarge
                                                  .override(
                                                    font:
                                                        GoogleFonts.interTight(
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleLarge
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleLarge
                                                              .fontStyle,
                                                    ),
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  15.0, 0.0, 15.0, 1.0),
                                          child: InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              context.pushNamed(
                                                  AddOngWidget.routeName);
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 70.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 0.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                    offset: Offset(
                                                      0.0,
                                                      1.0,
                                                    ),
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                ),
                                              ),
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 12.0, 16.0, 12.0),
                                                child: InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    context.pushNamed(
                                                        AddOngWidget.routeName);
                                                  },
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    16.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0),
                                                        child: Container(
                                                          width: 50.0,
                                                          height: 50.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .success,
                                                            shape:
                                                                BoxShape.circle,
                                                          ),
                                                          child: Icon(
                                                            Icons.add_card,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primary,
                                                            size: 24.0,
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                      12.0,
                                                                      0.0,
                                                                      12.0,
                                                                      0.0),
                                                          child: Container(
                                                            width: 100.0,
                                                            height: 100.0,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .secondaryBackground,
                                                            ),
                                                            child: Align(
                                                              alignment:
                                                                  AlignmentDirectional(
                                                                      -1.0,
                                                                      0.0),
                                                              child: Text(
                                                                'Adicionar',
                                                                style: FlutterFlowTheme.of(
                                                                        context)
                                                                    .bodyLarge
                                                                    .override(
                                                                      font: GoogleFonts
                                                                          .inter(
                                                                        fontWeight: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(context)
                                                                            .bodyLarge
                                                                            .fontStyle,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontStyle,
                                                                    ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      FlutterFlowIconButton(
                                                        borderRadius: 8.0,
                                                        buttonSize: 48.0,
                                                        icon: Icon(
                                                          Icons
                                                              .arrow_forward_ios,
                                                          size: 18.0,
                                                        ),
                                                        onPressed: () async {
                                                          context.pushNamed(
                                                              AddOngWidget
                                                                  .routeName);
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  15.0, 5.0, 15.0, 1.0),
                                          child: InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              context.pushNamed(
                                                  SlcOngWidget.routeName);
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              height: 70.0,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryBackground,
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 0.0,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryBackground,
                                                    offset: Offset(
                                                      0.0,
                                                      1.0,
                                                    ),
                                                  )
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(14.0),
                                                border: Border.all(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primaryBackground,
                                                ),
                                              ),
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        0.0, 12.0, 16.0, 12.0),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  16.0,
                                                                  0.0,
                                                                  0.0,
                                                                  0.0),
                                                      child: Container(
                                                        width: 50.0,
                                                        height: 50.0,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .success,
                                                          shape:
                                                              BoxShape.circle,
                                                        ),
                                                        child: Icon(
                                                          Icons.edit_square,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primary,
                                                          size: 24.0,
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional
                                                                .fromSTEB(
                                                                    12.0,
                                                                    0.0,
                                                                    12.0,
                                                                    0.0),
                                                        child: Container(
                                                          width: 100.0,
                                                          height: 100.0,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .secondaryBackground,
                                                          ),
                                                          child: Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                    -1.0, 0.0),
                                                            child: Text(
                                                              'Editar',
                                                              style: FlutterFlowTheme
                                                                      .of(context)
                                                                  .bodyLarge
                                                                  .override(
                                                                    font: GoogleFonts
                                                                        .inter(
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                              context)
                                                                          .bodyLarge
                                                                          .fontStyle,
                                                                    ),
                                                                    letterSpacing:
                                                                        0.0,
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional
                                                              .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  9.0,
                                                                  0.0),
                                                      child:
                                                          FlutterFlowIconButton(
                                                        borderRadius: 8.0,
                                                        buttonSize: 30.0,
                                                        icon: Icon(
                                                          Icons
                                                              .arrow_forward_ios,
                                                          size: 18.0,
                                                        ),
                                                        onPressed: () async {
                                                          context.pushNamed(
                                                            SlcOngWidget
                                                                .routeName,
                                                            extra: <String,
                                                                dynamic>{
                                                              kTransitionInfoKey:
                                                                  TransitionInfo(
                                                                hasTransition:
                                                                    true,
                                                                transitionType:
                                                                    PageTransitionType
                                                                        .leftToRight,
                                                              ),
                                                            },
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Stack(
                children: [
                  Align(
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Flexible(
                          child: Align(
                            alignment: AlignmentDirectional(1.0, 1.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 10.0, 10.0),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  context.safePop();
                                },
                                text: 'Voltar',
                                options: FFButtonOptions(
                                  height: 40.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: Color(0x004B39EF),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
