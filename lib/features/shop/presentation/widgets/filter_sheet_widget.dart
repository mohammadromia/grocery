import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_rightware/core/style/text_style.dart';
import 'package:test_rightware/features/shop/presentation/cubit/shop_cubit.dart';

class FilterSheet extends StatefulWidget {
  const FilterSheet({super.key});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    // الحصول على القيمة الحالية من الـ Cubit ووضعها في الـ Controller عند الفتح
    final currentState = context.read<ShopCubit>().state;
    String initialQuery = '';

    currentState.maybeWhen(
      loaded: (_, __, ___, ____, searchQuery) => initialQuery = searchQuery,
      orElse: () => initialQuery = '',
    );

    _searchController = TextEditingController(text: initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopCubit, ShopState>(
      builder: (context, state) {
        return state.maybeMap(
          loaded: (loadedState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Filters", style: titleStyle()),
                  const SizedBox(height: 16),
                  
                  TextField(
                    controller: _searchController, 
                    onChanged: (value) => context.read<ShopCubit>().updateSearchQuery(value),
                    decoration: InputDecoration(
                      hintText: 'Search shops or description...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _searchController.text.isNotEmpty 
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                context.read<ShopCubit>().updateSearchQuery('');
                              },
                            ) 
                          : null,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  
                  const SizedBox(height: 8),

                  // 🔹 Open Only
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text("Open Only"),
                    value: loadedState.openOnly,
                    onChanged: (value) {
                      context.read<ShopCubit>().toggleOpenOnly(value);
                    },
                  ),

                  const Divider(),
                  const Text("Sort By", style: TextStyle(fontWeight: FontWeight.bold)),

                  // 🔹 Sort ETA
                  RadioListTile<ShopSortType>(
                    contentPadding: EdgeInsets.zero,
                    title: const Text("ETA"),
                    value: ShopSortType.eta,
                    groupValue: loadedState.sortType,
                    onChanged: (value) => context.read<ShopCubit>().changeSort(value!),
                  ),

                  // 🔹 Sort Minimum Order
                  RadioListTile<ShopSortType>(
                    contentPadding: EdgeInsets.zero,
                    title: const Text("Minimum Order"),
                    value: ShopSortType.minimumOrder,
                    groupValue: loadedState.sortType,
                    onChanged: (value) => context.read<ShopCubit>().changeSort(value!),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _searchController.clear(); // مسح النص من الواجهة
                            context.read<ShopCubit>().clearFilters();
                            context.pop();
                          },
                          child: const Text("Clear"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => context.pop(), 
                          child: const Text("Apply"),
                        ),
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