// lib/widgets/horizontal_product_list.dart
// A horizontally scrolling row of ProductCards.
//
// Usage:
//   HorizontalProductList(products: sampleProducts)
//
//   HorizontalProductList(products: sampleProducts, offset: 2)
//
//   HorizontalProductList(
//     products: sampleProducts,
//     listHeight: 190,   // explicit px height — preferred over cardWidth
//   )

import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'product_card.dart';

class HorizontalProductList extends StatelessWidget {
  final List<ProductModel> products;

  /// Shifts which index is shown first, wrapping with modulo.
  final int offset;

  /// Explicit row height in logical pixels.
  /// Use this to keep all sections the same height regardless of screen size.
  /// When set, [cardAspectRatio] is ignored for height calculation.
  final double listHeight;

  /// Card width as a fraction of screen width (0.0–1.0).
  /// Defaults to 0.42 so ~2.3 cards are visible, hinting there's more to scroll.
  final double cardWidthFraction;

  /// Min / max clamp for the computed card width.
  final double cardWidthMin;
  final double cardWidthMax;

  const HorizontalProductList({
    super.key,
    required this.products,
    this.offset = 0,
    this.listHeight = 190,
    this.cardWidthFraction = 0.42,
    this.cardWidthMin = 145,
    this.cardWidthMax = 175,
  });

  @override
  Widget build(BuildContext context) {
    final cardWidth = (MediaQuery.of(context).size.width * cardWidthFraction)
        .clamp(cardWidthMin, cardWidthMax);

    return SizedBox(
      height: listHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: products.length,
        itemBuilder: (_, i) {
          final product = products[(i + offset) % products.length];
          return SizedBox(
            width: cardWidth,
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: ProductCard(product: product),
            ),
          );
        },
      ),
    );
  }
}
