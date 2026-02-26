// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopModel _$ShopModelFromJson(Map<String, dynamic> json) => ShopModel(
  shopName: json['shopName'] == null
      ? null
      : LocalizedTextModel.fromJson(json['shopName'] as Map<String, dynamic>),
  description: json['description'] == null
      ? null
      : LocalizedTextModel.fromJson(
          json['description'] as Map<String, dynamic>,
        ),
  minimumOrder: json['minimumOrder'] == null
      ? null
      : MinimumOrderModel.fromJson(
          json['minimumOrder'] as Map<String, dynamic>,
        ),
  address: json['address'] == null
      ? null
      : Address.fromJson(json['address'] as Map<String, dynamic>),
  estimatedDeliveryTime: json['estimatedDeliveryTime'] as String?,
  profilePhoto: json['profilePhoto'] as String?,
  coverPhoto: json['coverPhoto'] as String?,
  availability: json['availability'] as bool?,
  categoryType: json['categoryType'] as String?,
  badgeTag: json['badgeTag'] as String?,
);

Map<String, dynamic> _$ShopModelToJson(ShopModel instance) => <String, dynamic>{
  'shopName': instance.shopName,
  'description': instance.description,
  'minimumOrder': instance.minimumOrder,
  'address': instance.address,
  'estimatedDeliveryTime': instance.estimatedDeliveryTime,
  'profilePhoto': instance.profilePhoto,
  'coverPhoto': instance.coverPhoto,
  'availability': instance.availability,
  'categoryType': instance.categoryType,
  'badgeTag': instance.badgeTag,
};
