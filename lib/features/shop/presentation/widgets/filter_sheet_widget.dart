import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_rightware/core/style/text_style.dart';
import 'package:test_rightware/features/shop/presentation/cubit/shop_cubit.dart';

class FilterSheet extends StatelessWidget {
  const FilterSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopCubit, ShopState>(
      builder: (context, state) {
        return state.maybeMap(
          loaded: (loadedState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 2,
                mainAxisSize: .min,
                crossAxisAlignment: .start,
                children: [
                  Text("Filters", style: titleStyle()),

                  TextField(
                    onChanged: (value) => context.read<ShopCubit>().updateSearchQuery(value),
                    decoration: InputDecoration(
                      hintText: 'Search shops or description...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  // 🔹 Open Only
                  SwitchListTile(
                    title: const Text("Open Only"),
                    value: loadedState.openOnly,
                    onChanged: (value) {
                      context.read<ShopCubit>().toggleOpenOnly(value);
                    },
                  ),

                  const Divider(),

                  const Text("Sort By"),

                  // 🔹 Sort ETA
                  RadioListTile<ShopSortType>(
                    title: const Text("ETA"),
                    value: ShopSortType.eta,

                    groupValue: loadedState.sortType,
                    onChanged: (value) => context.read<ShopCubit>().changeSort(value!),
                  ),

                  // 🔹 Sort Minimum Order
                  RadioListTile<ShopSortType>(
                    title: const Text("Minimum Order"),
                    value: ShopSortType.minimumOrder,
                    groupValue: loadedState.sortType,
                    onChanged: (value) => context.read<ShopCubit>().changeSort(value!),
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            context.read<ShopCubit>().clearFilters();
                            context.pop();
                          },
                          child: const Text("Clear"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(onPressed: () => context.pop(), child: const Text("Apply")),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
          orElse: () => const SizedBox(),
        );
      },
    );
  }
}
