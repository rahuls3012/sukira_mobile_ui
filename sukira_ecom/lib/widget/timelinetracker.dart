import 'package:flutter/material.dart';

class OrderTrackingTimeline extends StatelessWidget {
  final List<Map<String, dynamic>> trackingSteps = [
    {
      "title": "Order Placed",
      "time": "2024-05-07 09:00 AM",
      "icon": Icons.inventory_2_outlined,
    },
    {
      "title": "Processing",
      "time": "2024-05-07 02:30 PM",
      "icon": Icons.access_time_outlined,
    },
    {
      "title": "Shipped",
      "time": "2024-05-08 11:00 AM",
      "icon": Icons.local_shipping_outlined,
    },
    {
      "title": "Out for Delivery",
      "time": "2024-05-10 08:00 AM",
      "icon": Icons.location_on_outlined,
    },
    {
      "title": "Delivered",
      "time": "2024-05-10 03:45 PM",
      "icon": Icons.home_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              "Tracking",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            /// Timeline
            Expanded(
              child: ListView.builder(
                itemCount: trackingSteps.length,
                itemBuilder: (context, index) {
                  final item = trackingSteps[index];
                  final isLast = index == trackingSteps.length - 1;

                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// LEFT SIDE
                        Column(
                          children: [

                            /// ICON
                            Container(
                              width: 46,
                              height: 46,
                              decoration: const BoxDecoration(
                                color: Color(0xff2563EB),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                item['icon'],
                                color: Colors.white,
                                size: 22,
                              ),
                            ),

                            /// LINE
                            if (!isLast)
                              Expanded(
                                child: Container(
                                  width: 3,
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  color: const Color(0xff2563EB),
                                ),
                              ),
                          ],
                        ),

                        const SizedBox(width: 18),

                        /// RIGHT SIDE
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'],
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item['time'],
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                const SizedBox(height: 35),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}