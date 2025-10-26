import 'package:commerce/core/resources/validators_auth.dart';
import 'package:commerce/core/widgets/custom_bottom.dart';
import 'package:commerce/core/widgets/defult_text_filed.dart';
import 'package:commerce/feature/auth/data/models/login_request.dart';
import 'package:commerce/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:commerce/feature/auth/presentation/screens/sgin_up.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/resources/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/home_screen.dart';
import '../cubit/auth_state.dart';
class LogIn extends StatefulWidget {
  static const routeName='log';
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  final _formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SafeArea(
        child: Scaffold(
          backgroundColor:AppTheme.primary,
            body:
          Container(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:EdgeInsets.symmetric(horizontal: 90,vertical: 91) ,
                    child: Image.asset('assets/images/Group 5.png')),
              Text('Welcome Back To Route',style:
              Theme.of(context).textTheme.titleLarge,),
              SizedBox(height: 5.h,),
                Text('Welcome Back To Route',style:
                Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 16,color: Colors.white70),),
              SizedBox(height: 16.h,),
              DefultTextFiled(
                 label: 'Email User',
                hintText: 'enter your email',
                controller: emailCtrl,
                validator:(value)=>ValidatorsAuth.email(value) ,
              ),
                SizedBox(height: 20.h,),
                DefultTextFiled(
                    hintText: 'enter your password',
                    label: 'Password',
                controller: passwordCtrl,
                isPassword: true,
                  validator: (value)=>ValidatorsAuth.password(value),
                ),
                SizedBox(height: 5.h,),
                Align(
                  alignment:AlignmentDirectional.centerEnd,
                  child: Text('Forgot password',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(

                      color: Colors.white70
                    ),),
                ),
                SizedBox(height: 20.h,),
                BlocListener<AuthCubit,AuthState>(
                  listener: (_, state) {
                    if(state is LoginLoading){
                      UiUtils.showLoading(context);
                    }else if(state is LoginScusses){
                      UiUtils.hideLoading(context);
                      Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
                    }else if(state is LoginError){
                      UiUtils.hideLoading(context);
                      UiUtils.showMessage(state.massege);
                    }
                  },                  child: CustomBottom(
                      label: 'LogIn', onPressed: (){
                     if(_formKey.currentState!.validate()){
                       BlocProvider.of<AuthCubit>(context).login(
                           LoginRequest(password: passwordCtrl.text, email: emailCtrl.text));
                     }
                  }
                  ),
                ),
                SizedBox(height: 20.h,),
                InkWell(
                  onTap: (){
                    Navigator.of(context).pushReplacementNamed(SignUp.routeName);
                  },
                  child: Text('   Don’t have an account? Create Account',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color:Colors.white70 ),),
                )
            ],),
          ),
        )
        ),
      ),
    );
  }
}
