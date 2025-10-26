import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class UiUtils{
  static void showLoading(BuildContext context)=>
      showDialog(context: context,
          barrierDismissible: false,
          builder: (_)=>PopScope(
            canPop: false,
              child:AlertDialog(
                content: SizedBox(
                  height: MediaQuery.sizeOf(context).height*0.2,
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Center(
                      child: CircularProgressIndicator(),
                    )

                  ],),
                ),
              )
          ));
  static void hideLoading(BuildContext context)=>Navigator.pop(context);
  static void showMessage(String message)=>Fluttertoast.showToast(
    msg: message,
  toastLength: Toast.LENGTH_LONG,
    backgroundColor: Colors.red
  );


}