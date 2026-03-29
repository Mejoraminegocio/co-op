import '/flutter_flow/flutter_flow_util.dart';
import 'edit_category_dialog_widget.dart' show EditCategoryDialogWidget;
import 'package:flutter/material.dart';

class EditCategoryDialogModel
    extends FlutterFlowModel<EditCategoryDialogWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for EditCategoryTextField widget.
  FocusNode? editCategoryTextFieldFocusNode;
  TextEditingController? editCategoryTextFieldTextController;
  String? Function(BuildContext, String?)?
      editCategoryTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    editCategoryTextFieldFocusNode?.dispose();
    editCategoryTextFieldTextController?.dispose();
  }
}
