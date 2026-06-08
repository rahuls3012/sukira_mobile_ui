import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sukira_ecom/constants/products.dart';
import 'package:sukira_ecom/widget/productcard.dart';

class Wishlist extends StatefulWidget {
  @override
  State<Wishlist> createState() => _WishlistState();
}

class _WishlistState extends State<Wishlist> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        title: Text("wishlist",style: TextStyle(fontFamily: 'poppins',fontWeight: FontWeight.w600),),),
      body:GridView.builder(
        itemCount: products.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 0.55,), 
      itemBuilder: (context,index){
        
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Productcard(product: products[index]),
        );
      }) ,
    );
  }
}