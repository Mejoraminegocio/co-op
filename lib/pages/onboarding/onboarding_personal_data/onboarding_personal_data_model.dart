import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'onboarding_personal_data_widget.dart' show OnboardingPersonalDataWidget;
import 'package:flutter/material.dart';

class OnboardingPersonalDataModel
    extends FlutterFlowModel<OnboardingPersonalDataWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for TFfullName widget.
  FocusNode? tFfullNameFocusNode;
  TextEditingController? tFfullNameTextController;
  String? Function(BuildContext, String?)? tFfullNameTextControllerValidator;
  // State field(s) for TFphoneNumber widget.
  FocusNode? tFphoneNumberFocusNode;
  TextEditingController? tFphoneNumberTextController;
  String? Function(BuildContext, String?)? tFphoneNumberTextControllerValidator;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  List<String>? get choiceChipsValues => choiceChipsValueController?.value;
  set choiceChipsValues(List<String>? val) =>
      choiceChipsValueController?.value = val;
  // State field(s) for TFbio widget.
  FocusNode? tFbioFocusNode;
  TextEditingController? tFbioTextController;
  String? Function(BuildContext, String?)? tFbioTextControllerValidator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController5;
  String? Function(BuildContext, String?)? textController5Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    tFfullNameFocusNode?.dispose();
    tFfullNameTextController?.dispose();

    tFphoneNumberFocusNode?.dispose();
    tFphoneNumberTextController?.dispose();

    tFbioFocusNode?.dispose();
    tFbioTextController?.dispose();

    textFieldFocusNode1?.dispose();
    textController4?.dispose();

    textFieldFocusNode2?.dispose();
    textController5?.dispose();
  }
}
