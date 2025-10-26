import 'package:carousel_slider/carousel_slider.dart';
import 'package:commerce/core/di/service_locator.dart';
import 'package:commerce/core/error/failure.dart';
import 'package:commerce/feature/home/presentation/cubit/home_cubit.dart';
import 'package:commerce/feature/home/presentation/cubit/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/resources/app_theme.dart';
import 'category_detalis.dart';
import 'home_appliance.dart';

class HomeDetails extends StatefulWidget {
  const HomeDetails({super.key});

  @override
  State<HomeDetails> createState() => _HomeDetailsState();
}

class _HomeDetailsState extends State<HomeDetails> {
  late final HomeCubit _homeCubit;
  @override
  void initState() {
    super.initState();
_homeCubit=serviceLocator.get<HomeCubit>();
  }
  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      'assets/images/b1.jpg',
      'assets/images/b2.jpg',
      'assets/images/b3.jpg',
    ];

    TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          'assets/images/Group 5.png',
          height: 22.h,
          width: 66.w,
          color: AppTheme.primary,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 10,right: 10,top: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller,
                      textInputAction: TextInputAction.search,
                      style: const TextStyle(color: Colors.black54),
                      decoration: InputDecoration(
                        hintText: 'what do you search for?',
                        prefixIcon: IconButton(
                          onPressed: () {},
                          icon:  const Icon(Icons.search, color: AppTheme.primary),
                        ),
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
              CarouselSlider(
                items: images.map((imageUrl) {
                  return Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(horizontal: 0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(5),
                      child: Image.asset(
                        imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: 200.h,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 3),
                  enlargeCenterPage: false,
                  viewportFraction: 1.0,
                  enableInfiniteScroll: true,
                ),
              ),
              SizedBox(height: 10.h,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Categories',style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.blueD,fontWeight: FontWeight.w500
                  ),),
                  const Text('view all',style: TextStyle(color: AppTheme.blueD),)
                ],
              ),
               const
               SizedBox(height: 20,),
              SizedBox(
                height: 290.h,
                child: BlocProvider(
                  create: (_) =>_homeCubit ,
                  child: BlocBuilder<HomeCubit,HomeState>(builder: (context, state) {
                    if(state is HomeLoading){
                      return const Center(child: CircularProgressIndicator(),);
                    }else if (state is HomeError){
                      return Center(child: Text('Someting worng'),) ;
                    }else if(state is HomeSucsses){
                   return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10
                      ),
                      itemBuilder: (context, index) =>
                          CategoryDetalis(
                            categoryEntity: state.categoris[index],
                          ),
                      itemCount: state.categoris.length,
                      scrollDirection: Axis.horizontal,
                   );
                        }else{
                      return const SizedBox();
                    }
                    }
                    )
  )
                  ),


              SizedBox(height: 20,),
              Text('Home Appliance',style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.blueD,fontWeight: FontWeight.w500)),
              SizedBox(height: 20,),
              HomeAppliance(),
              SizedBox(height: 20,),
            ],
  )
  )
          ),
        );
  }
}
