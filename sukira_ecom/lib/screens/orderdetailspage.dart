import 'package:flutter/material.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          "Order Details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ORDER STATUS CARD
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "#SKR1024",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Placed on 12 May 2026",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(.12),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          "Delivered",
                          style: TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: orderInfoTile(
                          Icons.shopping_bag_outlined,
                          "3 Items",
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: orderInfoTile(Icons.payments_outlined, "₹2,450"),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// DELIVERY ADDRESS
            sectionCard(
              title: "Delivery Address",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Rahul S",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "12, Sukira Street, Chennai, Tamil Nadu,India  600001",
                    style: TextStyle(height: 1.5, color: Colors.black87),
                  ),
                  SizedBox(height: 8),
                  Text("+91 9876543210", style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// TRACKING
            sectionCard(
              title: "Order Tracking",
              child: Column(
                children: [
                  trackingTile("Order Placed", "12 May 2026 • 09:00 AM", true,Icon( Icons.inventory_2_outlined,color: Colors.white,)),
                  trackingTile("Processing", "12 May 2026 • 11:00 AM", true,Icon( Icons.access_time_outlined,color: Colors.white,)),
                  trackingTile("Shipped", "13 May 2026 • 08:00 AM", true,Icon( Icons.local_shipping_outlined,color: Colors.white,),isShipping: true),
                  trackingTile("Delivered", "14 May 2026 • 02:30 PM", false,Icon( Icons.location_on_outlined,color: Colors.white,)),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// PRODUCTS
            sectionCard(
              title: "Ordered Items",
              child: Column(
                children: [
                  productTile(
                    image:
                        "https://images.unsplash.com/photo-1620916566398-39f1143ab7be",
                    title: "Vitamin C Glow Serum",
                    subtitle: "Skin Care",
                    qty: "1",
                    price: "₹899",
                  ),
                  const Divider(height: 28),
                  productTile(
                    image:
                        "https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9",
                    title: "Hydrating Face Wash",
                    subtitle: "Face Care",
                    qty: "1",
                    price: "₹699",
                  ),
                  const Divider(height: 28),
                  productTile(
                    image:
                        "https://images.unsplash.com/photo-1596462502278-27bfdc403348",
                    title: "Lip Tint",
                    subtitle: "Beauty",
                    qty: "1",
                    price: "₹499",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            /// PAYMENT SUMMARY
            sectionCard(
              title: "Payment Summary",
              child: Column(
                children: [
                  paymentRow("Subtotal", "₹2,097"),
                  paymentRow("Shipping", "₹99"),
                  paymentRow("Discount", "-₹200"),
                  const Divider(height: 28),
                  paymentRow("Total", "₹1,996", isBold: true),
                ],
              ),
            ),

            const SizedBox(height: 25),

            /// BUTTONS
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Colors.black, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Invoice",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Reorder",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget orderInfoTile(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xffF6F7FB),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(icon, color:  Colors.black),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget sectionCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }

  Widget trackingTile(String title, String subtitle, bool showLine,Widget icon,{bool isShipping=false}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
               padding: EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Color(0xff2563EB),
                  shape: BoxShape.circle,
                ),
                child: icon,
              ),
              if (showLine)
                Expanded(
                  child: Container(width: 2, color: const Color(0xff2563EB)),
                ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style:  TextStyle(
                      decoration: isShipping?TextDecoration.underline:TextDecoration.none,
                      fontWeight: FontWeight.w700,
                      color: isShipping?Colors.blue:Colors.black,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(subtitle, style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget productTile({
    required String image,
    required String title,
    required String subtitle,
    required String qty,
    required String price,
  }) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Image.network(image, width: 75, height: 75, fit: BoxFit.cover),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 6),
              Text(subtitle, style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 8),
              Text(
                "Qty: $qty",
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        Text(
          price,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }

  Widget paymentRow(String title, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
