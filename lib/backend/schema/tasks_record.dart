import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TasksRecord extends FirestoreRecord {
  TasksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "taskId" field.
  String? _taskId;
  String get taskId => _taskId ?? '';
  bool hasTaskId() => _taskId != null;

  // "projectId" field.
  String? _projectId;
  String get projectId => _projectId ?? '';
  bool hasProjectId() => _projectId != null;

  // "projectTitle" field.
  String? _projectTitle;
  String get projectTitle => _projectTitle ?? '';
  bool hasProjectTitle() => _projectTitle != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "originalTokenValue" field.
  double? _originalTokenValue;
  double get originalTokenValue => _originalTokenValue ?? 0.0;
  bool hasOriginalTokenValue() => _originalTokenValue != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "validApplications" field.
  List<DocumentReference>? _validApplications;
  List<DocumentReference> get validApplications =>
      _validApplications ?? const [];
  bool hasValidApplications() => _validApplications != null;

  // "finalTokenValue" field.
  double? _finalTokenValue;
  double get finalTokenValue => _finalTokenValue ?? 0.0;
  bool hasFinalTokenValue() => _finalTokenValue != null;

  void _initializeFields() {
    _taskId = snapshotData['taskId'] as String?;
    _projectId = snapshotData['projectId'] as String?;
    _projectTitle = snapshotData['projectTitle'] as String?;
    _title = snapshotData['title'] as String?;
    _originalTokenValue =
        castToType<double>(snapshotData['originalTokenValue']);
    _description = snapshotData['description'] as String?;
    _validApplications = getDataList(snapshotData['validApplications']);
    _finalTokenValue = castToType<double>(snapshotData['finalTokenValue']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('tasks');

  static Stream<TasksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TasksRecord.fromSnapshot(s));

  static Future<TasksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TasksRecord.fromSnapshot(s));

  static TasksRecord fromSnapshot(DocumentSnapshot snapshot) => TasksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TasksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TasksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TasksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TasksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTasksRecordData({
  String? taskId,
  String? projectId,
  String? projectTitle,
  String? title,
  double? originalTokenValue,
  String? description,
  double? finalTokenValue,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'taskId': taskId,
      'projectId': projectId,
      'projectTitle': projectTitle,
      'title': title,
      'originalTokenValue': originalTokenValue,
      'description': description,
      'finalTokenValue': finalTokenValue,
    }.withoutNulls,
  );

  return firestoreData;
}

class TasksRecordDocumentEquality implements Equality<TasksRecord> {
  const TasksRecordDocumentEquality();

  @override
  bool equals(TasksRecord? e1, TasksRecord? e2) {
    const listEquality = ListEquality();
    return e1?.taskId == e2?.taskId &&
        e1?.projectId == e2?.projectId &&
        e1?.projectTitle == e2?.projectTitle &&
        e1?.title == e2?.title &&
        e1?.originalTokenValue == e2?.originalTokenValue &&
        e1?.description == e2?.description &&
        listEquality.equals(e1?.validApplications, e2?.validApplications) &&
        e1?.finalTokenValue == e2?.finalTokenValue;
  }

  @override
  int hash(TasksRecord? e) => const ListEquality().hash([
        e?.taskId,
        e?.projectId,
        e?.projectTitle,
        e?.title,
        e?.originalTokenValue,
        e?.description,
        e?.validApplications,
        e?.finalTokenValue
      ]);

  @override
  bool isValidKey(Object? o) => o is TasksRecord;
}
