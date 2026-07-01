import 'package:flutter/material.dart';

class ManageCity extends StatefulWidget {
  const ManageCity({super.key});

  @override
  State<ManageCity> createState() => _ManageCityState();
}

class _ManageCityState extends State<ManageCity> {
  final TextEditingController controller = TextEditingController();

  List<String> cities = ["Herat", "Kabul", "Mazar"];

  void addCity() {
    if (controller.text.isNotEmpty) {
      setState(() {
        cities.add(controller.text);
        controller.clear();
      });
    }
  }

  void removeCity(int index) {
    setState(() {
      cities.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Cities")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Add city...",
                filled: true,
                fillColor: const Color(0xFF1C2A3A),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: addCity,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: cities.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C2A3A),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(cities[index]),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => removeCity(index),
                        )
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}