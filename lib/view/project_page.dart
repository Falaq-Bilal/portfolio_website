import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:website/controller/provider/design_provider.dart';
import 'package:website/view/nominees.dart';

class ProjectPage extends StatelessWidget {
  ProjectPage({super.key});
  final List<Map<String, String>> projects = [
    {
      'title': 'NEURACORE LABS',
      'image': 'assets/image6.jpg',
      'rating': 'JPANEL 7.92',
    },
    {
      'title': 'MERIDIAN',
      'image': 'assets/image7.jpg',
      'rating': 'JPANEL 7.94',
    },
    {
      'title': 'GENERAL CONDITION STUDIO',
      'image': 'assets/image8.jpg',
      'rating': 'JPANEL 8.01',
    },
    {
      'title': 'BLEU DE CHANEL L EXCLUSIF ',
      'image': 'assets/image9.jpg',
      'rating': 'JPANEL 7.99',
    },
    {'title': 'ANFM', 'image': 'assets/image10.jpg', 'rating': 'JPANEL 8.19'},
    {
      'title': 'BRAND APPART',
      'image': 'assets/image11.jpg',
      'rating': 'JPANEL 8.21',
    },
    {
      'title': 'CAPTIONFUSION',
      'image': 'assets/image12.jpg',
      'rating': 'JPANEL 7.96',
    },
    {
      'title': 'TRINITY',
      'image': 'assets/image13.jpg',
      'rating': 'JPANEL 7.99',
    },
    {'title': 'FAUNA', 'image': 'assets/image14.jpg', 'rating': 'JPANEL 7.92'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "CSSDesignAwards",
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        actions: [
          Icon(Icons.menu),
          SizedBox(width: 30),
          Icon(Icons.search),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Nominees()),
                  );
                },
                child: Text(
                  "NOMINEES",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(width: 25),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProjectPage()),
                  );
                },
                child: Text(
                  "WOTD",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              SizedBox(width: 25),
              InkWell(
                onTap: context.read<DesignProvider>().show,
                child: Text(
                  "MORE SITES  +",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: context.watch<DesignProvider>().showMoreSites
                        ? Colors.grey.shade400
                        : Colors.black,
                  ),
                ),
              ),
              SizedBox(width: 25),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                onTap: context.read<DesignProvider>().show1,
                child: Text(
                  "FEATURES  +",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: context.watch<DesignProvider>().showFeatures
                        ? Colors.grey.shade400
                        : Colors.black,
                  ),
                ),
              ),
              SizedBox(width: 25),
              Text(
                "INDUSTRY  + ",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(width: 25),
              Text(
                "COLOR +",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(width: 25),
            ],
          ),
          SizedBox(height: 30),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: context.watch<DesignProvider>().showMoreSites ? 70 : 0,
            width: double.infinity,
            color: context.watch<DesignProvider>().showMoreSites
                ? Colors.grey.shade100
                : Colors.white,
            child: context.watch<DesignProvider>().showMoreSites
                ? const Center(
                    child: Text(
                      "Special Kudos,   WOTM,   WOTY",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  )
                : null,
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: context.watch<DesignProvider>().showFeatures ? 200 : 0,
            width: double.infinity,
            color: context.watch<DesignProvider>().showFeatures
                ? Colors.grey.shade100
                : Colors.white,
            child: context.watch<DesignProvider>().showFeatures
                ? const Center(
                        child: Text(
                      '''        animated, colorful, eCommerce, flat   design, fullscreen, grid, illustrated, jQuery, liquid   
                      design, minimal, one page,   
        parallax, photographic, responsive, scroll''',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  )
                : null,
          ),

          SizedBox(height: 50),
          Expanded(
            child: ListView.builder(
              itemCount: 300,
              itemBuilder: (context, index) {
                final project = projects[index % projects.length];
                return Column(
                  children: [
                    Image.asset(
                      project['image']!,
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(height: 10),
                    ListTile(
                      title: Text(
                        project['title']!,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Icon(Icons.emoji_events, color: Colors.grey.shade500),
                          SizedBox(width: 5),
                          Text("UI", style: TextStyle(color: Colors.black)),
                          SizedBox(width: 20),
                          Icon(Icons.emoji_events, color: Colors.grey.shade500),
                          SizedBox(width: 5),
                          Text("UX", style: TextStyle(color: Colors.black)),
                          SizedBox(width: 20),
                          Icon(Icons.emoji_events, color: Colors.grey.shade500),
                          SizedBox(width: 5),
                          Text("INN", style: TextStyle(color: Colors.black)),
                          SizedBox(width: 20),
                          Text("|", style: TextStyle(color: Colors.black)),
                          SizedBox(width: 20),
                          Text(
                            project['rating']!,
                            style: TextStyle(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
