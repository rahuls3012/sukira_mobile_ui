import 'package:flutter/material.dart';
import 'package:sukira_ecom/widget/footer.dart';

class SukiraCategoryScreen extends StatelessWidget {
  SukiraCategoryScreen({super.key});

  final List<Map<String, dynamic>> categories = [
    {
      "title": "Skin Care",
      "image": "https://images.unsplash.com/photo-1522335789203-aabd1fc54bc9",
    },
    {
      "title": "Hair Care",
      "image": "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
    },
    {
      "title": "Face Serum",
      "image": "https://images.unsplash.com/photo-1620916566398-39f1143ab7be",
    },
    {
      "title": "Body Lotion",
      "image": "https://images.unsplash.com/photo-1596755389378-c31d21fd1273",
    },
    {
      "title": "Shampoo",
      "image": "https://images.unsplash.com/photo-1626784215021-2e39ccf971cd",
    },
    {
      "title": "Makeup",
      "image": "https://images.unsplash.com/photo-1512496015851-a90fb38ba796",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F6F4),

      /// APPBAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xffF8F6F4),
        // centerTitle: true,
        title: const Text(
          "Categories",
          style: TextStyle(
            fontFamily: 'poppins',
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: .78,
                ),
                itemBuilder: (context, index) {
                  final category = categories[index];

                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        /// IMAGE
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                            child: Image.network(
                              category["image"],
                              loadingBuilder: (context, child, loadingProgress) {
                                if(loadingProgress!=null)return Center(
                                  child: SizedBox(
                                    height: 50,
                                    width: 50,
                                    child: CircularProgressIndicator()),
                                );
                                return child;
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.image_not_supported_sharp);
                              },
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        /// TITLE
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Text(
                            category["title"],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 30),
            SukiraFooter(),
          ],
        ),
      ),
    );
  }
}
