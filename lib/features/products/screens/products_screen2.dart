// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:hungry_app/features/products/data/cubit/get_categories_cubit.dart';
// import 'package:hungry_app/features/products/data/cubit/get_products_cubit.dart';
// import 'package:hungry_app/features/products/models/products_model.dart';
// import 'package:hungry_app/features/profile/data/cubit/get_profile_data_cubit.dart';

// class ProductsScreen extends StatefulWidget {
//   const ProductsScreen({super.key});

//   @override
//   State<ProductsScreen> createState() => _ProductsScreenState();
// }

// class _ProductsScreenState extends State<ProductsScreen> {
//   int? selectedCategoryId;

//   @override
//   void initState() {
//     super.initState();
//     context.read<GetCategoriesCubit>().getCategories();
//     context.read<GetProductsCubit>().getProducts();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Scaffold(
//       body: SafeArea(
//         child: Padding(
//           padding: EdgeInsets.symmetric(
//             horizontal: 20.w,
//             vertical: 12.h,
//           ),
//           child: Column(
//             children: [
//               Container(
//                 padding: EdgeInsets.all(20.r),
//                 decoration: BoxDecoration(
//                   color: theme.cardColor,
//                   borderRadius: BorderRadius.circular(24.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withValues(alpha: 0.05),
//                       blurRadius: 20,
//                       offset: const Offset(0, 8),
//                     ),
//                   ],
//                 ),
//                 child: BlocBuilder<GetProfileDataCubit, GetProfileDataState>(
//                   builder: (context, state) {
//                     if (state is GetProfileDataLoading) {
//                       return CircularProgressIndicator();
//                     }
//                     if (state is GetProfileDataSuccess) {
//                       return Column(
//                         children: [
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       'Hungry.',
//                                       style: GoogleFonts.cairo(
//                                         fontSize: 28.sp,
//                                         fontWeight: FontWeight.bold,
//                                         color: Colors.green,
//                                       ),
//                                     ),
//                                     SizedBox(height: 6.h),
//                                     Text(
//                                       'Good Morning 👋',
//                                       style: TextStyle(
//                                         fontSize: 18.sp,
//                                         fontWeight: FontWeight.w600,
//                                         color: theme.hintColor,
//                                       ),
//                                     ),
//                                     SizedBox(height: 4.h),
//                                     Text(
//                                       state.profileData.name,
//                                       style: TextStyle(
//                                         fontSize: 24.sp,
//                                         fontWeight: FontWeight.w700,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               CircleAvatar(
//                                 radius: 30.r,
//                                 backgroundImage: NetworkImage(
//                                   state.profileData.image,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           SizedBox(height: 20.h),
//                           TextField(
//                             decoration: InputDecoration(
//                               hintText: 'Search food...',
//                               prefixIcon: const Icon(Icons.search),
//                               filled: true,
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(18.r),
//                                 borderSide: BorderSide.none,
//                               ),
//                             ),
//                           ),
//                         ],
//                       );
//                     }
//                     return SizedBox();
//                   },
//                 ),
//               ),
//               SizedBox(height: 20.h),
//               BlocBuilder<GetCategoriesCubit, GetCategoriesState>(
//                 builder: (context, state) {
//                   if (state is GetCategoriesLoading) {
//                     return SizedBox(
//                       height: 60.h,
//                       child: Center(
//                         child: CircularProgressIndicator(),
//                       ),
//                     );
//                   }
//                   if (state is GetCategoriesSuccess) {
//                     if (state.categories.isEmpty) {
//                       return SizedBox(
//                         height: 60.h,
//                         child: Center(
//                           child: Text(
//                             'No categories available',
//                             style: GoogleFonts.cairo(
//                               fontSize: 14.sp,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ),
//                       );
//                     }
//                     return SizedBox(
//                       height: 60.h,
//                       child: ListView.separated(
//                         padding: EdgeInsets.symmetric(horizontal: 0),
//                         scrollDirection: Axis.horizontal,
//                         itemCount: state.categories.length,
//                         separatorBuilder: (context, index) =>
//                             SizedBox(width: 10.w),
//                         itemBuilder: (context, index) {
//                           final category = state.categories[index];
//                           final isSelected = selectedCategoryId == category.id;
//                           return ElevatedButton(
//                             onPressed: () {
//                               setState(() {
//                                 selectedCategoryId = category.id;
//                               });
//                               context
//                                   .read<GetProductsCubit>()
//                                   .getProductsByCategory(category.id);
//                             },
//                             style: ElevatedButton.styleFrom(
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: 18.w,
//                                 vertical: 10.h,
//                               ),
//                               backgroundColor: isSelected
//                                   ? Colors.green
//                                   : Colors.grey[200],
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(14.r),
//                               ),
//                               elevation: isSelected ? 4 : 0,
//                             ),
//                             child: Text(
//                               category.name,
//                               style: GoogleFonts.cairo(
//                                 fontSize: 14.sp,
//                                 fontWeight: FontWeight.w600,
//                                 color:
//                                     isSelected ? Colors.white : Colors.black87,
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     );
//                   }
//                   if (state is GetCategoriesFailure) {
//                     return SizedBox(
//                       height: 60.h,
//                       child: Center(
//                         child: Text(
//                           'Error loading categories',
//                           style: GoogleFonts.cairo(
//                             fontSize: 14.sp,
//                             color: Colors.red,
//                           ),
//                         ),
//                       ),
//                     );
//                   }
//                   return SizedBox(height: 60.h);
//                 },
//               ),
//               SizedBox(height: 24.h),
//               BlocBuilder<GetProductsCubit, GetProductsState>(
//                 builder: (context, state) {
//                   if (state is GetProductsLoading) {
//                     return Center(
//                       child: CircularProgressIndicator(),
//                     );
//                   }
//                   if (state is GetProductsSuccess) {
//                     List<ProductModel> products = state.products;
//                     if (products.isEmpty) {
//                       return Center(
//                         child: Text(
//                           'No products found',
//                           style: GoogleFonts.cairo(
//                             fontSize: 16.sp,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       );
//                     }
//                     return Expanded(
//                       child: GridView.builder(
//                         gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//                           childAspectRatio: 0.65,
//                           crossAxisCount: 2,
//                           crossAxisSpacing: 12.h,
//                           mainAxisSpacing: 12.h,
//                         ),
//                         itemCount: products.length,
//                         itemBuilder: (BuildContext context, int index) {
//                           final product = products[index];
//                           final words = product.name.split(' ');
//                           final firstWord = words.first;
//                           final restWords = words.skip(1).join(' ');
//                           return Card(
//                             color: Colors.white,
//                             elevation: 2,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12.r),
//                             ),
//                             child: Padding(
//                               padding: EdgeInsets.all(6.r),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Align(
//                                     alignment: Alignment.topCenter,
//                                     child: Image.network(
//                                       height: 90.h,
//                                       product.image,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   SizedBox(height: 6.h),
//                                   Text(
//                                     firstWord,
//                                     style: GoogleFonts.cairo(
//                                       color: Colors.black,
//                                       fontSize: 14.sp,
//                                       fontWeight: FontWeight.w700,
//                                     ),
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                   SizedBox(height: 3.h),
//                                   Text(
//                                     restWords,
//                                     style: GoogleFonts.cairo(
//                                       color: Colors.black54,
//                                       fontSize: 12.sp,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                   SizedBox(height: 6.h),
//                                   Row(
//                                     children: [
//                                       SvgPicture.asset(
//                                         'assets/svgs/star.svg',
//                                         height: 14.h,
//                                       ),
//                                       SizedBox(width: 4.w),
//                                       Text(
//                                         product.rating,
//                                         style: TextStyle(
//                                           fontSize: 11.sp,
//                                           fontWeight: FontWeight.w600,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(height: 6.h),
//                                   Text(
//                                     '\$${product.price}',
//                                     style: GoogleFonts.cairo(
//                                       color: Colors.green,
//                                       fontSize: 13.sp,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     );
//                   }
//                   return Text('No data');
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
