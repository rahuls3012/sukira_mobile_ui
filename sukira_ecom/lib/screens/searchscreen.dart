import 'package:flutter/material.dart';
import 'package:sukira_ecom/constants/appcolors.dart';
import 'package:sukira_ecom/constants/products.dart';
import 'package:sukira_ecom/widget/productcard.dart';

class Searchscreen extends StatefulWidget {
  @override
  _SearchscreenState createState() => _SearchscreenState();
}

class _SearchscreenState extends State<Searchscreen> {
  TextEditingController tc=TextEditingController();
  int selectedIndex=0;
  List<String>category=[
    "All",
    "Skin care",
    "Hair care",
    "Face care",
    "Serum",
    "Face wash"
  ];
  List<Map<String,dynamic>> productlist=[];
  @override
  void initState(){
    super.initState();
    productlist=products;
  }
  void onchanged(String query){
    final  result=products.where(
      (product){
          final name =
          product['name'].toString().toLowerCase();

      final brand =
          product['brand'].toString().toLowerCase();

      final category =
          product['category'].toString().toLowerCase();
          final subcategory=product['subCategory'].toString().toLowerCase();
      final input=query.toLowerCase();
  return name.contains(input)||brand.contains(input)||category.contains(input)||subcategory.contains(input);
      }
     
      
      ).toList();
      setState(() {
        productlist=result;
      });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Image.asset('assets/images/sukiratitle.png', height: 40),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag ,
          child: Column(
            
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20,),
              TextField(
                controller: tc,
               onChanged: onchanged,
                decoration: InputDecoration(
                  fillColor: AppColors.lightBlue.withOpacity(0.2),
                  filled: true,
                  hintText: "Search for products",
                  hintStyle: TextStyle(color: Colors.grey),
                  prefixIcon: Icon(Icons.search,color: Colors.grey,),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: categorchips(category),
              ),
              
              Text("Recommended for you",style: TextStyle(fontFamily: 'Poppins',fontSize: 20,fontWeight: FontWeight.w600),),
              SizedBox(height: 20,),
             Wrap(
  spacing: 12,
  runSpacing: 12,

  children: List.generate(
    productlist.length,

    (index) {

      return SizedBox(
        width: MediaQuery.of(context).size.width / 2 -20,

        child: Productcard(
          product: productlist[index],
        ),
      );
    },
  ),
)
            ],
            
          ),
        ),
      ),
    );
  }
  
  Widget categorchips(List<String> categories){

    return SizedBox(
      height: 46,

      child: ListView.separated(
        scrollDirection: Axis.horizontal,

        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),

        itemCount: categories.length,

        separatorBuilder: (_, __) =>
            const SizedBox(width: 10),

        itemBuilder: (context, index) {

          final isSelected =
              selectedIndex == index;

          return GestureDetector(
            onTap: () {

              setState(() {
                selectedIndex = index;
              });
            },

            child: AnimatedContainer(
              duration: const Duration(
                milliseconds: 250,
              ),

              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),

              decoration: BoxDecoration(
                color: isSelected
                    ?  Colors.black
                    : Colors.white,

                borderRadius:
                    BorderRadius.circular(30),

                border: Border.all(
                  color: isSelected
                      ? Colors.black
                      : Colors.grey.shade300,
                ),

                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(0xFF3E7BF2)
                              .withOpacity(0.2),

                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),

              child: Center(
                child: Text(
                  categories[index],

                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : Colors.black87,

                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}