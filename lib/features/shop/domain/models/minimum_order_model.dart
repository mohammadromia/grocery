import 'package:json_annotation/json_annotation.dart';

part 'minimum_order_model.g.dart';

@JsonSerializable()
class MinimumOrderModel {
  final int? amount;
  final String? currency;

  MinimumOrderModel({
    this.amount,
    this.currency,
  });

  factory MinimumOrderModel.fromJson(Map<String, dynamic> json) =>
      _$MinimumOrderModelFromJson(json);

  Map<String, dynamic> toJson() => _$MinimumOrderModelToJson(this);
}