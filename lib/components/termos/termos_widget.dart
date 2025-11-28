import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'termos_model.dart';
export 'termos_model.dart';

class TermosWidget extends StatefulWidget {
  const TermosWidget({super.key});

  @override
  State<TermosWidget> createState() => _TermosWidgetState();
}

class _TermosWidgetState extends State<TermosWidget> {
  late TermosModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermosModel());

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
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 0.0),
        child: Container(
          width: double.infinity,
          height: 609.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(8.0),
            shape: BoxShape.rectangle,
          ),
          alignment: AlignmentDirectional(0.0, 0.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Flexible(
                      child: Align(
                        alignment: AlignmentDirectional(-1.0, -1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              11.0, 12.0, 0.0, 0.0),
                          child: Text(
                            'Termos de Segurança',
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 9.0),
                  child: Text(
                    '1. Introdução\n\nO Aplicativo Movimento Verde fornece informações e recursos relacionados à reciclagem e pontos de coleta. Ao utilizá-lo, você concorda integralmente com estes Termos de Serviço. Caso não concorde, recomenda-se interromper o uso.\n\n2. Objetivo do Serviço\n\nO Aplicativo disponibiliza conteúdos educativos sobre reciclagem e informações sobre locais de descarte de resíduos, com finalidade informativa e de conscientização ambiental. O serviço não substitui orientações oficiais de órgãos públicos ou privados.\n\n3. Uso Permitido\n\nO usuário compromete-se a utilizar o Aplicativo de maneira ética e legal. É proibido:\n\nUtilizar o serviço para fins ilícitos.\n\nRealizar ações que afetem o funcionamento, segurança ou integridade do aplicativo.\n\nUsar o conteúdo para fins comerciais sem autorização formal.\n\nTentar acessar dados, servidores ou funcionalidades não disponibilizadas ao público.\n\n4. Acesso à Localização\n\nAlgumas funcionalidades dependem da coleta da localização aproximada do dispositivo, com autorização do usuário. A recusa pode limitar recursos como exibição de pontos de coleta próximos.\nA localização é utilizada exclusivamente para fins funcionais do próprio Aplicativo.\n\n5. Precisão das Informações\n\nOs pontos de coleta exibidos podem conter informações provenientes de parceiros, bancos de dados externos e equipes administrativas. Apesar do esforço para manter dados atuais, não garantimos:\n\ndisponibilidade real dos locais;\n\nhorários de funcionamento;\n\nrotas precisas;\n\natualização imediata de mudanças.\n\nO usuário reconhece que utiliza tais informações por sua conta e risco.\n\n6. Conteúdos e Interações dos Usuários\n\nO Aplicativo não permite que usuários enviem conteúdo, fotos, sugestões, denúncias ou cadastrem pontos de coleta diretamente.\nTodas as informações internas do app são inseridas e administradas exclusivamente pela equipe responsável.\n\nA aba “Comunidade” pode direcionar para plataformas externas (ex.: grupos de WhatsApp) para fins de interação e educação ambiental. Esses canais:\n\nnão são moderados pelo Aplicativo;\n\nnão têm seus conteúdos armazenados pelo sistema;\n\nseguem regras e políticas próprias das plataformas externas.\n\nO usuário é responsável pelo que compartilha fora do Aplicativo.\n\n7. Coleta e Uso de Dados\n\nO Aplicativo pode coletar automaticamente:\n\nlocalização aproximada (mediante permissão);\n\ndados de navegação;\n\nmétricas de uso e preferências operacionais.\n\nEsses dados são utilizados para:\n\naprimorar funcionalidades;\n\npersonalizar conteúdos educativos;\n\ngerar estatísticas agregadas sobre uso e reciclagem.\n\nNenhum dado pessoal é vendido ou compartilhado com terceiros sem consentimento, exceto quando houver obrigação legal.\n\nO usuário pode solicitar a exclusão de seus dados por meio dos canais de suporte.\n\n8. Propriedade Intelectual\n\nTodo conteúdo do Aplicativo — textos, imagens, interface, logotipos, códigos e materiais educativos — é protegido por direitos autorais e pertence aos seus respectivos proprietários.\nÉ proibida a reprodução, distribuição, engenharia reversa ou qualquer modificação não autorizada.\n\nUso permitido:\n\ncompartilhamento de conteúdos educativos desde que sem fins comerciais e citando a fonte.\n\n9. Atualizações do Serviço\n\nO Aplicativo pode ser atualizado regularmente. Funcionalidades poderão ser acrescentadas, modificadas ou removidas sem aviso prévio. O uso contínuo implica aceitação dessas atualizações.\n\n10. Limitação de Responsabilidade\n\nO Aplicativo é fornecido “no estado em que se encontra”, sem garantias de disponibilidade contínua ou ausência de falhas.\nNão nos responsabilizamos por:\n\nimprecisões nos pontos de coleta;\n\nfalhas de conexão ou acesso;\n\ndecisões tomadas pelo usuário com base nas informações exibidas;\n\ndanos indiretos decorrentes do uso do serviço.\n\nNada nestes Termos exclui responsabilidades que não possam ser legalmente limitadas.\n\n11. Suspensão e Encerramento\n\nO acesso ao Aplicativo pode ser suspenso ou encerrado caso o usuário descumpra estes Termos ou pratique ações que afetem o serviço.\nO usuário pode solicitar a exclusão dos seus dados e interromper o uso a qualquer momento.\n\n12. Alterações dos Termos\n\nEstes Termos podem ser atualizados periodicamente. Avisos podem ser exibidos no próprio Aplicativo, e o uso contínuo após mudanças constitui aceitação das novas condições.\n\n13. Contato\n\nPara suporte, dúvidas ou solicitações, utilize o canal oficial disponível dentro do próprio Aplicativo.',
                    textAlign: TextAlign.justify,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Flexible(
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 10.0),
                          child: FFButtonWidget(
                            onPressed: () async {
                              Navigator.pop(context);

                              context.pushNamed(MovverdeWidget.routeName);
                            },
                            text: 'Concordar',
                            options: FFButtonOptions(
                              height: 40.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 17.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FlutterFlowTheme.of(context).secondary,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Colors.white,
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
                    Flexible(
                      child: Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 10.0),
                          child: FFButtonWidget(
                            onPressed: () async {
                              Navigator.pop(context);
                            },
                            text: 'Fechar',
                            options: FFButtonOptions(
                              height: 40.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: Color(0x0039D2C0),
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: Colors.black,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
