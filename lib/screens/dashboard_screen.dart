import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../widgets/activity_card.dart';
import '../widgets/add_activity_bottom_sheet.dart';
import '../widgets/health_stat_card.dart';
import 'detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return "Good Morning";
    } else if (hour < 17) {
      return "Good Afternoon";
    } else {
      return "Good Evening";
    }
  }

  @override
  Widget build(BuildContext context) {
    final date =
        "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}";

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          title: const Text(
            "PulseFit Dashboard",
          ),
          actions: [
            Consumer<ThemeProvider>(
              builder: (
                  context,
                  provider,
                  child,
                  ) {
                return IconButton(
                  onPressed: () {
                    provider.toggleTheme();
                  },
                  icon: Icon(
                    provider.isDark
                        ? Icons.light_mode
                        : Icons.dark_mode,
                  ),
                );
              },
            ),
          ],
        ),

        floatingActionButton:
        FloatingActionButton.extended(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) =>
              const AddActivityBottomSheet(),
            );
          },
          icon: const Icon(Icons.add),
          label: const Text(
            "Add Activity",
          ),
        ),

        body: Padding(
          padding:
          const EdgeInsets.all(16),
          child: Column(
            children: [

              // Header
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient:
                  const LinearGradient(
                    colors: [
                      Color(0xff2196F3),
                      Color(0xff00BCD4),
                    ],
                  ),
                  borderRadius:
                  BorderRadius.circular(
                    20,
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      "👋 ${getGreeting()}",
                      style:
                      const TextStyle(
                        color:
                        Colors.white,
                        fontSize: 24,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 8),

                    Text(
                      date,
                      style:
                      const TextStyle(
                        color:
                        Colors.white70,
                      ),
                    ),

                    const SizedBox(
                        height: 8),

                    const Text(
                      "Stay Healthy & Active",
                      style:
                      TextStyle(
                        color:
                        Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection:
                  Axis.horizontal,
                  children: const [

                    HealthStatCard(
                      title:
                      "Heart Rate",
                      value:
                      "78 BPM",
                      icon:
                      Icons.favorite,
                      color:
                      Colors.red,
                    ),

                    HealthStatCard(
                      title:
                      "Steps",
                      value:
                      "8,450",
                      icon:
                      Icons.directions_walk,
                      color:
                      Colors.green,
                    ),

                    HealthStatCard(
                      title:
                      "Calories",
                      value:
                      "540",
                      icon:
                      Icons.local_fire_department,
                      color:
                      Colors.orange,
                    ),

                    HealthStatCard(
                      title:
                      "Sleep",
                      value:
                      "7.5 Hr",
                      icon:
                      Icons.bed,
                      color:
                      Colors.indigo,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              Expanded(
                flex: 3,
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [

                    ActivityCard(
                      title:
                      "Cardio",
                      icon:
                      Icons.favorite,
                      color:
                      Colors.red,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                            const DetailScreen(
                              title:
                              "Cardio",
                            ),
                          ),
                        );
                      },
                    ),

                    ActivityCard(
                      title:
                      "Strength",
                      icon: Icons
                          .fitness_center,
                      color:
                      Colors.blue,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                            const DetailScreen(
                              title:
                              "Strength",
                            ),
                          ),
                        );
                      },
                    ),

                    ActivityCard(
                      title:
                      "Flexibility",
                      icon: Icons
                          .self_improvement,
                      color:
                      Colors.green,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                            const DetailScreen(
                              title:
                              "Flexibility",
                            ),
                          ),
                        );
                      },
                    ),

                    ActivityCard(
                      title:
                      "Diet",
                      icon:
                      Icons.restaurant,
                      color:
                      Colors.orange,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                            const DetailScreen(
                              title:
                              "Diet",
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const TabBar(
                tabs: [
                  Tab(
                    icon:
                    Icon(Icons.today),
                    text: "Daily",
                  ),
                  Tab(
                    icon: Icon(
                        Icons.bar_chart),
                    text: "Weekly",
                  ),
                ],
              ),

              Expanded(
                flex: 2,
                child: TabBarView(
                  children: [

                    ListView(
                      children: const [
                        ListTile(
                          leading: Icon(
                            Icons
                                .directions_walk,
                          ),
                          title:
                          Text("Steps"),
                          trailing:
                          Text("8450"),
                        ),
                        ListTile(
                          leading: Icon(
                            Icons
                                .local_fire_department,
                          ),
                          title: Text(
                              "Calories"),
                          trailing:
                          Text("540"),
                        ),
                        ListTile(
                          leading:
                          Icon(Icons.bed),
                          title:
                          Text("Sleep"),
                          trailing:
                          Text("7.5 Hr"),
                        ),
                      ],
                    ),

                    Padding(
                      padding:
                      const EdgeInsets
                          .all(16),
                      child: Row(
                        crossAxisAlignment:
                        CrossAxisAlignment.end,
                        mainAxisAlignment:
                        MainAxisAlignment
                            .spaceEvenly,
                        children: [

                          Container(
                            width: 25,
                            height: 70,
                            color: Colors
                                .blue,
                          ),

                          Container(
                            width: 25,
                            height: 100,
                            color: Colors
                                .green,
                          ),

                          Container(
                            width: 25,
                            height: 130,
                            color: Colors
                                .orange,
                          ),

                          Container(
                            width: 25,
                            height: 90,
                            color: Colors
                                .purple,
                          ),

                          Container(
                            width: 25,
                            height: 140,
                            color: Colors
                                .red,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}