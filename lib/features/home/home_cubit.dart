import 'package:flutter_bloc/flutter_bloc.dart';

class HomeState {
  final int selectedTab;
  final List<Map<String, dynamic>> products;
  final int cartCount;
  final int selectedNav;

  const HomeState({
    this.selectedTab = 0,
    this.products = const [],
    this.cartCount = 0,
    this.selectedNav = 3,
  });

  HomeState copyWith({
    int? selectedTab,
    List<Map<String, dynamic>>? products,
    int? cartCount,
    int? selectedNav,
  }) {
    return HomeState(
      selectedTab: selectedTab ?? this.selectedTab,
      products: products ?? this.products,
      cartCount: cartCount ?? this.cartCount,
      selectedNav: selectedNav ?? this.selectedNav,
    );
  }
}

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeState()) {
    _loadProducts();
  }

  static const List<Map<String, dynamic>> _allProducts = [
    {'name': 'Bell Pepper Red', 'price': 4.99, 'image': 'assets/images/6.png', 'tag': 'Popular', 'cal': 201, 'rating': 4.8, 'reviews': 253},
    {'name': 'Organic Ginger',  'price': 6.99, 'image': 'assets/images/5.png', 'tag': 'Veggie',  'cal': 80,  'rating': 4.6, 'reviews': 180},
  ];

  void _loadProducts() => emit(state.copyWith(products: _allProducts));

  void selectTab(int index) {
    const tags = ['Popular', 'Fruits', 'Veggie', 'Spices'];
    final filtered = index == 0
        ? _allProducts
        : _allProducts.where((p) => p['tag'] == tags[index]).toList();
    emit(state.copyWith(selectedTab: index, products: filtered));
  }

  void selectNav(int index) => emit(state.copyWith(selectedNav: index));

  void addToCart() => emit(state.copyWith(cartCount: state.cartCount + 1));
}