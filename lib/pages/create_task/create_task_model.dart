import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'create_task_widget.dart' show CreateTaskWidget;
import 'package:flutter/material.dart';

class CreateTaskModel extends FlutterFlowModel<CreateTaskWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TFTituloProyecto widget.
  FocusNode? tFTituloProyectoFocusNode;
  TextEditingController? tFTituloProyectoTextController;
  String? Function(BuildContext, String?)?
      tFTituloProyectoTextControllerValidator;
  // State field(s) for TFDescripcionProyecto widget.
  FocusNode? tFDescripcionProyectoFocusNode;
  TextEditingController? tFDescripcionProyectoTextController;
  String? Function(BuildContext, String?)?
      tFDescripcionProyectoTextControllerValidator;
  // State field(s) for TFQueBuscasSocios widget.
  FocusNode? tFQueBuscasSociosFocusNode;
  TextEditingController? tFQueBuscasSociosTextController;
  String? Function(BuildContext, String?)?
      tFQueBuscasSociosTextControllerValidator;
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for EquitySlider widget.
  double? equitySliderValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tFTituloProyectoFocusNode?.dispose();
    tFTituloProyectoTextController?.dispose();

    tFDescripcionProyectoFocusNode?.dispose();
    tFDescripcionProyectoTextController?.dispose();

    tFQueBuscasSociosFocusNode?.dispose();
    tFQueBuscasSociosTextController?.dispose();
  }
}
