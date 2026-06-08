import 'package:flutter/material.dart';
import 'package:sukira_ecom/screens/orderdetailspage.dart';

class OrdersPage extends StatefulWidget {
  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  int isSelected=1;

  final List<Map<String, dynamic>> orders = [
    {
      "id": "#SKR1024",
      "status": "Delivered",
      "statusColor": Colors.green,
      "items": [
        "Vitamin C Serum",
        "Lip Tint",
        "Hair Oil"
      ],
      "price": "₹2,450",
      "date": "12 May 2026"
    },
    {
      "id": "#SKR1025",
      "status": "Processing",
      "statusColor": Colors.orange,
      "items": [
        "Sunscreen",
        "Face Wash"
      ],
      "price": "₹1,240",
      "date": "10 May 2026"
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "My Orders",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 12),
          Icon(Icons.tune, color: Colors.black),
          SizedBox(width: 16),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                statusChip("All", 1),
                statusChip("Processing", 2),
                statusChip("Shipped", 3),
                statusChip("Delivered", 4),
              ],
            ),
          ),
          SizedBox(height: 20),
          ...orders.map((e) => orderCard(e)).toList(),
        ],
      ),
    );
  }

  Widget statusChip(String text, int index) {
    bool selected=isSelected==index;
    return GestureDetector(
      onTap: () {
        setState(() {
          isSelected=index;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget orderCard(Map<String, dynamic> order) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderDetailsPage()));
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 18),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            )
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order['id'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                 Text(
                  order['price'],
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Text('Item:${order['items'].length}')
              
              ],
            ),
            // SizedBox(height: 16),
            // ...List.generate(
            //   order['items'].length,
            //   (index) => Padding(
            //     padding: const EdgeInsets.only(bottom: 6),
            //     child: Text(order['items'][index]),
            //   ),
            // ),
            SizedBox(height: 16),
            Column(
             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                  Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: order['statusColor'].withOpacity(.15),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    order['status'],
                    style: TextStyle(
                      color: order['statusColor'],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 5,),
               
                Text(order['date']),
                
              ],
            ),
            //SizedBox(height: 18),
            // Row(
            //   children: [
            //     Expanded(
            //       child: OutlinedButton(
            //         onPressed: () {},
            //         child: Text("Track Order"),
            //       ),
            //     ),
            //     SizedBox(width: 12),
            //     Expanded(
            //       child: ElevatedButton(
            //         style: ElevatedButton.styleFrom(
            //           backgroundColor: Colors.black,
            //           shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(14),
            //           ),
            //         ),
            //         onPressed: () {},
            //         child: Text("View Details"),
            //       ),
            //     ),
            //   ],
            // )
          ],
        ),
      ),
    );
  }
}
