import 'package:flutter/material.dart';

class FilterSheet extends StatefulWidget {
  const FilterSheet({super.key});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  int selectedCategory = 0;
  int selectedDate = 1;

  RangeValues priceRange = const RangeValues(20, 120);

  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.sports_basketball, "label": "Sports"},
    {"icon": Icons.music_note, "label": "Music"},
    {"icon": Icons.palette, "label": "Art"},
    {"icon": Icons.restaurant, "label": "Food"},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 المقبض العلوي
            Center(
              child: Container(
                width: 40,
                height: 5,
                margin: const EdgeInsets.only(bottom: 15),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const Text(
              "Filter",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            /// 🟣 Categories
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(categories.length, (index) {
                bool selected = selectedCategory == index;
                return GestureDetector(
                  onTap: () => setState(() => selectedCategory = index),
                  child: Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selected
                              ? const Color(0xff5669FF)
                              : Colors.grey.shade200,
                          boxShadow: selected
                              ? [
                                  BoxShadow(
                                    color: Color(
                                      0xff5669FF,
                                    ).withOpacity(0.6), // لون الإضاءة
                                    blurRadius: 14, // مدى التوهج
                                    spreadRadius: 1,
                                    offset: Offset(0, 5), // انتشار الضوء
                                  ),
                                ]
                              : null,
                        ),
                        child: Icon(
                          categories[index]["icon"],
                          color: selected ? Colors.white : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(categories[index]["label"]),
                    ],
                  ),
                );
              }),
            ),

            const SizedBox(height: 25),

            const Text(
              "Time & Date",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                _dateChip("Today", 0),
                _dateChip("Tomorrow", 1),
                _dateChip("This week", 2),
              ],
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: const [
                  Icon(Icons.calendar_month, color: Color(0xff5669FF)),
                  SizedBox(width: 10),
                  Text("Choose from calendar"),
                  Spacer(),
                  Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Location",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: const [
                  Icon(Icons.location_on, color: Color(0xff5669FF)),
                  SizedBox(width: 10),
                  Text("New Yourk, USA"),
                  Spacer(),
                  Icon(Icons.arrow_forward_ios, size: 16),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Select price range",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  "\$${priceRange.start.round()}-\$${priceRange.end.round()}",
                  style: const TextStyle(color: Color(0xff5669FF)),
                ),
              ],
            ),

            RangeSlider(
              values: priceRange,
              min: 0,
              max: 200,
              divisions: 20,
              activeColor: const Color(0xff5669FF),
              onChanged: (value) {
                setState(() => priceRange = value);
              },
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text("RESET"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff5669FF),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {},
                    child: const Text("APPLY"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _dateChip(String text, int index) {
    bool selected = selectedDate == index;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(text),
        selected: selected,
        onSelected: (_) => setState(() => selectedDate = index),
        selectedColor: const Color(0xff5669FF),
        labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
      ),
    );
  }
}
