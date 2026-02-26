part of 'shop_cubit.dart';

enum ShopSortType { none, eta, minimumOrder }

@freezed
abstract class ShopState with _$ShopState {
  const factory ShopState.initial() = ShopInitial;

  const factory ShopState.loading() = ShopLoading;

  const factory ShopState.error({required String errorMessage}) = ShopError;

  const factory ShopState.loaded({
    required List<ShopModel> shops,
    @Default([]) List<ShopModel> filteredShops,
    @Default(false) bool openOnly,
    @Default(ShopSortType.none) ShopSortType sortType,
  }) = ShopLoaded;
  const factory ShopState.empty() = ShopEmpty;

}
