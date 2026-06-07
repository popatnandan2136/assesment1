import 'package:flutter/material.dart';

class RecentActivityTile
    extends StatelessWidget {
  final String activity;
  final String time;
  final String metric;

  const RecentActivityTile({
    super.key,
    required this.activity,
    required this.time,
    required this.metric,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin:
      const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.fitness_center),
        ),
        title: Text(activity),
        subtitle: Text(time),
        trailing: Container(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: Colors.green
                .withOpacity(.15),
            borderRadius:
            BorderRadius.circular(20),
          ),
          child: Text(metric),
        ),
      ),
    );
  }
}