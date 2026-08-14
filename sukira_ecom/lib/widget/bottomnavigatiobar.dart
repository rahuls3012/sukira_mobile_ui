import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sukira_ecom/screens/cartscreen.dart';
import 'package:sukira_ecom/screens/category.dart';
import 'package:sukira_ecom/screens/homepage.dart';
import 'package:sukira_ecom/screens/profilescreen.dart';
import 'package:sukira_ecom/screens/wishlist.dart';
import 'package:sukira_ecom/widget/common/commontoast.dart';

class CustomBottomNav extends StatefulWidget {
  const CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int currentIndex = 0;

  final List<Widget> pages = [
    MyHomePage(title: "Sukira"),
    
   SukiraCategoryScreen(),

    Scaffold(
     
      body: Wishlist()
    ),

    Scaffold(
    
      body:CartScreen()
    ),

    Scaffold(
     body: SukiraProfileScreen(),
    ),
  ];
  bool canback=false;
handleback()async{
  
  if(currentIndex!=0){
    setState(() {
      currentIndex=0;
    });
    return;
  }
  if(!canback){
    canback=true;
    CommonToast.show(context, message: "Tap again to exit");
    Future.delayed(Duration(seconds: 2),(){
     if(mounted){
      canback=false;
     }
    });
    return;
  }
  SystemNavigator.pop();
 
}
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop:false,
      onPopInvokedWithResult: (didPop,result) {
       handleback();
     
      },
      child: Scaffold(
      
        /// Keeps screen state preserved
        body: IndexedStack(
          index: currentIndex,
          children: pages,
        ),
      
        bottomNavigationBar: Container(
          //margin: const EdgeInsets.all(14),
          padding: const EdgeInsets.symmetric(vertical: 8),
      
          decoration: BoxDecoration(
            color: Colors.white,
           // borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
      
          child: Theme(
             data: Theme.of(context).copyWith(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
        ),
            child: BottomNavigationBar(
              currentIndex: currentIndex,
            
              onTap: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
            
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.transparent,
              elevation: 0,
            
              selectedItemColor: const Color(0xFF3E7BF2),
              unselectedItemColor: Colors.grey,
            
              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 11,
              ),
            
              items:  [
            
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/icons/home.svg"),
                  activeIcon: SvgPicture.asset("assets/icons/homefilled.svg",color: Color(0xFF3E7BF2),),
                  label: "Home",
                ),
            
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/icons/category.svg"),
                  activeIcon: SvgPicture.asset("assets/icons/categoryfilled.svg",color: Color(0xFF3E7BF2),),
                  label: "Categories",
                ),
            
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/icons/heart.svg"),
                  activeIcon: SvgPicture.asset("assets/icons/heartfilled.svg",color: Color(0xFF3E7BF2),),
                  label: "Wishlist",
                ),
            
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/icons/bag-2.svg"),
                  activeIcon: SvgPicture.asset("assets/icons/bagfilled.svg",color: Color(0xFF3E7BF2),),
                  label: "Orders",
                ),
            
                BottomNavigationBarItem(
                  icon: SvgPicture.asset("assets/icons/profile.svg"),
                  activeIcon: SvgPicture.asset("assets/icons/profilefilled.svg",color: Color(0xFF3E7BF2),),
                  label: "Account",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}