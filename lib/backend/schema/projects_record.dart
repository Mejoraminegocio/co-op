import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProjectsRecord extends FirestoreRecord {
  ProjectsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "governanceTeam" field.
  List<DocumentReference>? _governanceTeam;
  List<DocumentReference> get governanceTeam => _governanceTeam ?? const [];
  bool hasGovernanceTeam() => _governanceTeam != null;

  // "projectName" field.
  String? _projectName;
  String get projectName => _projectName ?? '';
  bool hasProjectName() => _projectName != null;

  // "projectTitle" field.
  String? _projectTitle;
  String get projectTitle => _projectTitle ?? '';
  bool hasProjectTitle() => _projectTitle != null;

  // "habilities" field.
  String? _habilities;
  String get habilities => _habilities ?? '';
  bool hasHabilities() => _habilities != null;

  // "projectPhase" field.
  String? _projectPhase;
  String get projectPhase => _projectPhase ?? '';
  bool hasProjectPhase() => _projectPhase != null;

  // "associateLabels" field.
  String? _associateLabels;
  String get associateLabels => _associateLabels ?? '';
  bool hasAssociateLabels() => _associateLabels != null;

  // "projectId" field.
  String? _projectId;
  String get projectId => _projectId ?? '';
  bool hasProjectId() => _projectId != null;

  // "createdTime" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "imageUrl" field.
  String? _imageUrl;
  String get imageUrl => _imageUrl ?? '';
  bool hasImageUrl() => _imageUrl != null;

  // "projectLabels" field.
  List<String>? _projectLabels;
  List<String> get projectLabels => _projectLabels ?? const [];
  bool hasProjectLabels() => _projectLabels != null;

  // "totalTokenValue" field.
  double? _totalTokenValue;
  double get totalTokenValue => _totalTokenValue ?? 0.0;
  bool hasTotalTokenValue() => _totalTokenValue != null;

  void _initializeFields() {
    _description = snapshotData['description'] as String?;
    _governanceTeam = getDataList(snapshotData['governanceTeam']);
    _projectName = snapshotData['projectName'] as String?;
    _projectTitle = snapshotData['projectTitle'] as String?;
    _habilities = snapshotData['habilities'] as String?;
    _projectPhase = snapshotData['projectPhase'] as String?;
    _associateLabels = snapshotData['associateLabels'] as String?;
    _projectId = snapshotData['projectId'] as String?;
    _createdTime = snapshotData['createdTime'] as DateTime?;
    _imageUrl = snapshotData['imageUrl'] as String?;
    _projectLabels = getDataList(snapshotData['projectLabels']);
    _totalTokenValue = castToType<double>(snapshotData['totalTokenValue']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('projects');

  static Stream<ProjectsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProjectsRecord.fromSnapshot(s));

  static Future<ProjectsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProjectsRecord.fromSnapshot(s));

  static ProjectsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProjectsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProjectsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProjectsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProjectsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProjectsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProjectsRecordData({
  String? description,
  String? projectName,
  String? projectTitle,
  String? habilities,
  String? projectPhase,
  String? associateLabels,
  String? projectId,
  DateTime? createdTime,
  String? imageUrl,
  double? totalTokenValue,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'description': description,
      'projectName': projectName,
      'projectTitle': projectTitle,
      'habilities': habilities,
      'projectPhase': projectPhase,
      'associateLabels': associateLabels,
      'projectId': projectId,
      'createdTime': createdTime,
      'imageUrl': imageUrl,
      'totalTokenValue': totalTokenValue,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProjectsRecordDocumentEquality implements Equality<ProjectsRecord> {
  const ProjectsRecordDocumentEquality();

  @override
  bool equals(ProjectsRecord? e1, ProjectsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.description == e2?.description &&
        listEquality.equals(e1?.governanceTeam, e2?.governanceTeam) &&
        e1?.projectName == e2?.projectName &&
        e1?.projectTitle == e2?.projectTitle &&
        e1?.habilities == e2?.habilities &&
        e1?.projectPhase == e2?.projectPhase &&
        e1?.associateLabels == e2?.associateLabels &&
        e1?.projectId == e2?.projectId &&
        e1?.createdTime == e2?.createdTime &&
        e1?.imageUrl == e2?.imageUrl &&
        listEquality.equals(e1?.projectLabels, e2?.projectLabels) &&
        e1?.totalTokenValue == e2?.totalTokenValue;
  }

  @override
  int hash(ProjectsRecord? e) => const ListEquality().hash([
        e?.description,
        e?.governanceTeam,
        e?.projectName,
        e?.projectTitle,
        e?.habilities,
        e?.projectPhase,
        e?.associateLabels,
        e?.projectId,
        e?.createdTime,
        e?.imageUrl,
        e?.projectLabels,
        e?.totalTokenValue
      ]);

  @override
  bool isValidKey(Object? o) => o is ProjectsRecord;
}
