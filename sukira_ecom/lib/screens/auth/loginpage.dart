import 'package:flutter/material.dart';
import 'package:sukira_ecom/screens/auth/otpverifypage.dart';
import 'package:sukira_ecom/widget/inputfield.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  bool signin = false;

  TextEditingController mobileCtrl = TextEditingController();
  TextEditingController namctrl = TextEditingController();
  TextEditingController mailctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFFF7FAFF),

      body: Stack(
        children: [
          Image.asset('assets/images/bluebackground.png'),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
          
              child: SingleChildScrollView(
                child: Column(
                  children: [
                if(!signin)  SizedBox(height: size.height * 0.12),
                
                    /// LOGO
                    Image.asset('assets/images/sukiratitle.png', height: 65),
                
                    const SizedBox(height: 35),
                
                    /// TITLE
                     Text(
                     signin?"Sign Up" :"Welcome Back",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'poppins',
                        color: Color(0xFF1E293B),
                      ),
                    ),
                
                    const SizedBox(height: 10),
                
                    Text(
                     signin? "Register to  shop our":"Login to continue shopping your",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontFamily: 'poppins',
                        fontSize: 15,
                      ),
                    ),
                
                    Text(
                      "favorite beauty products",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontFamily: 'poppins',
                        fontSize: 15,
                      ),
                    ),
                
                    const SizedBox(height: 45),
                
                    /// LOGIN CARD
                    Container(
                      width: double.infinity,
                
                      padding: const EdgeInsets.all(22),
                
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.92),
                
                        borderRadius: BorderRadius.circular(28),
                
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.04),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
              if(signin)    form(controller: namctrl, title: "name", hint: "Enter your name", icon: Icons.abc_outlined, label: "Name"),
               if(signin)      form(controller: mailctrl, title: '', hint: 'Enter you mail address', icon: Icons.mail_outline, label: "Mail ID"),
                         form(controller: mobileCtrl, title: 'title', hint: 'Entery your mobile number', icon: Icons.phone_android_outlined, label: "Mobile Number"),
                
                          /// BUTTON
                          SizedBox(
                            width: double.infinity,
                            height: 58,
                
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Otpverifypage(),
                                  ),
                                );
                              },
                
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                
                                elevation: 0,
                
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'poppins',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                         // const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Dont have account?'),
                             TextButton(onPressed: (){
                              setState(() {
                                signin=!signin;
                              });
                             }, child: Text(signin?"LogIn":"SignIn"))
                            ],
                          ),
                       //   const SizedBox(height: 18),
                    
                
                          /// OR TEXT
                        ],
                      ),
                    ),
                SizedBox(height: 40,),
                  //  const Spacer(),
                
                    /// BOTTOM TEXT
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                
                      child: Text(
                        "By continuing you agree to our Terms & Conditions",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                          fontFamily: 'poppins',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget form({
   required TextEditingController controller,
   required String title,
   required String hint,
   required IconData icon,
   required String label
  }
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontFamily: 'poppins',
            fontSize: 15,
            color: Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: 12,),
        inputfield(controller: controller, title: title, hint: hint,icon: icon),
        SizedBox(height: 28,)
      ],
    );
  }
}
