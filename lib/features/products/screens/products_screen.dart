import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hungry_app/features/products/data/cubit/get_categories_cubit.dart';
import 'package:hungry_app/features/products/data/cubit/get_products_cubit.dart';
import 'package:hungry_app/features/products/models/products_model.dart';
import 'package:hungry_app/features/profile/data/cubit/get_profile_data_cubit.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          child: Column(
            children: [
              // ================= HEADER =================
              Container(
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(24.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.05),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: BlocBuilder<GetProfileDataCubit, GetProfileDataState>(
                  builder: (context, state) {
                    if (state is GetProfileDataLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is GetProfileDataSuccess) {
                      return Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Hungry.',
                                      style: GoogleFonts.cairo(
                                        fontSize: 28.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                    SizedBox(height: 6.h),
                                    Text(
                                      'Good Morning 👋',
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w600,
                                        color: theme.hintColor,
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      state.profileData.name,
                                      style: TextStyle(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              CircleAvatar(
                                radius: 28.r,
                                backgroundImage: NetworkImage(
                                  state.profileData.image ??
                                      'https://e7.pngegg.com/pngimages/906/222/png-clipart-computer-icons-user-profile-avatar-french-people-computer-network-heroes.png',
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 16.h),

                          // SEARCH
                          TextField(
                            decoration: InputDecoration(
                              hintText: 'Search food...',
                              prefixIcon: const Icon(Icons.search),
                              filled: true,
                              fillColor: Colors.grey.shade200,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.r),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ],
                      );
                    }

                    return const SizedBox();
                  },
                ),
              ),

              SizedBox(height: 20.h),
              //categories ---------------------------------------------------
              SizedBox(
                height: 45.h,
                child: BlocBuilder<GetProductsCubit, GetProductsState>(
                  builder: (context, productsState) {
                    final selectedId =
                        context.read<GetProductsCubit>().selectedCategoryId;
                    return BlocBuilder<GetCategoriesCubit, GetCategoriesState>(
                      builder: (context, state) {
                        if (state is GetCategoriesLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state is GetCategoriesSuccess) {
                          final categories = state.categories;

                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: categories.length + 1,
                            separatorBuilder: (_, __) => SizedBox(width: 10.w),
                            itemBuilder: (context, index) {
                              // زرار All
                              if (index == 0) {
                                final isSelected = selectedId == null;

                                return GestureDetector(
                                  onTap: () {
                                    context
                                        .read<GetProductsCubit>()
                                        .getProducts();
                                  },
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 250),
                                    curve: Curves.easeInOut,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 18.w,
                                      vertical: 12.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? const Color(0xFFD6FF5F)
                                          : const Color(0xFF1E1E1E),
                                      borderRadius: BorderRadius.circular(14.r),
                                      border: Border.all(
                                        color: isSelected
                                            ? const Color(0xFFD6FF5F)
                                            : Colors.white.withOpacity(.08),
                                      ),
                                    ),
                                    child: Text(
                                      'All',
                                      style: GoogleFonts.cairo(
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w600,
                                        color: isSelected
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                );
                              }
                              final category = categories[index - 1];
                              final isSelected = selectedId == category.id;
                              return GestureDetector(
                                onTap: () {
                                  context.read<GetProductsCubit>().getProducts(
                                        categoryId: category.id,
                                      );
                                },
                                child: AnimatedContainer(
                                  duration: Duration(milliseconds: 250),
                                  curve: Curves.easeInOut,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 18.w,
                                    vertical: 14.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFFD6FF5F)
                                        : const Color(0xFF1E1E1E),
                                    borderRadius: BorderRadius.circular(14.r),
                                    border: Border.all(
                                      color: isSelected
                                          ? const Color(0xFFD6FF5F)
                                          : Colors.white.withOpacity(.08),
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: const Color(0xFFD6FF5F)
                                                  .withOpacity(.25),
                                              blurRadius: 15,
                                              spreadRadius: 1,
                                            )
                                          ]
                                        : [],
                                  ),
                                  child: Text(
                                    category.name,
                                    style: GoogleFonts.cairo(
                                      color: isSelected
                                          ? Colors.black
                                          : Colors.white,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }
                        return const Center(
                          child: Text('No Categories'),
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: BlocBuilder<GetProductsCubit, GetProductsState>(
                  builder: (context, state) {
                    if (state is GetProductsLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is GetProductsSuccess) {
                      final List<ProductModel> products = state.products;
                      return GridView.builder(
                        itemCount: products.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12.w,
                          mainAxisSpacing: 12.h,
                          childAspectRatio: 0.75,
                        ),
                        itemBuilder: (context, index) {
                          final product = products[index];

                          final words = product.name.split(' ');
                          final firstWord = words.first;
                          final restWords = words.skip(1).join(' ');

                          return Card(
                            color: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.r),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(10.r),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Center(
                                      child: Image.network(
                                        product.image,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    firstWord,
                                    style: GoogleFonts.cairo(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    restWords,
                                    style: GoogleFonts.cairo(
                                      fontSize: 12.sp,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/svgs/star.svg',
                                        width: 14.w,
                                      ),
                                      SizedBox(width: 4.w),
                                      Text(product.rating.toString()),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }
                    return const Center(child: Text('No data'));
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
