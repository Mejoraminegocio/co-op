import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_page_widget.dart' show LoginPageWidget;
import 'package:flutter/material.dart';

class LoginPageModel extends FlutterFlowModel<LoginPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for TFemail widget.
  FocusNode? tFemailFocusNode;
  TextEditingController? tFemailTextController;
  String? Function(BuildContext, String?)? tFemailTextControllerValidator;
  // State field(s) for TFpasswd widget.
  FocusNode? tFpasswdFocusNode;
  TextEditingController? tFpasswdTextController;
  late bool tFpasswdVisibility;
  String? Function(BuildContext, String?)? tFpasswdTextControllerValidator;
  // State field(s) for TFemailreg widget.
  FocusNode? tFemailregFocusNode;
  TextEditingController? tFemailregTextController;
  String? Function(BuildContext, String?)? tFemailregTextControllerValidator;
  // State field(s) for TFpasswdreg widget.
  FocusNode? tFpasswdregFocusNode;
  TextEditingController? tFpasswdregTextController;
  late bool tFpasswdregVisibility;
  String? Function(BuildContext, String?)? tFpasswdregTextControllerValidator;
  // State field(s) for TFconfirmpasswdreg widget.
  FocusNode? tFconfirmpasswdregFocusNode;
  TextEditingController? tFconfirmpasswdregTextController;
  late bool tFconfirmpasswdregVisibility;
  String? Function(BuildContext, String?)?
      tFconfirmpasswdregTextControllerValidator;

  @override
  void initState(BuildContext context) {
    tFpasswdVisibility = false;
    tFpasswdregVisibility = false;
    tFconfirmpasswdregVisibility = false;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    tFemailFocusNode?.dispose();
    tFemailTextController?.dispose();

    tFpasswdFocusNode?.dispose();
    tFpasswdTextController?.dispose();

    tFemailregFocusNode?.dispose();
    tFemailregTextController?.dispose();

    tFpasswdregFocusNode?.dispose();
    tFpasswdregTextController?.dispose();

    tFconfirmpasswdregFocusNode?.dispose();
    tFconfirmpasswdregTextController?.dispose();
  }
}
