part of 'shop_cubit.dart';

@freezed
class ShopState with _$ShopState {
  const factory ShopState.initial() = ShopInitial;
  const factory ShopState.loading() = ShopLoading;
  const factory ShopState.empty() = ShopEmpty;
  const factory ShopState.error({required String errorMessage}) = ShopError;
  const factory ShopState.loaded({
    required List<ShopModel> shops,
    required List<ShopModel> filteredShops,
    @Default(false) bool openOnly,
    @Default(ShopSortType.none) ShopSortType sortType,
    @Default('') String searchQuery, // الحقل الجديد للبحث
  }) = ShopLoaded;
}

enum ShopSortType { none, eta, minimumOrder }
