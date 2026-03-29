import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TaskApplicationsRecord extends FirestoreRecord {
  TaskApplicationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "applicationId" field.
  String? _applicationId;
  String get applicationId => _applicationId ?? '';
  bool hasApplicationId() => _applicationId != null;

  // "taskId" field.
  String? _taskId;
  String get taskId => _taskId ?? '';
  bool hasTaskId() => _taskId != null;

  // "offeredTokens" field.
  double? _offeredTokens;
  double get offeredTokens => _offeredTokens ?? 0.0;
  bool hasOfferedTokens() => _offeredTokens != null;

  // "applicant" field.
  DocumentReference? _applicant;
  DocumentReference? get applicant => _applicant;
  bool hasApplicant() => _applicant != null;

  void _initializeFields() {
    _applicationId = snapshotData['applicationId'] as String?;
    _taskId = snapshotData['taskId'] as String?;
    _offeredTokens = castToType<double>(snapshotData['offeredTokens']);
    _applicant = snapshotData['applicant'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('task_applications');

  static Stream<TaskApplicationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TaskApplicationsRecord.fromSnapshot(s));

  static Future<TaskApplicationsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => TaskApplicationsRecord.fromSnapshot(s));

  static TaskApplicationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TaskApplicationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TaskApplicationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TaskApplicationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TaskApplicationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TaskApplicationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTaskApplicationsRecordData({
  String? applicationId,
  String? taskId,
  double? offeredTokens,
  DocumentReference? applicant,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'applicationId': applicationId,
      'taskId': taskId,
      'offeredTokens': offeredTokens,
      'applicant': applicant,
    }.withoutNulls,
  );

  return firestoreData;
}

class TaskApplicationsRecordDocumentEquality
    implements Equality<TaskApplicationsRecord> {
  const TaskApplicationsRecordDocumentEquality();

  @override
  bool equals(TaskApplicationsRecord? e1, TaskApplicationsRecord? e2) {
    return e1?.applicationId == e2?.applicationId &&
        e1?.taskId == e2?.taskId &&
        e1?.offeredTokens == e2?.offeredTokens &&
        e1?.applicant == e2?.applicant;
  }

  @override
  int hash(TaskApplicationsRecord? e) => const ListEquality()
      .hash([e?.applicationId, e?.taskId, e?.offeredTokens, e?.applicant]);

  @override
  bool isValidKey(Object? o) => o is TaskApplicationsRecord;
}
