import '/flutter_flow/flutter_flow_util.dart';
import 'dialog_reset_passwd_widget.dart' show DialogResetPasswdWidget;
import 'package:flutter/material.dart';

class DialogResetPasswdModel extends FlutterFlowModel<DialogResetPasswdWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for TFresetPasswd widget.
  FocusNode? tFresetPasswdFocusNode;
  TextEditingController? tFresetPasswdTextController;
  String? Function(BuildContext, String?)? tFresetPasswdTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tFresetPasswdFocusNode?.dispose();
    tFresetPasswdTextController?.dispose();
  }
}
