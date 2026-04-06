import 'package:figma2/features/home/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cart_page.dart';
import 'detail_page.dart';
import 'notifications_page.dart';
import 'search_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<String> _tabs = ['Popular', 'Fruits', 'Veggie', 'Spices'];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  Widget _navItem(IconData icon, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF1A1A27) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }

  Widget _buildPage(int index, HomeState state, BuildContext context) {
    switch (index) {
      case 0:
        return const SearchPage();
      case 1:
        return const NotificationsPage();
      case 2:
        return const CartPage();
      case 3:
      default:
        return _buildHome(state, context);
    }
  }

  Widget _buildHome(HomeState state, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Welcome Back,",
                      style: TextStyle(color: Colors.grey, fontSize: 13)),
                  Text("JOHNSON",
                      style: TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.grey.shade300,
                child: const Icon(Icons.person, color: Colors.white),
              ),
            ],
          ),
        ),

        // Search
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'What are you looking for?',
              hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              suffixIcon: const Icon(Icons.tune, color: Colors.grey),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Horizontal scroll images
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 200,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Image.asset('assets/images/7.png'),
                  const SizedBox(width: 12),
                  Image.asset('assets/images/9.png'),
                  const SizedBox(width: 12),
                  Image.asset('assets/images/10.png'),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Title + See all
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Exclusive Offer",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text("See all",
                  style: TextStyle(fontSize: 13, color: Colors.deepOrange)),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // Tabs
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: List.generate(HomePage._tabs.length, (i) {
              final selected = state.selectedTab == i;
              return GestureDetector(
                onTap: () => context.read<HomeCubit>().selectTab(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.black87
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(HomePage._tabs[i],
                      style: TextStyle(
                          color: selected
                              ? Colors.white
                              : Colors.black87,
                          fontWeight: FontWeight.w500)),
                ),
              );
            }),
          ),
        ),

        const SizedBox(height: 12),

        // Products grid
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              itemCount: state.products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, i) {
                final p = state.products[i];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(
                        product: p,
                        cubit: context.read<HomeCubit>(),
                      ),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Center(
                            child: Image.asset(p['image'],
                                errorBuilder: (_, __, ___) => const Icon(
                                    Icons.image,
                                    size: 60,
                                    color: Colors.grey)),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(p['name'],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13)),
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("\$${p['price']}",
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15)),
                                  GestureDetector(
                                    onTap: () => context
                                        .read<HomeCubit>()
                                        .addToCart(),
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Colors.black87,
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.add,
                                          color: Colors.white, size: 18),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: _buildPage(state.selectedNav, state, context),
          ),
          bottomNavigationBar: Padding(
            padding:
                const EdgeInsets.only(left: 16, right: 16, bottom: 20),
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: const Color(0xFF2D2D3A),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _navItem(Icons.search, state.selectedNav == 0,
                      () => context.read<HomeCubit>().selectNav(0)),
                  _navItem(Icons.notifications_none, state.selectedNav == 1,
                      () => context.read<HomeCubit>().selectNav(1)),
                  _navItem(Icons.shopping_bag_outlined, state.selectedNav == 2,
                      () => context.read<HomeCubit>().selectNav(2)),
                  _navItem(Icons.home_rounded, state.selectedNav == 3,
                      () => context.read<HomeCubit>().selectNav(3)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}