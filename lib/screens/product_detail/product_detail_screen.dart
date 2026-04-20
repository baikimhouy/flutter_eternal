import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../constants/styles.dart';
import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/product_provider.dart';
import '../../widgets/custom_button.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as ProductModel;
    final isFav   = context.watch<ProductProvider>().isFavorite(product);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(product.type, style: AppStyles.label),
        actions: [
          IconButton(
            icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: isFav ? AppColors.primary : null),
            onPressed: () =>
                context.read<ProductProvider>().toggleFavorite(product),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 240,
              width: double.infinity,
              color: AppColors.surface,
              child: const Center(
                child: Icon(Icons.spa_outlined,
                    size: 100, color: AppColors.accent),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(product.type,
                        style: AppStyles.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(height: 12),
                  Text(product.name, style: AppStyles.heading2),
                  const SizedBox(height: 4),
                  Text('\$${product.price.toStringAsFixed(2)}',
                      style: AppStyles.heading3.copyWith(
                          color: AppColors.primary)),
                  const SizedBox(height: 20),
                  Text('About this product', style: AppStyles.label),
                  const SizedBox(height: 8),
                  Text(product.description,
                      style: AppStyles.bodyMedium.copyWith(
                          color: AppColors.textGrey, height: 1.6)),
                  const SizedBox(height: 20),
                  Text('Best for', style: AppStyles.label),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: product.suitableFor.map((s) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                          '${s[0].toUpperCase()}${s.substring(1)}',
                          style: AppStyles.bodySmall.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500)),
                    )).toList(),
                  ),
                  const SizedBox(height: 32),
                  CustomButton(
                    label: 'Add to cart',
                    onPressed: () {
                      context.read<CartProvider>().add(product);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.name} added to cart'),
                          backgroundColor: AppColors.primary,
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                    icon: Icons.shopping_bag_outlined,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
