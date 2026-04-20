import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../constants/colors.dart';
import '../../constants/styles.dart';
import '../../models/product_model.dart';
import '../../providers/skin_type_provider.dart';
import '../../widgets/product_card.dart';
import '../../routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final skinType = context.watch<SkinTypeProvider>().skinType;
    final recommended = sampleProducts
        .where((p) => p.suitableFor.contains(skinType))
        .toList();

    // ── Responsive card width: ~45% of screen, min 150, max 180 ──
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth * 0.45).clamp(150.0, 180.0);

    return Scaffold(
      backgroundColor: AppColors.background,

      // ── AppBar ─────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true, // FIX: ensures true centering regardless of actions
        title: Image.asset(
          'assets/images/Gemini_generated_image_o4z194o4z194o4z1copy2.png',
          height: 34,
          errorBuilder: (_, __, ___) => Text(
            'GlowUp',
            style: AppStyles.heading3.copyWith(color: AppColors.primary),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none_outlined,
              color: AppColors.textDark,
            ),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.inbox),
          ),
          IconButton(
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: AppColors.textDark,
            ),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
          ),
        ],
      ),

    body: ScrollConfiguration(
  behavior: ScrollConfiguration.of(context).copyWith(overscroll: false),
  child: SingleChildScrollView(
    physics: const ClampingScrollPhysics(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:[

            // ── Hero banner ──────────────────────────────
            // FIX: responsive height via MediaQuery instead of hardcoded 220
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.26,
              child: Image.asset(
                'assets/images/Image2.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => ColoredBox(
                  color: AppColors.secondary,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.spa_outlined,
                        size: 56,
                        color: AppColors.accent,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Your skin, your glow',
                        style: AppStyles.heading3
                            .copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Skin type chip ───────────────────────────
            // FIX: unified horizontal padding constant (16) used everywhere
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: DecoratedBox(
                decoration: AppStyles.pinkCard,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.face_outlined,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        // FIX: Expanded prevents overflow on small screens
                        child: Text(
                          'Skin type: '
                          '${skinType[0].toUpperCase()}${skinType.substring(1)}',
                          style: AppStyles.label,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () =>
                            Navigator.pushNamed(context, AppRoutes.profile),
                        child: Text(
                          'Change',
                          style: AppStyles.bodySmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Current Promotion ────────────────────────
            _SectionHeader(
              title: 'Current Promotion',
              onSeeAll: () => Navigator.pushNamed(context, AppRoutes.search),
            ),
            _HorizontalProductList(
              products: sampleProducts,
              cardWidth: cardWidth,
              offset: 0,
            ),

            // ── Best Deal ────────────────────────────────
            _SectionHeader(
              title: 'Best Deal',
              onSeeAll: () => Navigator.pushNamed(context, AppRoutes.search),
            ),
            _HorizontalProductList(
              products: sampleProducts,
              cardWidth: cardWidth,
              offset: 2, // FIX: extracted into reusable widget, offset kept
            ),

            // ── Trending Now ─────────────────────────────
            _SectionHeader(
              title: 'Trending Now',
              onSeeAll: () => Navigator.pushNamed(context, AppRoutes.search),
            ),
            recommended.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'No trending products for your skin type.',
                      style: AppStyles.bodySmall,
                    ),
                  )
                : GridView.count(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    // FIX: consistent aspect ratio; tweak if ProductCard is taller/shorter
                    childAspectRatio: 0.72,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: recommended
                        .take(4)
                        .map((p) => ProductCard(product: p))
                        .toList(),
                  ),

            // ── Popular Brand ─────────────────────────────
            _SectionHeader(title: 'Popular Brand', onSeeAll: () {}),
            // FIX: replaced Column-inside-fixed-height with intrinsic chip row
            SizedBox(
              height: 72, // tighter, content-driven height
              child: ListView(
                  primary: false, // same reason

                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  'CeraVe',
                  'Cetaphil',
                  'The Ordinary',
                  'Laneige',
                  'Innisfree',
                ].map((brand) => _BrandChip(label: brand)).toList(),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    )
    );
  }
  }


// ── Reusable horizontal product list ──────────────────────
class _HorizontalProductList extends StatelessWidget {
  final List<ProductModel> products;
  final double cardWidth;
  final int offset;

  const _HorizontalProductList({
    required this.products,
    required this.cardWidth,
    required this.offset,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // FIX: card height derived from width via aspect ratio — stays in sync
      height: cardWidth / 0.72,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        primary: false,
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

// ── Brand chip ─────────────────────────────────────────────
class _BrandChip extends StatelessWidget {
  final String label;
  const _BrandChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        // FIX: Row instead of Column — icon + label side by side fits the height
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.spa_outlined, color: AppColors.accent, size: 18),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppStyles.bodySmall.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

// ── Reusable section header ────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAll;

  const _SectionHeader({required this.title, required this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    return Padding(
      // FIX: consistent top/bottom padding (20/12) across all section headers
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: AppStyles.heading3.copyWith(fontSize: 18)),
          GestureDetector(
            onTap: onSeeAll,
            child: Text(
              'See all',
              style: AppStyles.bodySmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}