import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

class MyTextformField extends StatelessWidget {

  final String hintText;
  final TextEditingController Controller;
  final IconData ? PreIcon ;
   final bool obscure ;

  const MyTextformField({super.key,
    required this.PreIcon,
    required this.hintText,
    required this.Controller,
    this.obscure=false,


  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20,top: 3,bottom: 6,right: 10),
      child: Card(
        elevation: 9,
        color:Colors.transparent,
        child: TextFormField(
          controller: Controller,
          obscureText: obscure,
          decoration: InputDecoration(


            hintText: hintText,
                hintStyle:TextStyle(
              color: Colors.grey,
                  fontFamily: "Poppins",
          ) ,

              prefixIcon: PreIcon != null ? Icon(PreIcon) : null,
            prefixIconColor: Color(0xff1A237E),

            //when not foucus
            enabledBorder: OutlineInputBorder(
                borderSide:const BorderSide(
                    color: Colors.black12,
                    width: 2
                ),
                borderRadius: BorderRadius.circular(19)

            ),

            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: Colors.black12,
                    width: 2
                ),
                borderRadius: BorderRadius.circular(19)
            ),
            fillColor: Colors.white,
            filled: true






          ),
          style: TextStyle(
            color: Colors.grey,
            fontFamily: "Poppins",
          ),


        ),
      ),
    );
  }
}
