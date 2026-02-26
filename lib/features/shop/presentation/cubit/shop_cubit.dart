import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:test_rightware/core/funcs/funcs.dart';
import 'package:test_rightware/features/shop/data/repositories/shop_repo.dart';
import 'package:test_rightware/features/shop/domain/models/shop_model.dart';

part 'shop_state.dart';
part 'shop_cubit.freezed.dart';

@Injectable()
class ShopCubit extends Cubit<ShopState> {
  final ShopRepo repo;
  ShopCubit(this.repo) : super(ShopInitial());

  void getShpos() async {
    emit(const ShopState.loading());

    final result = await repo.getShops();

    result.fold((l) => emit(const ShopState.error(errorMessage: 'Failed to load shops')), (r) {
      if (r.isEmpty) {
        emit(const ShopState.empty());
      } else {
        emit(ShopState.loaded(shops: r, filteredShops: r));
      }
    });
  }

  void toggleOpenOnly(bool value) {
    state.maybeWhen(
      loaded: (shops, filteredShops, openOnly, sortType) {
        emit(ShopState.loaded(shops: shops, filteredShops: filteredShops, openOnly: value, sortType: sortType));
        _applyFilters();
      },
      orElse: () {},
    );
  }

  void changeSort(ShopSortType type) {
    state.maybeWhen(
      loaded: (shops, filteredShops, openOnly, sortType) {
        final newState = ShopState.loaded(
          shops: shops,
          filteredShops: filteredShops,
          openOnly: openOnly,
          sortType: type,
        );
        emit(newState);
        _applyFilters();
      },
      orElse: () {},
    );
  }

  void clearFilters() {
    state.maybeWhen(
      loaded: (shops, filteredShops, openOnly, sortType) {
        emit(ShopState.loaded(shops: shops, filteredShops: shops, openOnly: false, sortType: ShopSortType.none));
      },
      orElse: () {},
    );
  }

  void _applyFilters() {
    state.maybeWhen(
      loaded: (shops, filteredShops, openOnly, sortType) {
        final List<ShopModel> updated = List.from(shops);

        if (openOnly) {
          updated.clear();
          updated.addAll(shops.where((shop) => shop.availability == true));
        }

        if (sortType == ShopSortType.minimumOrder) {
          updated.sort((a, b) => (a.minimumOrderAmount).compareTo(b.minimumOrderAmount));
        } else if (sortType == ShopSortType.eta) {
          updated.sort(
            (a, b) => extractNumbers(a.estimatedDeliveryTime).compareTo(extractNumbers(b.estimatedDeliveryTime)),
          );
        }

        emit(ShopState.loaded(shops: shops, filteredShops: updated, openOnly: openOnly, sortType: sortType));
      },
      orElse: () {},
    );
  }
}
