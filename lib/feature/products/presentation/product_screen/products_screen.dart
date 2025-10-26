
import 'package:commerce/core/di/service_locator.dart';
import 'package:commerce/feature/products/presentation/cubit/product_cubit.dart';
import 'package:commerce/feature/products/presentation/cubit/product_state.dart';
import 'package:commerce/feature/products/presentation/product_screen/product_Items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resources/app_theme.dart';
import '../../domain/entity/product_entity.dart';
class ProductsScreen extends StatefulWidget {
  static const routeName='product';
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}
class _ProductsScreenState extends State<ProductsScreen> {
  List<ProductEntity> product = [];
  List<ProductEntity> filtreProduct = [];
  late TextEditingController _controller; // 👈 تعريف هنا

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(); // 👈 تهيئة
  }

  @override
  void dispose() {
    _controller.dispose(); // 👈 عشان مايحصلش memory leak
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categoryId = ModalRoute.of(context)!.settings.arguments as String;
    print("CategoryId received: $categoryId");

    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/images/Group 5.png',
          height: 22.h,
          width: 66.w,
          color: AppTheme.primary,
        ),
      ),
      body: BlocProvider(
        create: (_) => serviceLocator.get<ProductCubit>()..getProducts(categoryId),
        child: BlocBuilder<ProductCubit, ProductState>(
          builder: (context, state) {
            if (state is ProductLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ProductError) {
              print(state.message);
              return const Text('Something Wronge');
            } else if (state is ProductSucsses) {
              product = state.products;
              filtreProduct = filtreProduct.isEmpty && _controller.text.isEmpty
                  ? product
                  : filtreProduct;

              return Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _controller,
                            onChanged: (input) {
                              _search(input); // 👈 كل تغيير يحدث بحث
                            },
                            textInputAction: TextInputAction.search,
                            style: const TextStyle(color: Colors.black54),
                            decoration: InputDecoration(
                              hintText: 'what do you search for?',
                              prefixIcon: const Icon(Icons.search, color: AppTheme.primary),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(25.r),
                                borderSide: const BorderSide(color: AppTheme.primary),
                              ),
                              fillColor: Colors.white,
                              filled: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 5.h),
                            ),
                          ),
                        ),
                        SizedBox(width: 5.w),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.shopping_cart_outlined, size: 30.w),
                        )
                      ],
                    ),
                    SizedBox(height: 10.h),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 6.5 / 9,
                        ),
                        itemBuilder: (context, index) {
                          return ProductItems(
                            productEntity: filtreProduct[index],
                          );
                        },
                        itemCount: filtreProduct.length,
                      ),
                    )
                  ],
                ),
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }

  void _search(String input) {
    setState(() {
      filtreProduct = product
          .where((e) => e.title!.toLowerCase().startsWith(input.toLowerCase()))
          .toList();
    });
  }
}
