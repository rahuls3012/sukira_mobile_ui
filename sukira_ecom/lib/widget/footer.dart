import 'package:flutter/material.dart';

class SukiraFooter extends StatelessWidget {
  const SukiraFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Color(0xff0B0B0F),
       
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// LOGO + DESCRIPTION
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// LOGO
             Image.asset('assets/images/sukiralogo.png',height: 50,),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "SUKIRA",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontFamily: 'poppins',
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Beauty crafted with science & nature.\nPremium skincare and haircare products.",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          /// SUBSCRIBE
          // Container(
          //   padding: const EdgeInsets.symmetric(
          //     horizontal: 18,
          //     vertical: 8,
          //   ),
          //   decoration: BoxDecoration(
          //     color: Colors.white.withOpacity(.06),
          //     borderRadius: BorderRadius.circular(18),
          //     border: Border.all(
          //       color: Colors.white.withOpacity(.05),
          //     ),
          //   ),
          //   child: Row(
          //     children: [

          //       const Expanded(
          //         child: TextField(
          //           style: TextStyle(color: Colors.white),
          //           decoration: InputDecoration(
          //             hintText: "Enter your email",
          //             hintStyle:
          //                 TextStyle(color: Colors.white54),
          //             border: InputBorder.none,
          //           ),
          //         ),
          //       ),

          //       Container(
          //         width: 48,
          //         height: 48,
          //         decoration: BoxDecoration(
          //           color: const Color(0xff2F6BFF),
          //           borderRadius:
          //               BorderRadius.circular(14),
          //         ),
          //         child: const Icon(
          //           Icons.arrow_forward_rounded,
          //           color: Colors.white,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),

          // const SizedBox(height: 30),

          /// FEATURES
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: const [

              FooterFeature(
                icon: Icons.local_shipping_outlined,
                title: "Free Shipping",
                subtitle: "Above ₹499",
              ),

              FooterFeature(
                icon: Icons.verified_outlined,
                title: "100% Original",
                subtitle: "Authentic Products",
              ),

              FooterFeature(
                icon: Icons.lock_outline_rounded,
                title: "Secure",
                subtitle: "Safe Payments",
              ),
            ],
          ),

          const SizedBox(height: 30),

          Divider(
            color: Colors.white.withOpacity(.08),
          ),

          const SizedBox(height: 24),

          /// LINKS
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [

              footerSection(
                title: "SHOP",
                items: [
                  "All Products",
                  "New Arrivals",
                  "Best Sellers",
                  "Offers",
                ],
              ),

              footerSection(
                title: "SUPPORT",
                items: [
                  "FAQs",
                  "Track Order",
                  "Returns",
                  "Contact Us",
                ],
              ),

              footerSection(
                title: "ABOUT",
                items: [
                  "Our Story",
                  "Privacy Policy",
                  "Terms",
                ],
              ),
            ],
          ),

          const SizedBox(height: 30),

          Divider(
            color: Colors.white.withOpacity(.08),
          ),

          const SizedBox(height: 20),

          /// SOCIAL + COPYRIGHT
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [

              Row(
                children: [

                  social(Icons.facebook),
                  social(Icons.camera_alt_outlined),
                  social(Icons.play_arrow_rounded),
                ],
              ),

              const Text(
                "© 2026 SUKIRA",
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget footerSection({
    required String title,
    required List<String> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(height: 14),

        ...items.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              e,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget social(IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        icon,
        color: Colors.white,
        size: 20,
      ),
    );
  }
}

class FooterFeature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FooterFeature({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Icon(
          icon,
          color: const Color(0xff2F6BFF),
          size: 28,
        ),

        const SizedBox(height: 8),

        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}