import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Filters & Sorting", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),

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

                  const SizedBox(height: 12),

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
