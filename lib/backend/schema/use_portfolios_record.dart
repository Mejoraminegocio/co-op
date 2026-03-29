import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsePortfoliosRecord extends FirestoreRecord {
  UsePortfoliosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "projectId" field.
  String? _projectId;
  String get projectId => _projectId ?? '';
  bool hasProjectId() => _projectId != null;

  // "projectTitle" field.
  String? _projectTitle;
  String get projectTitle => _projectTitle ?? '';
  bool hasProjectTitle() => _projectTitle != null;

  // "ownedTokens" field.
  double? _ownedTokens;
  double get ownedTokens => _ownedTokens ?? 0.0;
  bool hasOwnedTokens() => _ownedTokens != null;

  // "totalProjectTokens" field.
  double? _totalProjectTokens;
  double get totalProjectTokens => _totalProjectTokens ?? 0.0;
  bool hasTotalProjectTokens() => _totalProjectTokens != null;

  // "estimatedValue" field.
  double? _estimatedValue;
  double get estimatedValue => _estimatedValue ?? 0.0;
  bool hasEstimatedValue() => _estimatedValue != null;

  // "isMicroCommitted" field.
  bool? _isMicroCommitted;
  bool get isMicroCommitted => _isMicroCommitted ?? false;
  bool hasIsMicroCommitted() => _isMicroCommitted != null;

  // "doneTasks" field.
  List<DocumentReference>? _doneTasks;
  List<DocumentReference> get doneTasks => _doneTasks ?? const [];
  bool hasDoneTasks() => _doneTasks != null;

  // "userId" field.
  DocumentReference? _userId;
  DocumentReference? get userId => _userId;
  bool hasUserId() => _userId != null;

  void _initializeFields() {
    _projectId = snapshotData['projectId'] as String?;
    _projectTitle = snapshotData['projectTitle'] as String?;
    _ownedTokens = castToType<double>(snapshotData['ownedTokens']);
    _totalProjectTokens =
        castToType<double>(snapshotData['totalProjectTokens']);
    _estimatedValue = castToType<double>(snapshotData['estimatedValue']);
    _isMicroCommitted = snapshotData['isMicroCommitted'] as bool?;
    _doneTasks = getDataList(snapshotData['doneTasks']);
    _userId = snapshotData['userId'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('use_portfolios');

  static Stream<UsePortfoliosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsePortfoliosRecord.fromSnapshot(s));

  static Future<UsePortfoliosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsePortfoliosRecord.fromSnapshot(s));

  static UsePortfoliosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UsePortfoliosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsePortfoliosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsePortfoliosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsePortfoliosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsePortfoliosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsePortfoliosRecordData({
  String? projectId,
  String? projectTitle,
  double? ownedTokens,
  double? totalProjectTokens,
  double? estimatedValue,
  bool? isMicroCommitted,
  DocumentReference? userId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'projectId': projectId,
      'projectTitle': projectTitle,
      'ownedTokens': ownedTokens,
      'totalProjectTokens': totalProjectTokens,
      'estimatedValue': estimatedValue,
      'isMicroCommitted': isMicroCommitted,
      'userId': userId,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsePortfoliosRecordDocumentEquality
    implements Equality<UsePortfoliosRecord> {
  const UsePortfoliosRecordDocumentEquality();

  @override
  bool equals(UsePortfoliosRecord? e1, UsePortfoliosRecord? e2) {
    const listEquality = ListEquality();
    return e1?.projectId == e2?.projectId &&
        e1?.projectTitle == e2?.projectTitle &&
        e1?.ownedTokens == e2?.ownedTokens &&
        e1?.totalProjectTokens == e2?.totalProjectTokens &&
        e1?.estimatedValue == e2?.estimatedValue &&
        e1?.isMicroCommitted == e2?.isMicroCommitted &&
        listEquality.equals(e1?.doneTasks, e2?.doneTasks) &&
        e1?.userId == e2?.userId;
  }

  @override
  int hash(UsePortfoliosRecord? e) => const ListEquality().hash([
        e?.projectId,
        e?.projectTitle,
        e?.ownedTokens,
        e?.totalProjectTokens,
        e?.estimatedValue,
        e?.isMicroCommitted,
        e?.doneTasks,
        e?.userId
      ]);

  @override
  bool isValidKey(Object? o) => o is UsePortfoliosRecord;
}
