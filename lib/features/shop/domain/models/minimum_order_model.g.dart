// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'minimum_order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MinimumOrderModel _$MinimumOrderModelFromJson(Map<String, dynamic> json) =>
    MinimumOrderModel(
      amount: (json['amount'] as num?)?.toInt(),
      currency: json['currency'] as String?,
    );

Map<String, dynamic> _$MinimumOrderModelToJson(MinimumOrderModel instance) =>
    <String, dynamic>{'amount': instance.amount, 'currency': instance.currency};
