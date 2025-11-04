import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:website/controller/provider/design_provider.dart';
import 'package:website/view/project_page.dart';

class Nominees extends StatelessWidget {
  Nominees({super.key});
  final List<Map<String, String>> nominees = [
    {'title': 'THOMAS THORSTENSSON - PORTOFOLIO', 'image': 'assets/image1.jpg'},
    {'title': 'LACRAPULE STUDIO', 'image': 'assets/image3.jpg'},
    {'title': 'INTEGRATED WEALTHCARE', 'image': 'assets/image4.jpg'},
    {'title': 'BY RAVEN ', 'image': 'assets/image5.jpg'},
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
              InkWell(
                onTap: context.read<DesignProvider>().show2,
                child: Text(
                  "INDUSTRY  + ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: context.watch<DesignProvider>().showIndustry
                    ? Colors.grey.shade400
                   : Colors.black,
                  ),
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
            duration: Duration(milliseconds: 300),
            height: context.watch<DesignProvider>().showMoreSites ? 70 : 0,
            width: double.infinity,
            decoration: BoxDecoration(
              color: context.watch<DesignProvider>().showMoreSites
                  ? Colors.grey.shade100
                  : Colors.white,
            ),
            child:context.watch<DesignProvider>().showMoreSites ? 
             Center(
              child: Text(
                "Special Kudos,   WOTM,   WOTY",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ) :
            null, 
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
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: context.watch<DesignProvider>().showIndustry ? 200 : 0,
            width: double.infinity,
            color: context.watch<DesignProvider>().showIndustry
                ? Colors.grey.shade100
                : Colors.white,
            child: context.watch<DesignProvider>().showIndustry
                ? const Center(
                        child: Text(
                      ''' agency, app, art, blog, community, education,
             design, photography, products, real                              
              estate, services, sport, travel, web,                   
              design/dev, wellbeing, other ''',
                      style: TextStyle(
                        fontSize: 20,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  )
                : null,
          ),
          SizedBox(height: 50),
          Expanded(
            child: ListView.builder(
              itemCount: 40,
              itemBuilder: (context, index) {
                final project = nominees[index % nominees.length];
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
