import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'edt_local_widget.dart' show EdtLocalWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class EdtLocalModel extends FlutterFlowModel<EdtLocalWidget> {
  ///  Local state fields for this component.

  List<FFUploadedFile> locaisEdit = [];
  void addToLocaisEdit(FFUploadedFile item) => locaisEdit.add(item);
  void removeFromLocaisEdit(FFUploadedFile item) => locaisEdit.remove(item);
  void removeAtIndexFromLocaisEdit(int index) => locaisEdit.removeAt(index);
  void insertAtIndexInLocaisEdit(int index, FFUploadedFile item) =>
      locaisEdit.insert(index, item);
  void updateLocaisEditAtIndex(int index, Function(FFUploadedFile) updateFn) =>
      locaisEdit[index] = updateFn(locaisEdit[index]);

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TxtNome widget.
  FocusNode? txtNomeFocusNode;
  TextEditingController? txtNomeTextController;
  String? Function(BuildContext, String?)? txtNomeTextControllerValidator;
  String? _txtNomeTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nome is required';
    }

    if (val.length < 1) {
      return 'Preencha os dados';
    }

    return null;
  }

  // State field(s) for TxtDescricao widget.
  FocusNode? txtDescricaoFocusNode;
  TextEditingController? txtDescricaoTextController;
  String? Function(BuildContext, String?)? txtDescricaoTextControllerValidator;
  String? _txtDescricaoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Descricao is required';
    }

    if (val.length < 1) {
      return 'Preencha os dados';
    }

    return null;
  }

  // State field(s) for TxtCidade widget.
  FocusNode? txtCidadeFocusNode;
  TextEditingController? txtCidadeTextController;
  String? Function(BuildContext, String?)? txtCidadeTextControllerValidator;
  String? _txtCidadeTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Cidade is required';
    }

    if (val.length < 1) {
      return 'Preencha os dados';
    }

    return null;
  }

  // State field(s) for TxtBairro widget.
  FocusNode? txtBairroFocusNode;
  TextEditingController? txtBairroTextController;
  String? Function(BuildContext, String?)? txtBairroTextControllerValidator;
  String? _txtBairroTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Bairro is required';
    }

    if (val.length < 1) {
      return 'Preencha os dados';
    }

    return null;
  }

  // State field(s) for TxtRua widget.
  FocusNode? txtRuaFocusNode;
  TextEditingController? txtRuaTextController;
  String? Function(BuildContext, String?)? txtRuaTextControllerValidator;
  String? _txtRuaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Rua is required';
    }

    if (val.length < 1) {
      return 'Preencha os dados';
    }

    return null;
  }

  // State field(s) for TxtCEP widget.
  FocusNode? txtCEPFocusNode;
  TextEditingController? txtCEPTextController;
  String? Function(BuildContext, String?)? txtCEPTextControllerValidator;
  String? _txtCEPTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'CEP is required';
    }

    if (val.length < 1) {
      return 'Preencha os dados';
    }

    return null;
  }

  // State field(s) for TxtEstado widget.
  FocusNode? txtEstadoFocusNode;
  TextEditingController? txtEstadoTextController;
  String? Function(BuildContext, String?)? txtEstadoTextControllerValidator;
  String? _txtEstadoTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Estado is required';
    }

    if (val.length < 1) {
      return 'Preencha os dados';
    }

    return null;
  }

  // State field(s) for TxtHorario widget.
  FocusNode? txtHorarioFocusNode;
  TextEditingController? txtHorarioTextController;
  late MaskTextInputFormatter txtHorarioMask;
  String? Function(BuildContext, String?)? txtHorarioTextControllerValidator;
  // State field(s) for TxtCoordenadas widget.
  FocusNode? txtCoordenadasFocusNode;
  TextEditingController? txtCoordenadasTextController;
  String? Function(BuildContext, String?)?
      txtCoordenadasTextControllerValidator;
  String? _txtCoordenadasTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Coordenadas is required';
    }

    if (val.length < 1) {
      return 'Preencha os dados';
    }

    return null;
  }

  bool isDataUploading_uploadData11 = false;
  FFUploadedFile uploadedLocalFile_uploadData11 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadData12 = false;
  FFUploadedFile uploadedLocalFile_uploadData12 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadData13 = false;
  FFUploadedFile uploadedLocalFile_uploadData13 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadData14 = false;
  FFUploadedFile uploadedLocalFile_uploadData14 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for CheckboxGroup widget.
  FormFieldController<List<String>>? checkboxGroupValueController;
  List<String>? get checkboxGroupValues => checkboxGroupValueController?.value;
  set checkboxGroupValues(List<String>? v) =>
      checkboxGroupValueController?.value = v;

  bool isDataUploading_uploadDataPss = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataPss = [];
  List<String> uploadedFileUrls_uploadDataPss = [];

  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<LocaisReciclagemRow>? salvarinfo;

  @override
  void initState(BuildContext context) {
    txtNomeTextControllerValidator = _txtNomeTextControllerValidator;
    txtDescricaoTextControllerValidator = _txtDescricaoTextControllerValidator;
    txtCidadeTextControllerValidator = _txtCidadeTextControllerValidator;
    txtBairroTextControllerValidator = _txtBairroTextControllerValidator;
    txtRuaTextControllerValidator = _txtRuaTextControllerValidator;
    txtCEPTextControllerValidator = _txtCEPTextControllerValidator;
    txtEstadoTextControllerValidator = _txtEstadoTextControllerValidator;
    txtCoordenadasTextControllerValidator =
        _txtCoordenadasTextControllerValidator;
  }

  @override
  void dispose() {
    txtNomeFocusNode?.dispose();
    txtNomeTextController?.dispose();

    txtDescricaoFocusNode?.dispose();
    txtDescricaoTextController?.dispose();

    txtCidadeFocusNode?.dispose();
    txtCidadeTextController?.dispose();

    txtBairroFocusNode?.dispose();
    txtBairroTextController?.dispose();

    txtRuaFocusNode?.dispose();
    txtRuaTextController?.dispose();

    txtCEPFocusNode?.dispose();
    txtCEPTextController?.dispose();

    txtEstadoFocusNode?.dispose();
    txtEstadoTextController?.dispose();

    txtHorarioFocusNode?.dispose();
    txtHorarioTextController?.dispose();

    txtCoordenadasFocusNode?.dispose();
    txtCoordenadasTextController?.dispose();
  }
}
