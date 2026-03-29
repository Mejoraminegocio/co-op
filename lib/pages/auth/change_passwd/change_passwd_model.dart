import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'change_passwd_widget.dart' show ChangePasswdWidget;
import 'package:flutter/material.dart';

class ChangePasswdModel extends FlutterFlowModel<ChangePasswdWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TFpasnueva widget.
  FocusNode? tFpasnuevaFocusNode;
  TextEditingController? tFpasnuevaTextController;
  late bool tFpasnuevaVisibility;
  String? Function(BuildContext, String?)? tFpasnuevaTextControllerValidator;
  // State field(s) for TFpasnuevaconf widget.
  FocusNode? tFpasnuevaconfFocusNode;
  TextEditingController? tFpasnuevaconfTextController;
  late bool tFpasnuevaconfVisibility;
  String? Function(BuildContext, String?)?
      tFpasnuevaconfTextControllerValidator;

  @override
  void initState(BuildContext context) {
    tFpasnuevaVisibility = false;
    tFpasnuevaconfVisibility = false;
  }

  @override
  void dispose() {
    tFpasnuevaFocusNode?.dispose();
    tFpasnuevaTextController?.dispose();

    tFpasnuevaconfFocusNode?.dispose();
    tFpasnuevaconfTextController?.dispose();
  }
}
