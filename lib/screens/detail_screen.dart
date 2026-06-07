import 'package:flutter/material.dart';

import '../widgets/ recent_activity_tile.dart';

class DetailScreen extends StatelessWidget {
  final String title;

  const DetailScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [

            Hero(
              tag: title,
              child: Material(
                color: Colors.transparent,
                child: CircleAvatar(
                  radius: 45,
                  child: Text(
                    title[0],
                    style:
                    const TextStyle(
                      fontSize: 30,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "$title Activities",
              style:
              const TextStyle(
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView(
                children: const [

                  RecentActivityTile(
                    activity:
                    "Morning Run",
                    time:
                    "07:00 AM",
                    metric:
                    "4.2 KM",
                  ),

                  RecentActivityTile(
                    activity:
                    "Cycling",
                    time:
                    "08:30 AM",
                    metric:
                    "10 KM",
                  ),

                  RecentActivityTile(
                    activity:
                    "Yoga",
                    time:
                    "06:00 PM",
                    metric:
                    "45 Min",
                  ),

                  RecentActivityTile(
                    activity:
                    "Walking",
                    time:
                    "08:00 PM",
                    metric:
                    "5000 Steps",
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