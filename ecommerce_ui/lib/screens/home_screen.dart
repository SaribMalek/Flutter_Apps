import 'package:flutter/material.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium Mock Data
    final products = [
      const Product(
        id: '1',
        name: 'Nike Air Max',
        price: '\$299.00',
        imageUrl: '',
        backgroundColor: Color(0xFF5D4037),
      ),
      const Product(
        id: '2',
        name: 'Apple Watch Ultra',
        price: '\$799.00',
        imageUrl: '',
        backgroundColor: Color(0xFF37474F),
      ),
      const Product(
        id: '3',
        name: 'Sony WH-1000XM5',
        price: '\$349.00',
        imageUrl: '',
        backgroundColor: Color(0xFF1A1A1A),
      ),
      const Product(
        id: '4',
        name: 'RayBan Wayfarer',
        price: '\$150.00',
        imageUrl: '',
        backgroundColor: Color(0xFF880E4F),
      ),
       const Product(
        id: '5',
        name: 'Leather Backpack',
        price: '\$120.00',
        imageUrl: '',
        backgroundColor: Color(0xFFE65100),
      ),
      const Product(
        id: '6',
        name: 'Mechanical Keyboard',
        price: '\$180.00',
        imageUrl: '',
        backgroundColor: Color(0xFF006064),
      ),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: true,
            expandedHeight: 200,
            backgroundColor: const Color(0xFFF5F7FA),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                margin: const EdgeInsets.only(bottom: 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF1E88E5), Color(0xFF26A69A)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                ),
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Summer Sale',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Up to 50% off on premium brands',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              titlePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              // title: const Text('Luxe Market', style: TextStyle(color: Colors.black)), // Simplified
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Top Picks for You',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF333333),
                    ),
              ),
            ),
          ),
          SliverLayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 2; // Default Mobile
              double width = constraints.crossAxisExtent;

              if (width > 1200) {
                crossAxisCount = 4;
              } else if (width > 800) {
                crossAxisCount = 3;
              }

              return SliverPadding(
                padding: const EdgeInsets.only(left: 20, right: 20, bottom: 40),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => ProductCard(product: products[index % products.length]),
                    childCount: products.length,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: 0.75,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
