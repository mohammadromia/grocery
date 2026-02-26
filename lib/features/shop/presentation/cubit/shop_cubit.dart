import 'package:flutter_bloc/flutter_bloc.dart';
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
  ShopCubit(this.repo) : super(const ShopState.initial());

  void getShops() async {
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

  // دالة تحديث نص البحث
  void updateSearchQuery(String query) {
    state.maybeWhen(
      loaded: (shops, _, openOnly, sortType, _) {
        emit(
          ShopState.loaded(
            shops: shops,
            filteredShops: shops, // مؤقت حتى يتم تطبيق الفلترة
            openOnly: openOnly,
            sortType: sortType,
            searchQuery: query,
          ),
        );
        _applyFilters();
      },
      orElse: () {},
    );
  }

  void toggleOpenOnly(bool value) {
    state.maybeWhen(
      loaded: (shops, _, __, sortType, searchQuery) {
        emit(
          ShopState.loaded(
            shops: shops,
            filteredShops: shops,
            openOnly: value,
            sortType: sortType,
            searchQuery: searchQuery,
          ),
        );
        _applyFilters();
      },
      orElse: () {},
    );
  }

  void changeSort(ShopSortType type) {
    state.maybeWhen(
      loaded: (shops, _, openOnly, __, searchQuery) {
        emit(
          ShopState.loaded(
            shops: shops,
            filteredShops: shops,
            openOnly: openOnly,
            sortType: type,
            searchQuery: searchQuery,
          ),
        );
        _applyFilters();
      },
      orElse: () {},
    );
  }

  void clearFilters() {
    state.maybeWhen(
      loaded: (shops, _, __, ___, ____) {
        emit(
          ShopState.loaded(
            shops: shops,
            filteredShops: shops,
            openOnly: false,
            sortType: ShopSortType.none,
            searchQuery: '',
          ),
        );
      },
      orElse: () {},
    );
  }

  void _applyFilters() {
    state.maybeWhen(
      loaded: (shops, _, openOnly, sortType, searchQuery) {
        // نستخدم Iterable للعمل على القائمة بكفاءة
        Iterable<ShopModel> updated = List.from(shops);

        // 1. فلترة البحث (الاسم والوصف)
        if (searchQuery.isNotEmpty) {
          final query = searchQuery.toLowerCase();
          updated = updated.where((shop) {
            final name = (shop.shopName?.en ?? "").toLowerCase();
            final description = (shop.description?.en ?? "").toLowerCase();
            // يمكنك إضافة البحث في الاسم العربي أيضاً إذا وجد
            return name.contains(query) || description.contains(query);
          });
        }

        // 2. فلترة المفتوح فقط
        if (openOnly) {
          updated = updated.where((shop) => shop.availability == true);
        }

        // 3. الترتيب
        List<ShopModel> finalResult = updated.toList();
        if (sortType == ShopSortType.minimumOrder) {
          finalResult.sort((a, b) => a.minimumOrderAmount.compareTo(b.minimumOrderAmount));
        } else if (sortType == ShopSortType.eta) {
          finalResult.sort(
            (a, b) => extractNumbers(a.estimatedDeliveryTime).compareTo(extractNumbers(b.estimatedDeliveryTime)),
          );
        }

        emit(
          ShopState.loaded(
            shops: shops,
            filteredShops: finalResult,
            openOnly: openOnly,
            sortType: sortType,
            searchQuery: searchQuery,
          ),
        );
      },
      orElse: () {},
    );
  }
}
