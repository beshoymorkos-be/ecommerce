import 'package:cached_network_image/cached_network_image.dart';
import 'package:commerce/core/di/service_locator.dart';
import 'package:commerce/core/widgets/product_counter.dart';
import 'package:commerce/core/widgets/product_slider.dart';
import 'package:commerce/feature/products/domain/entity/product_entity.dart';
import 'package:commerce/feature/products/presentation/cubit/product_cubit.dart';
import 'package:commerce/feature/products/presentation/cubit/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:readmore/readmore.dart';
import '../../../../core/resources/app_theme.dart';
class ProductDetails extends StatefulWidget {
  static const routeName='productDetails';
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int _quntity=1;
  @override
  Widget build(BuildContext context) {
    final _productCubit=serviceLocator.get<ProductCubit>();
    final ProductEntity product=ModalRoute.of(context)!.settings.arguments as ProductEntity;

    return BlocProvider(
      create: (_) =>_productCubit
      ,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            title: Text('Porducts Details',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.blueD),
            ),
            centerTitle: true,
            actions: [
              Row(
                children: [
                  Icon(Icons.search,size: 30,color: AppTheme.primary,),
                  SizedBox(width: 8.w,),
                  Icon(Icons.shopping_cart_outlined,size: 30,color: AppTheme.primary,),
                  SizedBox(width: 8.w,),
                ],
              )
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductSlider(items: product.images?.map((imageUrl) {
                    return Stack(
                      children: [
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(horizontal: 0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: CachedNetworkImage(imageUrl:
                              imageUrl,
                              fit: BoxFit.fill,
                              width: double.infinity,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Image.asset('assets/images/Group 18.png',
                            height: 50.h,width: 50.w,),
                        ),
                      ],
                    );
                  }).toList(),),
                  SizedBox(height: 5.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(product.title??'',
                          overflow:TextOverflow.ellipsis,
                          style:Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppTheme.blueD,
              
                        ),),
                      ),
                   Text('EGP ${product.price}', style: Theme
                    .of(context)
                    .textTheme
                     .titleMedium
                     ?.copyWith(
                      color: AppTheme.blueD,
                        ),
                       )
                    ],
                  ),
                  SizedBox(height: 10.h,),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                       // height: 36.h,
                        //width: 108.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: AppTheme.primary),
                        ),
                        child: Text('${product.sold} sold',style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppTheme.blueD,fontSize: 14),
                      ),
                      ),
                      Spacer(),
                      Image.asset('assets/images/VectorStar.png'),
                      SizedBox(width: 4.w,),
                      Text('${product.ratingsAverage} (${product.ratingsQuantity})',style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppTheme.blueD,fontSize: 14
                      ),),
                      Spacer(),
                      ProductCounter(
                          intCount: _quntity,
                          onIncurment: (value){_quntity=value;
                            _productCubit.getCounter();},
                          onDecurment: (value){_quntity=value;
                          _productCubit.getCounter();
                          }
                          ),
                    ],
                  ),
                  Text('Description',style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.blueD)
                  ),
                  ReadMoreText(
                    product.description??'',
              
                    trimLines: 2,
                    colorClickableText: Colors.black,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: 'Read More',
                    trimExpandedText: ' Read Less ',
                    style: TextStyle(fontSize: 14,color: Colors.black54),
                  ),
                  SizedBox(height: 10.h,),
                  Row(children: [
                    Column(
                      children: [
                        Text('Total price',style: TextStyle(fontSize: 18,
                        color: Colors.black54),
                        ),
                        SizedBox(height: 5.h,),
                        BlocBuilder<ProductCubit,ProductState>(builder:
                            (context, state) {
                               return Text('EGP${product.price!*_quntity}',style: Theme
                                  .of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                color: AppTheme.blueD,)
                              );
                            }
                        )
                      ],
                    )
                  ],)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
