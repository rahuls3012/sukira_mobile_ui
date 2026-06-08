
import 'package:flutter/material.dart';
import 'package:sukira_ecom/widget/bestsellersection.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  final List<Map<String, dynamic>> cartItems = [
    {
      "image":'assets/images/biotinGums.png',
      "title": "Vitamin B5 10% Moisturizer",
      "oldPrice": "₹698.00",
      "price": "₹628.00",
      "discount": "(10% OFF)",
      "size": "50g",
      "qty": 2,
    },
    {
      "image":
          'assets/images/blemish.png',
      "title": "Salicylic Acid +\nLHA 2% Cleanser",
      "oldPrice": "₹2,093.00",
      "price": "₹1,883.00",
      "discount": "(10% OFF)",
      "size": "100ml",
      "qty": 7,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F7),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Cart",
          style: TextStyle(color: Colors.black),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.separated(
              shrinkWrap: true,
              physics:NeverScrollableScrollPhysics() ,
              padding: const EdgeInsets.all(16),
              itemCount: cartItems.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: 18),
              itemBuilder: (context, index) {
            
                final item = cartItems[index];
            
                return CartCard(item: item);
              },
            ),
            SizedBox(height: 20,),
            BestSellerSection(),
            SizedBox(height: 400,)
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton:CartFAB() ,
    );
   
  }
}
Widget CartFAB(){
  return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          /// SAVED BANNER
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xff17B394),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: const Text(
              "₹65.00 Saved so far!",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(height: 16),

          /// TOTAL
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.center,
            children: [

              const Icon(
                Icons.receipt_long_rounded,
                size: 26,
              ),

              const SizedBox(width: 10),

              const Expanded(
                child: Text(
                  "Estimated Total",
                  style: TextStyle(
                    fontSize: 16,
                    fontFamily: 'poppins',
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.end,
                children: [

                  Row(
                    children: [
                      Text(
                        "₹648.00",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade400,
                          decoration:
                              TextDecoration.lineThrough,
                              decorationColor: Colors.grey
                              
                        ),
                      ),
                     // Spacer(),
                     SizedBox(width: 5,),
                      Text(
                    "₹583.00",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                    ],
                  ),

                   

                  const Text(
                    "(10% OFF)",
                    style: TextStyle(
                      color: Colors.green,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// TERMS
          Row(
            crossAxisAlignment:
                CrossAxisAlignment.center,
            children: [

              Checkbox(
                value: true,
                activeColor: Colors.blue,
                materialTapTargetSize:
                    MaterialTapTargetSize.shrinkWrap,
                onChanged: (v) {},
              ),

              Expanded(
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                    ),
                    children: [

                      TextSpan(
                        text: "I agree to the ",
                      ),

                      TextSpan(
                        text: "T&C",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration:
                              TextDecoration.underline,
                        ),
                      ),

                      TextSpan(
                        text: " & ",
                      ),

                      TextSpan(
                        text: "Privacy Notice",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration:
                              TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          /// CHECKOUT BUTTON
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(18),
            ),

            child: Row(
              children: [

                /// TEXT
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: const [

                      Text(
                        "Checkout",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        "Combine MCash in Next Step",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                /// PAYMENT ICONS
                Row(
                  children: [

                    paymentCircle(
                      text: "Pay",
                      color: Colors.white,
                      textColor: Colors.blue,
                    ),

                    Transform.translate(
                      offset: const Offset(-10, 0),
                      child: paymentCircle(
                        text: "Pe",
                        color: Color(0xffEEE5FF),
                        textColor: Colors.deepPurple,
                      ),
                    ),

                    Transform.translate(
                      offset: const Offset(-20, 0),
                      child: paymentCircle(
                        text: "G",
                        color: Color(0xffE7F8EA),
                        textColor: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Text(
          //   "Powered by GoKwik",
          //   style: TextStyle(
          //     color: Colors.grey.shade500,
          //     fontSize: 12,
          //   ),
          // ),
        ],
      ),
    );
}
  Widget paymentCircle({
    required String text,
    required Color color,
    required Color textColor,
  }) {

    return Container(
      width: 42,
      height: 42,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

class CartCard extends StatelessWidget {
  final Map<String, dynamic> item;

  const CartCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// PRODUCT IMAGE
          SizedBox(
            width: 95,
            height: 115,
         
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                item['image'],
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 14),

          /// DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                /// TITLE + PRICE
                Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title'],
                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.2,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 10,),
                          Container(
                            //width: 80,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.grey.shade400,
                              ),
                            ),
                            child:Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(item['size']),
                                Icon(Icons.arrow_drop_down_sharp)
                              ],
                            )
                          ),

                        ],
                      ),
                    ),

                    Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.end,
                      children: [

                        Text(
                          item['oldPrice'],
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade400,
                            decoration:
                                TextDecoration.lineThrough,
                                decorationColor: Colors.grey
                          ),
                        ),

                        Text(
                          item['price'],
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        Text(
                          item['discount'],
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.green,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                /// SIZE + QUANTITY
                Row(
  children: [

    /// SIZE
    
     Expanded(child: SizedBox(width: 8)),
InkWell(
      onTap: () {},
      child: const Icon(
        Icons.delete_outline,
        size: 22,
      ),
    ),
    const SizedBox(width: 8),
    /// QUANTITY
    Container(
      height: 38,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xffF5F5F7),
      ),
      child: Row(
        children: [
    
          qtyButton(Icons.remove),
    
          Container(
            width: 30,
            alignment: Alignment.center,
            child: Text(
              item['qty'].toString(),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
    
          qtyButton(Icons.add),
        ],
      ),
    ),

    

    // //DELETE
    
  ],
)
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget qtyButton(IconData icon) {

    return Container(
      width: 46,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.symmetric(
          // vertical: BorderSide(
          //   color: Colors.grey.shade300,
          // ),
        ),
      ),
      child: Icon(icon,size: 12,),
    );
  }
}