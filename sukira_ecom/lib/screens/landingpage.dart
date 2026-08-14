import 'package:flutter/material.dart';
import 'package:sukira_ecom/screens/auth/loginpage.dart';
import 'package:sukira_ecom/widget/bottomnavigatiobar.dart';
class Landingpage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Scaffold(
    body: Stack(
      children: [
        Image.asset('assets/images/landingpage.png'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              MaterialButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)
                ),
                height: 40,
                minWidth: double.infinity,
                onPressed: (){
              
              Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> CustomBottomNav(),),(route)=>false);
              },
              color: Colors.black,
              child: Text("Get Started",style: TextStyle(color: Colors.white,fontFamily: 'poppins',fontWeight: FontWeight.w600),),
              ),
              SizedBox(height: 10,),
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginpage()));
                },
                child: RichText(text:TextSpan(
                  text: "Already with us? ",
                  style: TextStyle(
                    color: Colors.black
                  ),
                  children: [
                    TextSpan(
                      text: "Login",
                      style: TextStyle(color: Colors.blue.shade500,decoration: TextDecoration.underline)
                    )
                  ]
                ),
                
                ),
              )
             
            ],
          ),
        )
      ],
    ),
   );
  }
}