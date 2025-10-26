import 'package:cached_network_image/cached_network_image.dart';
import 'package:commerce/core/resources/app_theme.dart';
import 'package:commerce/feature/products/domain/entity/product_entity.dart';
import 'package:commerce/feature/products/presentation/product_screen/product_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductItems extends StatelessWidget {
  const ProductItems({required this.productEntity, super.key});
  final ProductEntity productEntity;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        Navigator.of(context).pushNamed(ProductDetails.routeName,
        arguments: productEntity);

      },
      child: Container(
        padding: EdgeInsets.all(8),
        height: 230.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
          border: Border.all(
            color: AppTheme.primary,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: 4,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // صورة المنتج
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(15),
                    topLeft: Radius.circular(15),
                  ),
                  child: (productEntity.images != null &&
                      productEntity.images!.isNotEmpty &&
                      productEntity.images!.first.startsWith('http'))
                      ? CachedNetworkImage(
                    imageUrl: productEntity.images!.first,
                    height: 122.h,
                    width: double.infinity,
                    fit: BoxFit.fill,
                    placeholder: (context, url) => const Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      'assets/images/placeholder.png',
                      height: 122.h,
                      width: double.infinity,
                      fit: BoxFit.fill,
                    ),
                  )
                      : Image.asset(
                    'assets/images/placeholder.png',
                    height: 122.h,
                    width: double.infinity,
                    fit: BoxFit.fill,
                  ),
                ),
                Positioned(
                  right: 5,
                  top: 10,
                  child: Image.asset('assets/images/Group 17.png'),
                ),
              ],
            ),

            SizedBox(height: 4.h),
            Text(
              productEntity.title ?? '',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppTheme.blueD,
              ),
            ),

            SizedBox(height: 2.h),

            Text(
              productEntity.description ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.blueD,
              ),
            ),

            SizedBox(height: 2.h),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'EGP ${productEntity.priceAfterDiscount ?? productEntity.price}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppTheme.blueD,
                  ),
                ),
                Visibility(
                  visible: productEntity.priceAfterDiscount != null,
                  child: Text(
                    '${productEntity.price} EGP',
                    style: TextStyle(
                      decoration: TextDecoration.lineThrough,
                      color: AppTheme.primary,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 2.h),

            Row(
              children: [
                Text(
                  "Review (${productEntity.ratingsAverage})",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontSize: 12,
                    color: AppTheme.blueD,
                  ),
                ),
                SizedBox(width: 4.w),
                Image.asset('assets/images/VectorStar.png'),
                Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: AppTheme.blueD,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  height: 30.h,
                  width: 30.w,
                  child: Center(
                    child: Icon(Icons.add, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
