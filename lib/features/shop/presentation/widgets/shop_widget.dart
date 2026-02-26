import 'package:flutter/material.dart';
import 'package:test_rightware/core/style/colors.dart';
import 'package:test_rightware/core/style/text_style.dart';
import 'package:test_rightware/core/ui/cached_network_image_custom.dart';
import 'package:test_rightware/features/shop/domain/models/shop_model.dart';
import 'package:test_rightware/features/shop/presentation/widgets/element_card_widget.dart';
import 'package:test_rightware/features/shop/presentation/widgets/status_shop_widget.dart';

class ShopCard extends StatelessWidget {
  final ShopModel shop;

  const ShopCard({super.key, required this.shop});

  @override
  Widget build(BuildContext context) {
    final isOpen = shop.availability;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cover Photo
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: CachedNetworkImageCustom(
                  url: shop.coverPhoto,
                  height: 180,
                  width: double.infinity,
                  boxFit: BoxFit.cover,
                ),
              ),
              if (isOpen != null) StatusShopWidget(isOpen: isOpen),
            ],
          ),

          // Shop Info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Shop Name
                Text(shop.shopName?.ar ?? '', style: titleStyle(isBold: true)),

                // Description
                Text(shop.description?.ar ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, style: infoStyle()),

                // ETA and Minimum Order
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElementCardWidget(
                      icon: Icons.timer,
                      widget: Text(shop.estimatedDeliveryTime ?? '', style: labelStyle()),
                    ),
                    ElementCardWidget(
                      icon: Icons.shopping_cart,
                      color: AppColors.red,
                      widget: Text("${shop.minimumOrderAmount} ${shop.minimumOrderCurrency}", style: labelStyle()),
                    ),
                  ],
                ),

                // Location
                ElementCardWidget(
                  icon: Icons.location_on,
                  color: AppColors.red,

                  widget: Expanded(
                    child: Text("${shop.address?.city ?? ''}, ${shop.address?.street ?? ''}", style: smallTextStyle()),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
