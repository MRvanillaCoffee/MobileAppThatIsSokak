import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedFilter = 0;
  final Set<int> favoriteIds = {};

  final List<_Category> categories = const [
    _Category(name: 'Electric', icon: Icons.electric_bolt_outlined),
    _Category(name: 'Acoustic', icon: Icons.music_note_outlined),
    _Category(name: 'Bass', icon: Icons.graphic_eq),
    _Category(name: 'Amps', icon: Icons.speaker_outlined),
  ];

  final List<String> filters = const [
    'Featured Collection',
    'Up to 30% Off',
    'New Arrivals',
    'Best Sellers',
  ];

  final List<_Product> products = const [
    _Product(
      id: 0,
      name: 'Fender Stratocaster',
      price: 1199,
      originalPrice: 1499,
      badgeText: '20% OFF',
      badgeColor: AppColors.danger,
      imagePath: 'assets/images/stratocaster.jpg',
    ),
    _Product(
      id: 1,
      name: 'Gibson Les Paul Standard',
      price: 2299,
      badgeText: 'EXCLUSIVE',
      badgeColor: Colors.black,
      imagePath: 'assets/images/lespaul.jpg',
    ),
    _Product(
      id: 2,
      name: 'Yamaha FG800 Acoustic',
      price: 299,
      imagePath: 'assets/images/fg800.jpg',
    ),
    _Product(
      id: 3,
      name: 'Boss Katana 50 Amp',
      price: 249,
      badgeText: 'NEW',
      badgeColor: Colors.black,
      imagePath: 'assets/images/katana50.jpg',
    ),
    _Product(
      id: 4,
      name: 'Ibanez SR300E Bass',
      price: 549,
      originalPrice: 699,
      badgeText: '15% OFF',
      badgeColor: AppColors.danger,
      imagePath: 'assets/images/SR300E.jpg',
    ),
    _Product(
      id: 5,
      name: 'D\'Addario String Set',
      price: 12,
      imagePath: 'assets/images/StringSet.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary, // top color
              AppColors.secondary, // bottom color
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                sliver: SliverToBoxAdapter(child: _buildHeader()),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Shop by Categories',
                    style: AppTextStyles.heading2.copyWith(color: Colors.white),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.only(top: 14),
                sliver: SliverToBoxAdapter(child: _buildCategories()),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                sliver: SliverToBoxAdapter(
                  child: Text(
                    'Shop by Recommendation',
                    style: AppTextStyles.heading2.copyWith(color: Colors.white),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.only(top: 14),
                sliver: SliverToBoxAdapter(child: _buildFilterChips()),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
                sliver: _buildProductGrid(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'FRETWORKS',
          style: AppTextStyles.heading1.copyWith(
            letterSpacing: 1.5,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        Row(
          children: [
            _HeaderIconButton(icon: Icons.shopping_bag_outlined, onTap: () {}),
            const SizedBox(width: 8),
            _HeaderIconButton(icon: Icons.favorite_border, onTap: () {}),
            const SizedBox(width: 8),
            _HeaderIconButton(icon: Icons.search, onTap: () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) => _CategoryCard(category: categories[index]),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final bool isSelected = index == selectedFilter;
          return GestureDetector(
            onTap: () => setState(() => selectedFilter = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? Colors.white : Colors.white70,
                ),
              ),
              child: Text(
                filters[index],
                style: AppTextStyles.heading3.copyWith(
                  color: isSelected ? AppColors.primary : Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid() {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 20,
        crossAxisSpacing: 16,
        childAspectRatio: 0.68,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final product = products[index];
          final bool isFavorite = favoriteIds.contains(product.id);
          return _ProductCard(
            product: product,
            isFavorite: isFavorite,
            onFavoriteToggle: () {
              setState(() {
                if (isFavorite) {
                  favoriteIds.remove(product.id);
                } else {
                  favoriteIds.add(product.id);
                }
              });
            },
          );
        },
        childCount: products.length,
      ),
    );
  }
}

class _Category {
  final String name;
  final IconData icon;

  const _Category({required this.name, required this.icon});
}

class _Product {
  final int id;
  final String name;
  final double price;
  final double? originalPrice;
  final String? badgeText;
  final Color? badgeColor;
  final String imagePath;

  const _Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
    this.originalPrice,
    this.badgeText,
    this.badgeColor,
  });
}

class _HeaderIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon, size: 22, color: Colors.white),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final _Category category;

  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 76,
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(category.icon, size: 28, color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          Text(
            category.name,
            style: AppTextStyles.heading3.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final _Product product;
  final bool isFavorite;
  final VoidCallback onFavoriteToggle;

  const _ProductCard({
    required this.product,
    required this.isFavorite,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  product.imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    // Shown if the asset path is wrong or missing from
                    // pubspec.yaml, instead of crashing the whole screen.
                    return const Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        size: 32,
                        color: Colors.black26,
                      ),
                    );
                  },
                ),
              ),
              if (product.badgeText != null)
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: product.badgeColor ?? Colors.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      product.badgeText!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              Positioned(
                top: 8,
                right: 8,
                child: GestureDetector(
                  onTap: onFavoriteToggle,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 16,
                      color: isFavorite ? AppColors.danger : Colors.black87,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          product.name,
          style: AppTextStyles.heading3.copyWith(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(
              '\$${product.price.toStringAsFixed(0)}',
              style: AppTextStyles.heading3.copyWith(
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            if (product.originalPrice != null) ...[
              const SizedBox(width: 6),
              Text(
                '\$${product.originalPrice!.toStringAsFixed(0)}',
                style: AppTextStyles.heading3.copyWith(
                  color: Colors.white70,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}