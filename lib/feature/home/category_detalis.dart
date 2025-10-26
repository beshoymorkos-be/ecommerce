import 'package:cached_network_image/cached_network_image.dart';
import 'package:commerce/feature/home/domain/entites/category_entity.dart';
import 'package:commerce/feature/products/presentation/product_screen/products_screen.dart';
import 'package:flutter/material.dart';

class CategoryDetalis extends StatelessWidget {
  const CategoryDetalis({required this.categoryEntity,super.key});
final CategoryEntity categoryEntity;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>Navigator.of(context).pushNamed(ProductsScreen.routeName,
      arguments: categoryEntity.sId),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey[200],
              child: ClipOval(
                child: categoryEntity.image != null &&
                    categoryEntity.image!.startsWith('http')
                    ? CachedNetworkImage(
                  imageUrl: categoryEntity.image!,
                  width: 100,
                  height: 100,
                  fit: BoxFit.fill,
                  placeholder: (context, url) => const Center(
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
                  errorWidget: (context, url, error) => Image.asset(
                    'assets/images/Ellipse 14.png',
                    width: 100,
                    height: 100,
                    fit: BoxFit.fill,
                  ),
                )
                    : Image.asset(
                  'assets/images/Ellipse 14.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            SizedBox(height: 10,),
            Flexible(child: Text(categoryEntity.name??'',
              textAlign: TextAlign.center,),

            )
          ],
        ),
      ),
    );
  }
}
