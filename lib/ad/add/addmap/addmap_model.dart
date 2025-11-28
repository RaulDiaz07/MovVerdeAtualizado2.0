import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'addmap_widget.dart' show AddmapWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class AddmapModel extends FlutterFlowModel<AddmapWidget> {
  ///  Local state fields for this page.

  List<FFUploadedFile> imagensLocal = [];
  void addToImagensLocal(FFUploadedFile item) => imagensLocal.add(item);
  void removeFromImagensLocal(FFUploadedFile item) => imagensLocal.remove(item);
  void removeAtIndexFromImagensLocal(int index) => imagensLocal.removeAt(index);
  void insertAtIndexInImagensLocal(int index, FFUploadedFile item) =>
      imagensLocal.insert(index, item);
  void updateImagensLocalAtIndex(
          int index, Function(FFUploadedFile) updateFn) =>
      imagensLocal[index] = updateFn(imagensLocal[index]);

  ///  State fields for stateful widgets in this page.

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
      return 'Preencha os dados ';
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
  late MaskTextInputFormatter txtCEPMask;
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

  // Stores action output result for [Backend Call - API (BuscarCep)] action in TxtCEP widget.
  ApiCallResponse? apiResultadoCep;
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

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController9;
  late MaskTextInputFormatter textFieldMask;
  String? Function(BuildContext, String?)? textController9Validator;
  bool isDataUploading_uploadData01 = false;
  FFUploadedFile uploadedLocalFile_uploadData01 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadData02 = false;
  FFUploadedFile uploadedLocalFile_uploadData02 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadData03 = false;
  FFUploadedFile uploadedLocalFile_uploadData03 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  bool isDataUploading_uploadData04 = false;
  FFUploadedFile uploadedLocalFile_uploadData04 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for CheckboxGroup widget.
  FormFieldController<List<String>>? checkboxGroupValueController;
  List<String>? get checkboxGroupValues => checkboxGroupValueController?.value;
  set checkboxGroupValues(List<String>? v) =>
      checkboxGroupValueController?.value = v;

  bool isDataUploading_uploadData8jo = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadData8jo = [];
  List<String> uploadedFileUrls_uploadData8jo = [];

  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  LocaisReciclagemRow? salvar;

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

    txtCoordenadasFocusNode?.dispose();
    txtCoordenadasTextController?.dispose();

    textFieldFocusNode?.dispose();
    textController9?.dispose();
  }
}
