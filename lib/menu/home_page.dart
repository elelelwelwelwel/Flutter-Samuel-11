import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fluttertest/controller/home_page_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final controller = Get.put(HomePageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Obx(() {
          final teamsList = controller.listModel.value?.teams;

          if (teamsList == null || teamsList.isEmpty) {
            return const Center(child: Text(" "));
          }

          return SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: teamsList.length,
              itemBuilder: (context, index) {
                final team = teamsList[index];

                final teamName = team['strTeam'] ?? '';
                final stadiumName = team['strStadium'] ?? '-';
                final badgeUrl = team['strBadge'] ?? team['strTeamBadge'] ?? '';

                return InkWell(
                  onTap: () {},
                  child: Card(
                    elevation: 5,
                    child: SizedBox(
                      width: 220,
                      child: Container(
                        margin: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            if (badgeUrl.isNotEmpty) ...[
                              Image.network(
                                badgeUrl,
                                width: 44,
                                height: 44,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.sports_soccer, size: 40),
                              ),
                              const SizedBox(width: 12),
                            ],
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    teamName,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    "Stadion: $stadiumName",
                                    style: const TextStyle(fontSize: 12),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
