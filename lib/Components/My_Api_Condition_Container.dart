import 'package:flutter/material.dart';

class MySmallContainer extends StatelessWidget {
  final String myimagepath;
  final String Name;

  const MySmallContainer({super.key,
    required this.myimagepath,
    required this.Name

  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 7,vertical: 2),
      child: Container(
        height: 60,
        width: 230,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
            color: Colors.white ,

            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.4),
                  spreadRadius: 2,
                  blurRadius: 15,
                  offset: Offset(0,5)
              ),
              BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 7,
                  offset: Offset(-3,3)
              ),
              BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  spreadRadius: 1,
                  blurRadius: 7,
                  offset: Offset(3,3)
              ),


            ]


        ),

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.network(
                "https:$myimagepath",
              ),
              SizedBox(width: 5,),
              Expanded(
                child: Center(
                  child: Text(Name,
                  style: TextStyle(color:  Color(0xff1A237E) ,fontWeight: FontWeight.bold),
                  ),
                ),
              )
            ],
          ),
        ),

      ),
    );
  }
}
