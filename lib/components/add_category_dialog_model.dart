import '/flutter_flow/flutter_flow_util.dart';
import 'add_category_dialog_widget.dart' show AddCategoryDialogWidget;
import 'package:flutter/material.dart';

class AddCategoryDialogModel extends FlutterFlowModel<AddCategoryDialogWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for AddCategoryTextField widget.
  FocusNode? addCategoryTextFieldFocusNode;
  TextEditingController? addCategoryTextFieldTextController;
  String? Function(BuildContext, String?)?
      addCategoryTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    addCategoryTextFieldFocusNode?.dispose();
    addCategoryTextFieldTextController?.dispose();
  }
}
