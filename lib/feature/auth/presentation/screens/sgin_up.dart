import 'package:commerce/core/resources/validators_auth.dart';
import 'package:commerce/core/utils/ui_utils.dart';
import 'package:commerce/core/widgets/custom_bottom.dart';
import 'package:commerce/core/widgets/defult_text_filed.dart';
import 'package:commerce/core/widgets/home_screen.dart';
import 'package:commerce/feature/auth/data/models/signup_request.dart';
import 'package:commerce/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:commerce/feature/auth/presentation/cubit/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/resources/app_theme.dart';

class SignUp extends StatefulWidget {
  static const routeName='sgin';
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {

    return Form(
      key: _formKey,
      child: Scaffold(
        backgroundColor: AppTheme.primary,
      body: Container(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
          Padding(
              padding:EdgeInsets.symmetric(horizontal: 90,vertical: 80) ,
              child: Image.asset('assets/images/Group 5.png')),
          Text('Welcome Back To Route',style:
          Theme.of(context).textTheme.titleLarge,),
          SizedBox(height: 5.h,),
          Text('Welcome Back To Route',style:
          Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: 16,color: Colors.white70),),
          SizedBox(height: 16.h,),
          DefultTextFiled(
              hintText: 'enter your full name',
              label: 'Full Name',
          controller: nameCtrl,),
          SizedBox(height: 16.h,),
          DefultTextFiled(
              hintText: 'enter your mobile no',
              label: 'Mobile Nomber',
          controller: phoneCtrl,),
          SizedBox(height: 16.h,),
          DefultTextFiled(
              hintText: 'enter your email',
              label: 'E-mail',
          controller: emailCtrl,
          validator: (value)=>ValidatorsAuth.email(value),
          ),

          SizedBox(height: 16.h,),
          DefultTextFiled(
              hintText: 'enter your password ',
              label: 'Password',isPassword: true,
          controller: passwordCtrl,
          validator: (value)=>ValidatorsAuth.password(value),),
          SizedBox(height: 30.h,),
          BlocListener<AuthCubit,AuthState>(
            listener: (_, state) {
              if(state is RegisterLoading){
                UiUtils.showLoading(context);
              }else if(state is RegisterScusses){
                UiUtils.hideLoading(context);
                Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
              }else if(state is RegisterError){
                UiUtils.hideLoading(context);
                UiUtils.showMessage(state.massege);
              }
            },
            child: CustomBottom(
                label: 'Sgin Up',
                onPressed: (){
                 if(_formKey.currentState!.validate()){
                   BlocProvider.of<AuthCubit>(context).register(
                       SignupRequest(name: nameCtrl.text,
                           email: emailCtrl.text,
                           password: passwordCtrl.text,
                           phone: phoneCtrl.text));
                 }
                }),
          )


                ],
          ),
        ),
      ),

      ),
    );
  }
  @override
  void dispose() {
    // TODO: implement dispose
    final emailCtrl = TextEditingController();
    final passwordCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    super.dispose();
  }
}
