import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'editar_perfil_widget.dart' show EditarPerfilWidget;
import 'package:flutter/material.dart';

class EditarPerfilModel extends FlutterFlowModel<EditarPerfilWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TFnombreCompleto widget.
  FocusNode? tFnombreCompletoFocusNode1;
  TextEditingController? tFnombreCompletoTextController1;
  String? Function(BuildContext, String?)?
      tFnombreCompletoTextController1Validator;
  // State field(s) for TFnombreCompleto widget.
  FocusNode? tFnombreCompletoFocusNode2;
  TextEditingController? tFnombreCompletoTextController2;
  String? Function(BuildContext, String?)?
      tFnombreCompletoTextController2Validator;
  // State field(s) for TFphoneNumber widget.
  FocusNode? tFphoneNumberFocusNode;
  TextEditingController? tFphoneNumberTextController;
  String? Function(BuildContext, String?)? tFphoneNumberTextControllerValidator;
  // State field(s) for TFTwitter widget.
  FocusNode? tFTwitterFocusNode;
  TextEditingController? tFTwitterTextController;
  String? Function(BuildContext, String?)? tFTwitterTextControllerValidator;
  // State field(s) for TFGithub widget.
  FocusNode? tFGithubFocusNode;
  TextEditingController? tFGithubTextController;
  String? Function(BuildContext, String?)? tFGithubTextControllerValidator;
  // State field(s) for DDinteres widget.
  List<String>? dDinteresValue;
  FormFieldController<List<String>>? dDinteresValueController;
  // State field(s) for DDhabilidades widget.
  List<String>? dDhabilidadesValue;
  FormFieldController<List<String>>? dDhabilidadesValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tFnombreCompletoFocusNode1?.dispose();
    tFnombreCompletoTextController1?.dispose();

    tFnombreCompletoFocusNode2?.dispose();
    tFnombreCompletoTextController2?.dispose();

    tFphoneNumberFocusNode?.dispose();
    tFphoneNumberTextController?.dispose();

    tFTwitterFocusNode?.dispose();
    tFTwitterTextController?.dispose();

    tFGithubFocusNode?.dispose();
    tFGithubTextController?.dispose();
  }
}
