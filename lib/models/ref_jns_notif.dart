import 'package:json_annotation/json_annotation.dart';
part 'ref_jns_notif.g.dart';

@JsonSerializable(nullable: true)
class RefJnsNotif {
  final int? kdJnsNotif;
  final String? ket;

  RefJnsNotif({this.kdJnsNotif, this.ket});

  factory RefJnsNotif.fromJson(Map<String, dynamic> json) =>
      _$RefJnsNotifFromJson(json);

  Map<String, dynamic> toJson() => _$RefJnsNotifToJson(this);
}
