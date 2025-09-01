import 'package:another_flushbar/flushbar.dart';
import 'package:another_flushbar/flushbar_route.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';


class MySnackBar
{
  void ShowSnackbarSuccess(BuildContext context,String text)
  {
    Flushbar(
      message: text,
      duration: Duration(seconds: 3),
      margin: EdgeInsets.fromLTRB(8, kToolbarHeight+8, 8, 0),
      flushbarPosition: FlushbarPosition.TOP,
      borderRadius: BorderRadius.circular(16),
      icon: Icon(FontAwesome.circle_check_solid,size: 20,color: Colors.white,),
      //backgroundColor: Colors.green,
      backgroundGradient: LinearGradient(
          colors: [Colors.lightGreen,Colors.greenAccent]
      ),
      boxShadows: [
        BoxShadow(
          color: Colors.green,
          offset: Offset(2,2),
          blurRadius: 12,

        )
      ],
      barBlur: 3,

    ).show(context);



  }

  void ShowSnackbarError(BuildContext context,String text)
  {
    Flushbar(
      message: text,
      duration: Duration(seconds: 3),
      margin: EdgeInsets.fromLTRB(8, kToolbarHeight+8, 8, 0),
      flushbarPosition: FlushbarPosition.TOP,
      borderRadius: BorderRadius.circular(16),
      icon: Icon(FontAwesome.circle_exclamation_solid,size: 20,color: Colors.white,),
      //backgroundColor: Colors.green,
      backgroundGradient: LinearGradient(
          colors: [Colors.redAccent,Colors.orange]
      ),
      boxShadows: [
        BoxShadow(
          color: Colors.red,
          offset: Offset(2,2),
          blurRadius: 12,

        )
      ],
      barBlur: 3,

    ).show(context);



  }



}