import 'package:json_annotation/json_annotation.dart';
import 'package:test_rightware/core/models/address/address_model.dart';
import 'package:test_rightware/core/models/localized/localized_text_model.dart';
import 'minimum_order_model.dart';

part 'shop_model.g.dart';

@JsonSerializable()
class ShopModel {
  final LocalizedTextModel? shopName;
  final LocalizedTextModel? description;
  final MinimumOrderModel? minimumOrder;
  final Address? address;
  final String? estimatedDeliveryTime;
  final String? profilePhoto;
  final String? coverPhoto;
  final bool? availability;
  final String? categoryType;
  final String? badgeTag;

  ShopModel({
    this.shopName,
    this.description,
    this.minimumOrder,
    this.address,
    this.estimatedDeliveryTime,
    this.profilePhoto,
    this.coverPhoto,
    this.availability,
    this.categoryType,
    this.badgeTag,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) =>
      _$ShopModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShopModelToJson(this);

  int get minimumOrderAmount => minimumOrder?.amount ?? 0;
  String get minimumOrderCurrency => minimumOrder?.currency ?? '';
}