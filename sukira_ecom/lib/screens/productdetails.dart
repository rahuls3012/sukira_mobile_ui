import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sukira_ecom/constants/products.dart';
import 'package:sukira_ecom/screens/cartscreen.dart';
import 'package:sukira_ecom/widget/bestsellersection.dart';
import 'package:sukira_ecom/widget/footer.dart';
import 'package:sukira_ecom/widget/offercard.dart';

class ProductDetailsPage extends StatefulWidget {
  int Productid;
  ProductDetailsPage({super.key, required this.Productid});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  Map<String, dynamic> data = {};

  int selectedSize = 0;
  int quantity=1;

  final List<String> sizes = ["100ml", "250ml", "500ml"];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    data = products.firstWhere((e) => e['id'] == widget.Productid);
  }

  List<Map<String, dynamic>> offers = [
    {
      "code": "ATC5",
      "title": "Get Additional 5% Off on\norders above ₹499/-",
      "minOrder": "₹499",
    },
    {
      "code": "SAVE10",
      "title": "Flat 10% Off on\norders above ₹999/-",
      "minOrder": "₹999",
    },
    {
      "code": "NEWUSER",
      "title": "Extra ₹150 Off for\nnew users",
      "minOrder": "₹799",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Image.asset('assets/images/sukiratitle.png', height: 40),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset("assets/icons/bag-2.svg"),
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF7F7F7),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(color: Colors.white),

        child: Row(
          children: [
           

          

           Expanded(
     
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: const Color(0xffF5F5F7),
          border: Border.all(color: Colors.grey)
        ),
        child: Row(
          children: [

            GestureDetector(
              onTap: () {
                if(quantity>1){
                  setState(() {
                    quantity--;
                  });
                }
              },
              child: qtyButton(Icons.remove)),

            Expanded(
              child: Container(
                width: 30,
                padding: EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  border: Border.symmetric(vertical:BorderSide(color: Colors.grey))
                ),
                alignment: Alignment.center,
                child: Text(
                  quantity.toString(),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            GestureDetector(
               onTap: () {
                if(quantity<10){
                  setState(() {
                    quantity++;
                  });
                }
              },
              child: qtyButton(Icons.add)),
          ],
        ),
      ),
    ),
      const SizedBox(width: 14),
     Expanded(
              child: GestureDetector(
                onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>CartScreen())),
                child: Container(
                  height: 56,
                
                  decoration: BoxDecoration(
                    color:  Colors.black,
                    border: Border.all(color: Colors.black),
                
                    borderRadius: BorderRadius.circular(16),
                  ),
                
                  child: const Center(
                    child: Text(
                      "Add to Cart",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              /// Top Section
              Container(
                height: 400,
                width: double.infinity,
                decoration: const BoxDecoration(color: Color(0xFFEFEFEF)),

                child: Image.asset(data['images'], fit: BoxFit.cover),
              ),

              /// Product Details
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: const BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Category
                    Text(
                      data['category'],
                      style: TextStyle(
                        color: Colors.grey,
                        fontFamily: 'Poppins',
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// Title
                    Text(
                      data['name'],
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),

                    const SizedBox(height: 14),

                    /// Rating
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 22),

                        const SizedBox(width: 6),

                        Text(
                          data['rating'].toString(),
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),

                        const SizedBox(width: 6),

                        Text(
                          "(2.4k Reviews)",
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// Price
                    Row(
                      children: [
                        Text(
                         '₹${ data['discountPrice'].toString()}',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Text(
                          data['price'].toString(),
                          style: TextStyle(
                            fontSize: 18,
                            decoration: TextDecoration.lineThrough,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 26),

                    /// Sizes
                    const Text(
                      "Select Size",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        fontFamily: 'Poppins',
                      ),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: List.generate(sizes.length, (index) {
                        final isSelected = selectedSize == index;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedSize = index;
                            });
                          },

                          child: Container(
                            margin: const EdgeInsets.only(right: 12),

                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),

                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.black
                                  : Colors.transparent,

                              borderRadius: BorderRadius.circular(14),

                              border: Border.all(color: Colors.grey),
                            ),

                            child: Text(
                              sizes[index],

                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.grey,

                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 30),

                    /// Description
                    const Text(
                      "Description",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        fontFamily: 'Poppins',
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      data['description'],

                      style: TextStyle(
                        height: 1.7,
                        fontFamily: 'Poppins',
                        color: Colors.grey.shade700,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 26),

                    /// Benefits
                    Text(
                      "Benefits",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        fontFamily: 'Poppins',
                      ),
                    ),

                    const SizedBox(height: 16),
                    ...List.generate(data['benefits'].length, (index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Icon(Icons.check_circle, color: Colors.black),

                            SizedBox(width: 10),

                            Text(data['benefits'][index]),
                          ],
                        ),
                      );
                    }),

                    SizedBox(height: 20),
                    Text(
                      "%Offers (${offers.length})",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: 'poppins',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 20),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: List.generate(offers.length, (index) {
                          final offer = offers[index];

                          return Padding(
                            padding: const EdgeInsets.only(right: 14),
                            child: OfferCard(
                              couponCode: offer['code'],
                              title: offer['title'],
                              minOrder: offer['minOrder'],
                            ),
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: 20,),
                    BestSellerSection(),
                    
                    const SizedBox(height: 40),
                  ],
                ),
              ),
              //SizedBox(height: 30,),
                    SukiraFooter(),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget qtyButton(IconData icon) {

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14),
     // width: 46,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.symmetric(
          
          // vertical: BorderSide(
          //   color: Colors.grey.shade300,
          // ),
        ),
      ),
      child: Icon(icon),
    );
  }
}
