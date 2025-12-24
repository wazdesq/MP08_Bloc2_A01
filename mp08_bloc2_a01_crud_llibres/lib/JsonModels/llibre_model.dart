import 'package:mp08_bloc2_a01_crud_llibres/settings/constants_db.dart';

class LlibreModel {
  final int? llibreId;
  final String llibreTitol;
  final String llibreSinopsi;
  final String llibreCreatedAt;

  LlibreModel({
    this.llibreId,
    required this.llibreTitol,
    required this.llibreSinopsi,
    required this.llibreCreatedAt,
  });

  factory LlibreModel.fromMap(Map<String, dynamic> json) => LlibreModel(
    llibreId: json[ConstantsDb.FIELD_LLIBRES_ID],
    llibreTitol: json[ConstantsDb.FIELD_LLIBRES_TITOL],
    llibreSinopsi: json[ConstantsDb.FIELD_LLIBRES_CONTENT],
    llibreCreatedAt: json[ConstantsDb.FIELD_LLIBRES_CREATED_AT],
  );

  Map<String, dynamic> toMap() => {
    ConstantsDb.FIELD_LLIBRES_ID: llibreId,
    ConstantsDb.FIELD_LLIBRES_TITOL: llibreTitol,
    ConstantsDb.FIELD_LLIBRES_CONTENT: llibreSinopsi,
    ConstantsDb.FIELD_LLIBRES_CREATED_AT: llibreCreatedAt,
  };
}
