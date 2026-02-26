import 'package:dio/dio.dart';
import 'package:test_rightware/core/constants/urls.dart';
import 'package:test_rightware/features/shop/domain/models/shop_model.dart';
import 'package:injectable/injectable.dart';

abstract class ShopDS {
  Future<List<ShopModel>> getShops();
}

@LazySingleton(as: ShopDS)
class ShopDSImpl implements ShopDS {
  final Dio dio;

  ShopDSImpl(this.dio);
  @override
  Future<List<ShopModel>> getShops() async {
    final response = await dio.get(shopsUrl, queryParameters: {'deviceKind': 'mobile'});
    final list = response.data["result"] as List;
    return list.map((e) => ShopModel.fromJson(e)).toList();
  }
}
