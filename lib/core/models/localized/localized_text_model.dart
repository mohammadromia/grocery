import 'package:freezed_annotation/freezed_annotation.dart';
part 'localized_text_model.g.dart';

@JsonSerializable()
class LocalizedTextModel {
  final String? en;
  final String? ar;

  LocalizedTextModel({this.en, this.ar});
  factory LocalizedTextModel.fromJson(Map<String, dynamic> json) => _$LocalizedTextModelFromJson(json);
  Map<String, dynamic> toJson() => _$LocalizedTextModelToJson(this);
}
