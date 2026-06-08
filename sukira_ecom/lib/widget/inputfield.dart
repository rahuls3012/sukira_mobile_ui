import 'package:flutter/material.dart';

Widget inputfield(
  {
    required TextEditingController controller,
    required String title,
    IconData? icon,
    required String hint
  }
){
  return TextFormField(
                          controller: controller,
                          keyboardType: TextInputType.phone,

                          decoration: InputDecoration(
                            hintText: hint,

                            hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                              fontFamily: 'poppins',
                            ),

                            prefixIcon:  Icon(
                             icon,
                              color: Color(0xFF5B9CFF),
                            ),

                            filled: true,
                            fillColor: Colors.white,

                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 18,
                              horizontal: 16,
                            ),

                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),

                              borderSide: const BorderSide(
                                color: Color(0xFFD6E4FF),
                              ),
                            ),

                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(18),

                              borderSide: const BorderSide(
                                color: Color(0xFF5B9CFF),
                                width: 1.5,
                              ),
                            ),
                          ),
                        );


}