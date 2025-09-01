import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class MyRoundButton extends StatelessWidget {
  final String text;
  final VoidCallback ontap;
  final bool isloading;

  const MyRoundButton({super.key,
    required this.text,
    required this.ontap,
    required this.isloading

  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: GestureDetector(
        onTap: ontap,
        child: Center(
          child: Container(
            height: 55,
            width: 280,
            decoration: BoxDecoration(
              color: Color(0xff1A237E),
                  borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3), // Shadow color
                  spreadRadius: 4, // How much the shadow spreads
                  blurRadius: 14, // Softness of the shadow
                  offset: Offset(4, 4), // Changes position of shadow (X, Y)
                ),
              ],
            ),
            child: Center(
              child:  isloading ?
              SpinKitFoldingCube(
                size: 24,
                duration: const Duration(seconds: 2),
                itemBuilder: (context,index){
                  final colors=[Colors.green,Colors.pink,Colors.purple];
                  final color=colors[index%colors.length];
                  return DecoratedBox(decoration: BoxDecoration(
                    color: color
                  ));
                },

              )   :  Text(text,
                style: TextStyle(color: Colors.white,
                    fontSize: 20,
                  fontWeight: FontWeight.bold
                ),

              ),
            ),
          ),
        ),
      ),
    );
  }
}
