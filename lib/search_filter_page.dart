import 'package:flutter/material.dart';
import 'donate_page.dart';

class SearchFilterPage extends StatelessWidget {
  const SearchFilterPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> titles = [
      "Help Lorem ipsum 01",
      "Help Lorem ipsum 02",
      "Help Lorem ipsum 03",
      "Help Lorem ipsum 04",
    ];

    return Scaffold(
      backgroundColor: const Color(0xffeaf9f7),
      appBar: AppBar(
        backgroundColor: const Color(0xff34d3c5),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title:
            const Text("SEARCH FILTER", style: TextStyle(color: Colors.white)),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: Icon(Icons.more_vert, color: Colors.white),
          )
        ],
      ),
      body: Column(
        children: [
          // LIST
          Expanded(
            child: ListView.builder(
              itemCount: titles.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DonatePage(title: titles[index]),
                      ),
                    );
                  },
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: const Color(0xff34d3c5),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.camera_alt,
                              size: 30, color: Colors.white),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(titles[index],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 5),
                              const Text(
                                "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
                                style: TextStyle(color: Colors.black54),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  const Icon(Icons.attach_money,
                                      size: 16, color: Color(0xff34d3c5)),
                                  Slider(
                                    value: 40,
                                    min: 0,
                                    max: 100,
                                    activeColor: const Color(0xff34d3c5),
                                    onChanged: (v) {},
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
