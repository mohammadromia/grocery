import 'package:injectable/injectable.dart';
import 'package:test_rightware/core/error_handle/send_req.dart';
import 'package:test_rightware/features/shop/data/datasources/shop_ds.dart';
import 'package:test_rightware/features/shop/domain/models/shop_model.dart';

abstract class ShopRepo {
  FutureEither<List<ShopModel>> getShops();
}

@LazySingleton(as: ShopRepo)
class ShopRepoImpl implements ShopRepo {
  final ShopDS shopDS;
  ShopRepoImpl({required this.shopDS});

  @override
  FutureEither<List<ShopModel>> getShops() {
    return sendRequest(() => shopDS.getShops());
  }
}
