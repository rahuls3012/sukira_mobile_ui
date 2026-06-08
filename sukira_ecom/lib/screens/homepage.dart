import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sukira_ecom/constants/appcolors.dart';
import 'package:sukira_ecom/screens/orders.dart';
import 'package:sukira_ecom/screens/searchscreen.dart';
import 'package:sukira_ecom/widget/bestsellersection.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<String> imageList = [
    "assets/images/img1.png",
    //   "assets/images/img2.png",
    "assets/images/img3.png",
  ];
  List<String>promotions = [
    "assets/images/review1.png",
    "assets/images/review2.png",
    "assets/images/review3.png",
  ];
  @override
  initState() {
    super.initState();
    print("Home Page Initialized::::::::::::::::::::::::::::");
  }
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }
  final List<Map<String, dynamic>> categories = [
    {
      "title": "Skin",
      "image": "assets/images/serum.png",
      "color": const Color(0xFFFFF3E8),
    },
    {
      "title": "Hair ",
      "image": "assets/images/shampoo.png",
      "color": const Color(0xFFEAF7FF),
    },
    {
      "title": "face",
      "image": "assets/images/cream.png",
      "color": const Color(0xFFFFEEF3),
    },
    {
      "title": "Body ",
      "image": "assets/images/bodylotion.png",
      "color": const Color(0xFFF3F0FF),
    },
   ];

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        // leading: Padding(
        //   padding: const EdgeInsets.all(8.0),
        //   child: Image.asset("assets/images/sukiralogo.png",),
        // ),

        title: Image.asset("assets/images/sukiratitle.png", height: 40,),
        centerTitle: false,
        actions: [
          IconButton(
              onPressed: () {},
            icon: SvgPicture.asset("assets/icons/search-normal.svg")),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset("assets/icons/notification.svg")),
          IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>OrdersPage()));
            },
            icon: SvgPicture.asset("assets/icons/bag-2.svg")),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: 20,),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Searchscreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(16),
                        
                        decoration: BoxDecoration(
                          color: AppColors.lightBlue.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10),
                         
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: 10,),
                            Icon(Icons.search, color: AppColors.primaryBlue,),
                            SizedBox(width: 10,),
                            Text("Search for products", style: TextStyle(color: Colors.grey),),
                          ],
                          ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.lightBlue.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.tune, color: AppColors.primaryBlue,),
                  )
                ],
              ),
              SizedBox(height: 20,),
              CarouselSlider(
                items: imageList
                    .map(
                      (e) => ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(e, fit: BoxFit.cover, height: 200,width: double.infinity,),
                      ),
                    )
                    .toList(),
                options: CarouselOptions(
                  height: 180,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.9,
                  autoPlayInterval: Duration(seconds: 3),
                ),
              ),
              SizedBox(height: 20,),
              BestSellerSection(),
              SizedBox(height: 20,),
              Image.asset("assets/images/promotionbanner.png"),
              SizedBox(height: 20,),
              Text("Shop by Category", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, fontFamily: 'Poppins'),),
              SizedBox(height: 10,),
              SizedBox(
  height: 120,

  child: ListView.separated(
    scrollDirection: Axis.horizontal,

    padding: const EdgeInsets.symmetric(
      horizontal: 12,
    ),

    itemCount: categories.length,

    separatorBuilder: (_, __) =>
        const SizedBox(width: 14),

    itemBuilder: (context, index) {

      final category = categories[index];

      return Column(
        children: [

          /// Circle Container
          Container(
            width: 78,
            height: 78,

            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,

              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),

            child: Padding(
              padding: const EdgeInsets.all(14),

              child: ClipOval(
                child: Image.asset(
                  category['image'],
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          /// Title
          SizedBox(
            width: 80,

            child: Text(
              category['title'],

              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );
    },
  ),
),
                SizedBox(height: 20,),
                ...promotions.map((e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(e, fit: BoxFit.cover, width: double.infinity,)),
                )).toList(),
              // Image.asset("assets/images/img1.png",height: 200,),
            ],
          ),
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
  Widget sectioncare(Map<String, dynamic> category){
     return GestureDetector(
              onTap: () {},

              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.lightBlue.withOpacity(0.5)),
                  color:Colors.white,

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.center,

                  children: [

                    /// Image
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),

                        child: Image.asset(
                          category['image'],
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    /// Title
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: 18,
                      ),

                      child: Text(
                        category['title'],

                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
  }
}
