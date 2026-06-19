import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hungry_app/features/main_navigation/cubit/main_cubit.dart';
import 'package:hungry_app/features/products/data/cubit/get_categories_cubit.dart';
import 'package:hungry_app/features/products/data/cubit/get_products_cubit.dart';
import 'package:hungry_app/features/products/screens/products_screen.dart';
import 'package:hungry_app/features/profile/data/cubit/get_profile_data_cubit.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        final screens = [
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => GetProfileDataCubit()..getProfileData(),
              ),
              BlocProvider(
                create: (_) => GetCategoriesCubit()..getCategories(),
              ),
              BlocProvider(
                create: (_) => GetProductsCubit()..getProducts(),
              ),
            ],
            child: const ProductsScreen(),
          ),
          const Center(child: Text('Favorites')),
          const Center(child: Text('Cart')),
          const Center(child: Text('Profile')),
        ];

        return Scaffold(
          body: AnimatedSwitcher(
            duration: Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0.1, 0),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                  ),
                );
            },
            child: screens[state.currentIndex],
          ),
          
          bottomNavigationBar: NavigationBar(
            selectedIndex: state.currentIndex,
            onDestinationSelected: (index) {
              context.read<MainCubit>().changeTab(index);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border),
                label: 'Favorites',
              ),
              NavigationDestination(
                icon: Icon(Icons.shopping_cart_outlined),
                label: 'Cart',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
