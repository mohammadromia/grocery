import 'package:json_annotation/json_annotation.dart';
part 'address_model.g.dart';

@JsonSerializable()
class Address {
  final String? city;
  final String? country;
  final String? state;
  final String? street;
  final String? otherDetails;

  Address({this.city, this.country, this.state, this.street, this.otherDetails});
  factory Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);
  Map<String, dynamic> toJson() => _$AddressToJson(this);
}
