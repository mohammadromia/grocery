import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_rightware/core/di/locator.dart';
import 'package:test_rightware/core/ui/custom_status_widget.dart';
import 'package:test_rightware/features/shop/presentation/cubit/shop_cubit.dart';
import 'package:test_rightware/features/shop/presentation/widgets/filter_sheet_widget.dart';
import 'package:test_rightware/features/shop/presentation/widgets/shop_widget.dart';

@RoutePage()
class ShopPage extends StatelessWidget implements AutoRouteWrapper {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shops'),
        actions: [IconButton(icon: const Icon(Icons.filter_list), onPressed: () => _showFilterBottomSheet(context))],
      ),
      body: BlocBuilder<ShopCubit, ShopState>(
        builder: (context, state) {
          return state.maybeMap(
            loading: (_) => const Center(child: CircularProgressIndicator()),
            error: (state) => CustomStatusWidget(state.errorMessage, () => context.read<ShopCubit>().getShops()),
            loaded: (state) {
              if (state.filteredShops.isEmpty) {
                return const Center(child: Text('No Results Found'));
              }

              return ListView.builder(
                itemCount: state.filteredShops.length,
                itemBuilder: (context, index) => ShopCard(shop: state.filteredShops[index]),
              );
            },
            empty: (value) => CustomStatusWidget('No shops available', () => context.read<ShopCubit>().getShops()),
            orElse: () => const SizedBox.shrink(),
          );
        },
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider.value(value: context.read<ShopCubit>(), child: const FilterSheet()),
    );
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(create: (context) => getIt<ShopCubit>()..getShops(), child: this);
  }
}
