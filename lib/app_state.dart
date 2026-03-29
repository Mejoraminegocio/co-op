import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  List<DocumentReference> _habilidades = [];
  List<DocumentReference> get habilidades => _habilidades;
  set habilidades(List<DocumentReference> value) {
    _habilidades = value;
  }

  void addToHabilidades(DocumentReference value) {
    habilidades.add(value);
  }

  void removeFromHabilidades(DocumentReference value) {
    habilidades.remove(value);
  }

  void removeAtIndexFromHabilidades(int index) {
    habilidades.removeAt(index);
  }

  void updateHabilidadesAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    habilidades[index] = updateFn(_habilidades[index]);
  }

  void insertAtIndexInHabilidades(int index, DocumentReference value) {
    habilidades.insert(index, value);
  }

  List<DocumentReference> _intereses = [];
  List<DocumentReference> get intereses => _intereses;
  set intereses(List<DocumentReference> value) {
    _intereses = value;
  }

  void addToIntereses(DocumentReference value) {
    intereses.add(value);
  }

  void removeFromIntereses(DocumentReference value) {
    intereses.remove(value);
  }

  void removeAtIndexFromIntereses(int index) {
    intereses.removeAt(index);
  }

  void updateInteresesAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    intereses[index] = updateFn(_intereses[index]);
  }

  void insertAtIndexInIntereses(int index, DocumentReference value) {
    intereses.insert(index, value);
  }
}
