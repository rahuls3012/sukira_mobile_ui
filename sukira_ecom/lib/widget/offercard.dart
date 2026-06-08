import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OfferCard extends StatelessWidget {
  final String couponCode;
  final String title;
  final String minOrder;

  const OfferCard({
    super.key,
    required this.couponCode,
    required this.title,
    required this.minOrder,
  });

  void copyCode(BuildContext context) {
    Clipboard.setData(
      ClipboardData(text: couponCode),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Coupon code copied"),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
    //  margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white)
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(.15),
        //     blurRadius: 10,
        //     offset: const Offset(0, 6),
        //   ),
        // ],
      ),
      child: Stack(
        children: [

          /// Background Icon
          Positioned(
            top: -10,
            right: 10,
            child: Icon(
              Icons.discount_rounded,
              size: 110,
              color: Colors.white.withOpacity(.07),
            ),
          ),

          /// Side Ticket Cuts
          Positioned(
            left: -18,
            top: 70,
            child: circleCut(),
          ),

          Positioned(
            right: -18,
            top: 70,
            child: circleCut(),
          ),

          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Coupon Box
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () => copyCode(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: Colors.white54,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.copy_rounded,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          couponCode,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                /// Title
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                   // height: 1,
                    fontWeight: FontWeight.w700,
                  ),
                ),

               // const SizedBox(height: 10),

                Divider(
                  color: Colors.white.withOpacity(.15),
                ),

                //const SizedBox(height: 18),

                /// Bottom Row
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [

                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.white.withOpacity(.7),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Min order value $minOrder",
                          style: TextStyle(
                            color:
                                Colors.white.withOpacity(.7),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),

                    
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget circleCut() {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
    );
  }
}