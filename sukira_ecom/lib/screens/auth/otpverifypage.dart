import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sukira_ecom/screens/homepage.dart';

class Otpverifypage extends StatefulWidget {
  const Otpverifypage({super.key});

  @override
  State<Otpverifypage> createState() => _OtpverifypageState();
}

class _OtpverifypageState extends State<Otpverifypage> {

  TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF7FAFF),

      body: Stack(
        children: [

          /// BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset(
              'assets/images/bluebackground.png',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: SizedBox(
                height: size.height,

                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),

                  child: Column(
                    children: [

                      SizedBox(height: size.height * 0.1),

                      /// LOGO
                      Image.asset(
                        'assets/images/sukiratitle.png',
                        height: 65,
                      ),

                      const SizedBox(height: 40),

                      /// TITLE
                      const Text(
                        "OTP Verification",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E293B),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "Enter the verification code sent to your mobile number",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade600,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 45),

                      /// OTP FIELD
                      SizedBox(
                        width: size.width * 0.82,

                        child: PinCodeTextField(
                          controller: otpController,

                          appContext: context,

                          length: 4,

                          keyboardType: TextInputType.number,

                          animationType: AnimationType.fade,

                          cursorColor: const Color(0xFF5B9CFF),

                          autoDisposeControllers: false,

                          textStyle: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E293B),
                          ),

                          pinTheme: PinTheme(
                            shape: PinCodeFieldShape.box,

                            borderRadius: BorderRadius.circular(18),

                            fieldHeight: 68,
                            fieldWidth: 60,

                            activeFillColor: Colors.white,
                            inactiveFillColor: Colors.white,
                            selectedFillColor: Colors.white,

                            activeColor: const Color(0xFF5B9CFF),
                            inactiveColor: const Color(0xFFD6E4FF),
                            selectedColor: const Color(0xFF5B9CFF),
                          ),

                          enableActiveFill: true,

                          onChanged: (value) {},
                        ),
                      ),

                      const SizedBox(height: 28),

                      /// RESEND TEXT
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Text(
                            "Didn't receive code? ",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 15,
                            ),
                          ),

                          GestureDetector(
                            onTap: () {},

                            child: const Text(
                              "Resend",
                              style: TextStyle(
                                color: Color(0xFF5B9CFF),
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ],
                      ),

                     // const Spacer(),
                        SizedBox(height: 100,),
                      /// VERIFY BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 58,

                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>MyHomePage(title: 'home')));
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,

                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),

                          child: const Text(
                            "Verify OTP",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}