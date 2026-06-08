import 'package:flutter/material.dart';
import 'package:sukira_ecom/screens/productdetails.dart';
class Productcard extends StatelessWidget {
  final Map<String, dynamic> product;

  Productcard({
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
       onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetailsPage(Productid:product['id'] ,)));
                },
      child: Container(
        height: 320,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
      
            /// IMAGE
            Stack(
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xffEEF7FF),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(22),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(22),
                    ),
                    child: Image.asset(
                      product['images'],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
      
                /// FEATURED
                if (product['isFeatured'] == true)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color:const Color(0xff5BBDFE),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "Featured",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
      
                /// WISHLIST
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    height: 34,
                    width: 34,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      product['isWishlist']
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: Colors.pinkAccent,
                      size: 19,
                    ),
                  ),
                ),
              ],
            ),
      
            /// DETAILS
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
      
                  /// BRAND
                  Text(
                    product['brand'],
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
      
                  const SizedBox(height: 4),
      
                  /// NAME
                  Text(
                    product['name'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff1D2939),
                    ),
                  ),
      
                  const SizedBox(height: 6),
      
                  /// DESCRIPTION
                  // Text(
                  //   product['description'],
                  //   maxLines: 2,
                  //   overflow: TextOverflow.ellipsis,
                  //   style: TextStyle(
                  //     fontSize: 11,
                  //     color: Colors.grey.shade600,
                  //     height: 1.4,
                  //   ),
                  // ),
      
                  const SizedBox(height: 10),
      
                  /// RATING + SIZE
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffE3F5FF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Colors.orange,
                              size: 14,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              product['rating'].toString(),
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
      
                      const Spacer(),
      
                      Text(
                        product['size'],
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
      
                  const SizedBox(height: 12),
      
                  /// PRICE + CART
                  Row(
                    children: [
                      Text(
                        "₹${product['discountPrice']}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
      
                      const SizedBox(width: 6),
      
                      Text(
                        "₹${product['price']}",
                        style: TextStyle(
                          fontSize: 11,
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey.shade500,
                        ),
                      ),
      
                      const Spacer(),
      
                      Container(
                        height: 38,
                        width: 38,
                        decoration: BoxDecoration(
                          // gradient: const LinearGradient(
                          //   colors: [
                          //     Color(0xff67C6FF),
                          //     Color(0xff2196F3),
                          //   ],
                          // ),
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.add_shopping_cart_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}