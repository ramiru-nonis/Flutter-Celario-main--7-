import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../widgets/product_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onUpdate;
  const HomeScreen({super.key, required this.onUpdate});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int isSelected = 0;

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = screenWidth < 600
        ? 16.0
        : screenWidth < 1024
        ? 24.0
        : 32.0;

    return Padding(
      padding: EdgeInsets.all(padding),
      child: Column(
        children: [
          Text(
            "Our Products",
            style: TextStyle(
              fontSize: screenWidth < 600 ? 24 : 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildProductCategory(index: 0, name: "All"),
                _buildProductCategory(index: 1, name: "Smartphones"),
                _buildProductCategory(index: 2, name: "Laptops"),
                _buildProductCategory(index: 3, name: "Headphones"),
                _buildProductCategory(index: 4, name: "Tablets"),
                _buildProductCategory(index: 5, name: "Smartwatches"),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: productProvider.isLoading 
                ? const Center(child: CircularProgressIndicator())
                : productProvider.error != null
                    ? Center(child: Text("Error: ${productProvider.error}"))
                    : _buildProductGrid(productProvider.products),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCategory({required int index, required String name}) {
    return GestureDetector(
      onTap: () => setState(() => isSelected = index),
      child: Container(
        constraints: const BoxConstraints(minWidth: 80, maxWidth: 120),
        height: 40,
        margin: const EdgeInsets.only(top: 10, right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected == index ? Colors.black : Colors.grey.shade400,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          name,
          style: const TextStyle(color: Colors.white, fontSize: 12),
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
        ),
      ),
    );
  }

  Widget _buildProductGrid(List<Product> allProducts) {
    // Filter logic
    List<Product> filteredProducts = [];
    if (isSelected == 0) {
      filteredProducts = allProducts;
    } else {
      String category = "";
      if (isSelected == 1) category = "Smartphone";
      if (isSelected == 2) category = "Laptop";
      if (isSelected == 3) category = "Headphones";
      if (isSelected == 4) category = "Tablet";
      if (isSelected == 5) category = "Smartwatch";
      
      // Flexible matching
      filteredProducts = allProducts.where((p) => p.category.contains(category) || p.category.contains(category + 's')).toList();
    }

    if (filteredProducts.isEmpty) {
        return const Center(child: Text("No products found in this category"));
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive grid columns
        int crossAxisCount = constraints.maxWidth >= 1024
            ? 4
            : constraints.maxWidth >= 600
            ? 3
            : 2;

        // Responsive aspect ratio
        double aspectRatio = constraints.maxWidth >= 600
            ? (100 / 160)
            : (100 / 180);

        // Responsive spacing
        double spacing = constraints.maxWidth >= 600 ? 12.0 : 8.0;

        return GridView.builder(
          padding: EdgeInsets.all(spacing),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: spacing,
            crossAxisSpacing: spacing,
            childAspectRatio: aspectRatio,
          ),
          scrollDirection: Axis.vertical,
          itemCount: filteredProducts.length,
          itemBuilder: (context, index) {
            final product = filteredProducts[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailsScreen(product: product),
                ),
              ),
              child: ProductCard(product: product),
            );
          },
        );
      },
    );
  }
}
