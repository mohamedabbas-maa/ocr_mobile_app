import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'result_page_widget.dart' show ResultPageWidget;
import 'package:flutter/material.dart';

class ResultPageModel extends FlutterFlowModel<ResultPageWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for ResultTextField widget.
  FocusNode? resultTextFieldFocusNode;
  TextEditingController? resultTextFieldTextController;
  String? Function(BuildContext, String?)?
      resultTextFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    resultTextFieldFocusNode?.dispose();
    resultTextFieldTextController?.dispose();
  }
}
