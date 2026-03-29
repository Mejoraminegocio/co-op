import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'create_proyect_widget.dart' show CreateProyectWidget;
import 'package:flutter/material.dart';

class CreateProyectModel extends FlutterFlowModel<CreateProyectWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TFTituloProyecto widget.
  FocusNode? tFTituloProyectoFocusNode;
  TextEditingController? tFTituloProyectoTextController;
  String? Function(BuildContext, String?)?
      tFTituloProyectoTextControllerValidator;
  String? _tFTituloProyectoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Título del proyecto is required';
    }

    return null;
  }

  // State field(s) for TFNombreProyecto widget.
  FocusNode? tFNombreProyectoFocusNode;
  TextEditingController? tFNombreProyectoTextController;
  String? Function(BuildContext, String?)?
      tFNombreProyectoTextControllerValidator;
  String? _tFNombreProyectoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Nombre del proyecto is required';
    }

    return null;
  }

  // State field(s) for TFDescripcionProyecto widget.
  FocusNode? tFDescripcionProyectoFocusNode;
  TextEditingController? tFDescripcionProyectoTextController;
  String? Function(BuildContext, String?)?
      tFDescripcionProyectoTextControllerValidator;
  String? _tFDescripcionProyectoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Describe el proyecto y qué ofreces is required';
    }

    return null;
  }

  // State field(s) for TFQueBuscasSocios widget.
  FocusNode? tFQueBuscasSociosFocusNode;
  TextEditingController? tFQueBuscasSociosTextController;
  String? Function(BuildContext, String?)?
      tFQueBuscasSociosTextControllerValidator;
  String? _tFQueBuscasSociosTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ej: Desarrollador mobile\nDiseñador UI/UX\nSocio de negocio is required';
    }

    return null;
  }

  // State field(s) for DDtipoColab widget.
  String? dDtipoColabValue;
  FormFieldController<String>? dDtipoColabValueController;
  // State field(s) for TFFaseProyecto widget.
  FocusNode? tFFaseProyectoFocusNode;
  TextEditingController? tFFaseProyectoTextController;
  String? Function(BuildContext, String?)?
      tFFaseProyectoTextControllerValidator;
  String? _tFFaseProyectoTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Idea, MVP, en crecimiento… is required';
    }

    return null;
  }

  // State field(s) for TFPerfilSocioIdeal widget.
  FocusNode? tFPerfilSocioIdealFocusNode;
  TextEditingController? tFPerfilSocioIdealTextController;
  String? Function(BuildContext, String?)?
      tFPerfilSocioIdealTextControllerValidator;
  String? _tFPerfilSocioIdealTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Experiencia, soft skills, disponibilidad… is required';
    }

    return null;
  }

  // State field(s) for DDCategorias widget.
  List<String>? dDCategoriasValue;
  FormFieldController<List<String>>? dDCategoriasValueController;
  // State field(s) for SliderTokens widget.
  double? sliderTokensValue;

  @override
  void initState(BuildContext context) {
    tFTituloProyectoTextControllerValidator =
        _tFTituloProyectoTextControllerValidator;
    tFNombreProyectoTextControllerValidator =
        _tFNombreProyectoTextControllerValidator;
    tFDescripcionProyectoTextControllerValidator =
        _tFDescripcionProyectoTextControllerValidator;
    tFQueBuscasSociosTextControllerValidator =
        _tFQueBuscasSociosTextControllerValidator;
    tFFaseProyectoTextControllerValidator =
        _tFFaseProyectoTextControllerValidator;
    tFPerfilSocioIdealTextControllerValidator =
        _tFPerfilSocioIdealTextControllerValidator;
  }

  @override
  void dispose() {
    tFTituloProyectoFocusNode?.dispose();
    tFTituloProyectoTextController?.dispose();

    tFNombreProyectoFocusNode?.dispose();
    tFNombreProyectoTextController?.dispose();

    tFDescripcionProyectoFocusNode?.dispose();
    tFDescripcionProyectoTextController?.dispose();

    tFQueBuscasSociosFocusNode?.dispose();
    tFQueBuscasSociosTextController?.dispose();

    tFFaseProyectoFocusNode?.dispose();
    tFFaseProyectoTextController?.dispose();

    tFPerfilSocioIdealFocusNode?.dispose();
    tFPerfilSocioIdealTextController?.dispose();
  }
}
