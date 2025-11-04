import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:website/controller/provider/design_provider.dart';

class Design extends StatelessWidget {
  Design({super.key});

  bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 700;
  final List<Map<String, String>> nominees = [
    {'title': 'THOMAS THORSTENSSON - PORTOFOLIO', 'image': 'assets/image1.jpg'},
    {'title': 'LACRAPULE STUDIO', 'image': 'assets/image3.jpg'},
    {'title': 'INTEGRATED WEALTHCARE', 'image': 'assets/image4.jpg'},
    {'title': 'BY RAVEN ', 'image': 'assets/image5.jpg'},
  ];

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
    final bool mobile = isMobile(context);
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        title: RichText(
          text: TextSpan(
            style: GoogleFonts.openSans(
              color: Colors.black,
              fontSize: mobile ? 18 : 24,
              fontWeight: FontWeight.w400,
            ),
            children: [
              TextSpan(text: "CSS "),
              TextSpan(
                text: "Design ",
                style: GoogleFonts.openSans(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
              TextSpan(text: "Awards"),
            ],
          ),
        ),

        actions: [
          if (!mobile) ...[
            TextButton(
              onPressed: () {
                context.read<DesignProvider>().changeSection("home");
              },
              child: Text(
                "Home",
                style: GoogleFonts.openSans(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                context.read<DesignProvider>().changeSection("nominees");
              },
              child: Text(
                "Nominees",
                style: GoogleFonts.openSans(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                context.read<DesignProvider>().changeSection("about");
              },
              child: Text(
                "About",
                style: GoogleFonts.openSans(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                context.read<DesignProvider>().changeSection("contact");
              },
              child: Text(
                "Contact",
                style: GoogleFonts.openSans(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(width: 20),
          ],
          if (mobile)
            IconButton(
              icon: Icon(Icons.menu, color: Colors.black),
              onPressed: () {
                showDialog(
                  barrierColor: Colors.black.withOpacity(0.3),
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),

                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ListTile(
                            title: InkWell(
                              onTap: () {
                                context.read<DesignProvider>().changeSection(
                                  "home",
                                );
                                Navigator.pop(context);
                              },
                              child: Text(
                                'H O M E',
                                style: GoogleFonts.openSans(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            onTap: () {},
                          ),
                          ListTile(
                            title: InkWell(
                              child: Text(
                                'N O M I N E E S',
                                style: GoogleFonts.openSans(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            onTap: () {
                              context.read<DesignProvider>().changeSection(
                                "nominees",
                              );
                              Navigator.pop(context);
                            },
                          ),
                          ListTile(
                            title: Text(
                              'A B O U T',
                              style: GoogleFonts.openSans(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onTap: () {
                              context.read<DesignProvider>().changeSection(
                                "about",
                              );
                              Navigator.pop(context);
                            },
                          ),
                          ListTile(
                            title: Text(
                              'C O N T A C T',
                              style: GoogleFonts.openSans(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            onTap: () {
                              context.read<DesignProvider>().changeSection(
                                "contact",
                              );
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),

          SizedBox(width: 30),
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: mobile ? 12 : screenWidth * 0.1,
          ),
          child: Builder(
            builder: (context) {
              final p = context.watch<DesignProvider>();

              if (p.currentSection == "home") {
                return Column(
                  children: [
                    const SizedBox(height: 45),
                    Center(
                      child: Text(
                        "A W A R D E D  2 0 2 5  O C T  2 0",
                        style: GoogleFonts.openSans(
                          fontSize: mobile ? 18 : 26,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 25),
                    Image.asset(
                      "assets/flavors.jpg",
                      width: mobile ? double.infinity : 600,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 50),
                    Text(
                      "Amrit Palace",
                      style: GoogleFonts.openSans(
                        fontSize: mobile ? 22 : 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      "Artemii Lebedev",
                      style: GoogleFonts.openSans(
                        fontSize: mobile ? 16 : 20,
                        fontWeight: FontWeight.w400, // SemiBold for headings
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "SERBIA",
                      style: GoogleFonts.openSans(
                        fontSize: mobile ? 16 : 20,
                        fontWeight: FontWeight.w400, // SemiBold for headings
                      ),
                    ),
                    const SizedBox(height: 25),
                    Text(
                      "Family-owned Indian restaurant in Ocala,",
                      style: GoogleFonts.openSans(
                        fontSize: mobile ? 14 : 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Florida, serving authentic cuisine and warm",
                      style: GoogleFonts.openSans(
                        fontSize: mobile ? 14 : 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "hospitality since 1996.",
                      style: GoogleFonts.openSans(
                        fontSize: mobile ? 14 : 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Image.asset(
                      "assets/image2.jpg",
                      width: mobile ? double.infinity : 600,
                    ),
                    const SizedBox(height: 40),
                  ],
                );
              } else if (p.currentSection == "nominees") {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: mobile ? 12 : 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ListTile(
                        title: Text(
                          "N E W E S T  N O M I N E E S",
                          style: GoogleFonts.openSans(
                            color: Colors.black,
                            fontSize: mobile ? 18 : 22,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 📱 Mobile → List
                      // 💻 Desktop → Grid (2 per row)
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: nominees.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: mobile ? 1 : 2,
                          crossAxisSpacing: mobile ? 0 : 35,
                          mainAxisSpacing: 40,
                          childAspectRatio: mobile ? 1.2 : 1.2,
                        ),
                        itemBuilder: (context, index) {
                          final nominee = nominees[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                nominee['image']!,
                                width: mobile ? double.infinity : 600,
                                fit: BoxFit.cover,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                nominee['title']!,
                                style: GoogleFonts.openSans(
                                  fontSize: mobile ? 14 : 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              Row(
                                children: [
                                  Icon(Icons.emoji_events, color: Colors.black),
                                  SizedBox(width: 5),
                                  Text(
                                    "UI",
                                    style: GoogleFonts.openSans(
                                      color: Colors.black,
                                      fontSize: mobile ? 10 : 12,
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Icon(Icons.emoji_events, color: Colors.black),
                                  SizedBox(width: 5),
                                  Text(
                                    "UX",
                                    style: GoogleFonts.openSans(
                                      color: Colors.black,
                                      fontSize: mobile ? 10 : 12,
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Icon(Icons.emoji_events, color: Colors.black),
                                  SizedBox(width: 5),
                                  Text(
                                    "INN",
                                    style: GoogleFonts.openSans(
                                      color: Colors.black,
                                      fontSize: mobile ? 10 : 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),

                      //  const SizedBox(height: 50)
                      ListTile(
                        title: RichText(
                          text: TextSpan(
                            style: GoogleFonts.openSans(
                              fontSize: mobile ? 16 : 18,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 2,
                              color: Colors.black,
                            ),
                            children: [
                              const TextSpan(text: "PREVIOUS "),
                              WidgetSpan(
                                alignment: PlaceholderAlignment.middle,
                                child: Container(
                                  color: const Color(0xFFD9C7F3),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  child: Text(
                                    "WOTDS",
                                    style: GoogleFonts.openSans(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.black,
                                      letterSpacing: 2,
                                      fontSize: mobile ? 14 : 16,
                                    ),
                                  ),
                                ),
                              ),
                              const TextSpan(text: " →"),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      // 📱 Mobile → List
                      // 💻 Desktop → Grid (3 per row)
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: projects.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: mobile ? 1 : 2,
                          crossAxisSpacing: 30,
                          mainAxisSpacing: 40,
                          childAspectRatio: mobile ? 1.2 : 1.2,
                        ),
                        itemBuilder: (context, index) {
                          final project = projects[index];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(
                                project['image']!,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                project['title']!,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.openSans(
                                  fontWeight: FontWeight.bold,
                                  fontSize: mobile ? 14 : 16,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  Icon(Icons.emoji_events, color: Colors.black),
                                  SizedBox(width: 5),
                                  Text(
                                    "UI",
                                    style: GoogleFonts.openSans(
                                      color: Colors.black,
                                      fontSize: mobile ? 10 : 12,
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Icon(Icons.emoji_events, color: Colors.black),
                                  SizedBox(width: 5),
                                  Text(
                                    "UX",
                                    style: GoogleFonts.openSans(
                                      color: const Color.fromRGBO(0, 0, 0, 1),
                                      fontSize: mobile ? 10 : 12,
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Icon(Icons.emoji_events, color: Colors.black),
                                  SizedBox(width: 5),
                                  Text(
                                    "INN",
                                    style: GoogleFonts.openSans(
                                      color: Colors.black,
                                      fontSize: mobile ? 10 : 12,
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Text(
                                    "|",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    project['rating']!,
                                    style: GoogleFonts.openSans(
                                      color: Colors.black,
                                      fontSize: mobile ? 10 : 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 40),

                      InkWell(
                        onTap: () {
                          context.read<DesignProvider>().show3();
                        },
                        child: context.watch<DesignProvider>().showProjects
                            ? RichText(
                                text: TextSpan(
                                  style: GoogleFonts.openSans(
                                    fontSize: mobile ? 14 : 16,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 3,
                                    color: Colors.black,
                                  ),
                                  children: [
                                    TextSpan(text: "L" , style: GoogleFonts.openSans(fontSize: mobile ? 14 : 16,)),
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: Container(
                                        margin: EdgeInsets.only(left: 8),
                                        color: Color(0xFFD9C7F3),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 3,
                                        ),
                                        child: Text(
                                          "E S S",
                                          style: GoogleFonts.openSans(
                                            fontSize: mobile ? 14 : 16,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                            letterSpacing: 3,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextSpan(text: "  →"),
                                  ],
                                ),
                              )
                            : RichText(
                                text: TextSpan(
                                  style: GoogleFonts.openSans(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 3,
                                    color: Colors.black,
                                  ),
                                  children: [
                                    TextSpan(text: "M " , style: GoogleFonts.openSans(fontSize: mobile ? 14 : 16,)),
                                    WidgetSpan(
                                      alignment: PlaceholderAlignment.middle,
                                      child: Container(
                                        margin: EdgeInsets.only(left: 2),
                                        color: Color(0xFFD9C7F3),
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 3,
                                        ),
                                        child: Text(
                                          "O R E",
                                          style: GoogleFonts.openSans(
                                            fontSize: mobile ? 14 : 16,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                            letterSpacing: 3,
                                          ),
                                        ),
                                      ),
                                    ),
                                    TextSpan(text: "  →"),
                                  ],
                                ),
                              ),
                      ),

                      SizedBox(height: 40),

                      context.watch<DesignProvider>().showProjects
                          ? LayoutBuilder(
                              builder: (context, constraints) {
                                bool isDesktop = constraints.maxWidth > 700;
                                return ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxHeight: isDesktop
                                        ? 650
                                        : double.infinity,
                                  ),
                                  child: GridView.count(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    crossAxisCount: isDesktop ? 2 : 1,
                                    crossAxisSpacing: 30,
                                    mainAxisSpacing: 40,
                                    childAspectRatio: isDesktop ? 1.2 : 1.2,
                                    children: [
                                      // CARD 1
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Image.asset(
                                            "assets/image15.jpg",
                                            width: double.infinity,
                                            height: isDesktop ? 235 : 220,
                                            fit: BoxFit.cover,
                                          ),
                                          // SizedBox(height: 10),
                                          ListTile(
                                            title: Text(
                                              "DAVID LYNCH TRIBUTE",
                                              style: GoogleFonts.openSans(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            subtitle: Row(
                                              children: [
                                                Icon(
                                                  Icons.emoji_events,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "UI",
                                                  style: GoogleFonts.openSans(
                                                    color: Colors.black,
                                                      fontSize: mobile ? 10 : 12,
                                                  ),
                                                ),
                                                SizedBox(width: 20),
                                                Icon(
                                                  Icons.emoji_events,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "UX",
                                                  style: GoogleFonts.openSans(
                                                    color: Colors.black,
                                                      fontSize: mobile ? 10 : 12,
                                                  ),
                                                ),
                                                SizedBox(width: 20),
                                                Icon(
                                                  Icons.emoji_events,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "INN",
                                                  style: GoogleFonts.openSans(
                                                    color: Colors.black,
                                                      fontSize: mobile ? 10 : 12,
                                                  ),
                                                ),
                                                SizedBox(width: 20),
                                                Text("|"),
                                                SizedBox(width: 5),
                                                Text(
                                                  "7.96",
                                                  style: GoogleFonts.openSans(
                                                    color: Colors.black,
                                                      fontSize: mobile ? 10 : 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),

                                      // CARD 2
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Image.asset(
                                            "assets/image16.jpg",
                                            width: double.infinity,
                                            height: isDesktop ? 235 : 220,
                                            fit: BoxFit.cover,
                                          ),
                                          //SizedBox(height:),
                                          ListTile(
                                            title: Text(
                                              "PLASMA ONE",
                                              style: GoogleFonts.openSans(
                                                fontWeight: FontWeight.bold,
                                                fontSize: mobile ? 14 : 16,
                                              ),
                                            ),
                                            subtitle: Row(
                                              children: [
                                                Icon(
                                                  Icons.emoji_events,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "UI",
                                                  style: GoogleFonts.openSans(
                                                    color: Colors.black,
                                                    fontSize: mobile ? 10 : 12,
                                                  ),
                                                ),
                                                SizedBox(width: 20),
                                                Icon(
                                                  Icons.emoji_events,
                                                  color: Colors.black,
                                                  
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "UX",
                                                  style: GoogleFonts.openSans(
                                                    color: Colors.black,
                                                    fontSize: mobile ? 10 : 12,
                                                  ),
                                                ),
                                                SizedBox(width: 20),
                                                Icon(
                                                  Icons.emoji_events,
                                                  color: Colors.black,
                                                ),
                                                SizedBox(width: 5),
                                                Text(
                                                  "INN",
                                                  style: GoogleFonts.openSans(
                                                    color: Colors.black,
                                                    fontSize: mobile ? 10 : 12,
                                                  ),
                                                ),
                                                SizedBox(width: 20),
                                                Text("|"),
                                                SizedBox(width: 5),
                                                Text(
                                                  "7.96",
                                                  style: GoogleFonts.openSans(
                                                    fontSize: mobile ? 10 : 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            )
                          : SizedBox(),
                    ],
                  ),
                );
              }
              // SizedBox(height: 60)
              else if (p.currentSection == "about") {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: Text(
                        "A B O U T  M E",
                        style: GoogleFonts.openSans(
                          fontWeight: FontWeight.w700,
                          fontSize: mobile ? 22 : 26
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: Text(
                        "A web design & development award",
                        style: GoogleFonts.openSans(
                          fontSize: mobile ? 18 : 22,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    SizedBox(height: 3),
                    Center(
                      child: Text(
                        "platform for digital folk, UI/UX peeps",
                        style: GoogleFonts.openSans(
                          fontSize: mobile ? 18 : 22,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    SizedBox(height: 3),
                    Center(
                      child: Text(
                        "and inspiring leaders of the web.",
                        style: GoogleFonts.openSans(
                          fontSize: mobile ? 18 : 22,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    Center(
                      child: Text(
                        "A B O U T  C S S D A",
                        style: GoogleFonts.openSans(
                          fontSize: mobile ? 16 : 20,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "_________",
                        style: GoogleFonts.openSans(
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: Text(
                        "T H E  A W A R D S",
                        style: GoogleFonts.openSans(
                          fontSize: mobile ? 16 : 20,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "_________",
                        style: GoogleFonts.openSans(
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: Text(
                        "S U B M I S S I O N S",
                        style: GoogleFonts.openSans(
                          fontSize: mobile ? 16 : 20,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "__________",
                        style: GoogleFonts.openSans(
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: Text(
                        "S P O N S O R S H I P",
                        style: GoogleFonts.openSans(
                          fontSize: mobile ? 16 : 20,
                        ),
                      ),
                    ),
                    Center(
                      child: Text(
                        "_________",
                        style: GoogleFonts.openSans(
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset("assets/image17.jpg", width: mobile ? 190 : 230,),
                            SizedBox(height: 5),
                            Text(
                              "Website of the Day Award",
                              style: GoogleFonts.openSans(
                                fontSize: mobile ? 16 : 18, 
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Image.asset("assets/image18.jpg", width: mobile ? 190 : 270 ),
                            SizedBox(height: 5),
                            Text(
                              "CSSDA Awards Certificates",
                              style: GoogleFonts.openSans(
                                fontWeight: FontWeight.w400,
                                fontSize: mobile ? 16 : 18
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset("assets/image19.jpg", width: mobile ? 190 : 230 ),
                        SizedBox(height: 5),
                        Text(
                          "Public Awards -UX",
                          style: GoogleFonts.openSans(
                            fontWeight: FontWeight.w400,
                            fontSize: mobile ? 16 : 18, 
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }
              //SizedBox(height: 70),
              else if (p.currentSection == "contact") {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Column(
                    children: [
                      Text(
                        "Hello. Let's talk.",
                        style: GoogleFonts.openSans(
                          fontSize: 25,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 30),
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Your Name',
                          hintStyle: GoogleFonts.openSans(),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Your Email',
                          hintStyle: GoogleFonts.openSans(),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Your Website URL',
                          hintStyle: GoogleFonts.openSans(),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      Center(
                        child: Text(
                          "C H O O S E  A  T O P I C",
                          style: GoogleFonts.openSans(),
                        ),
                      ),
                      SizedBox(height: 8),
                      SizedBox(
                        height: 40,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            side: BorderSide(color: Colors.grey, width: 1),
                          ),
                          child: Text(
                            "A D V E R T I S I N G",
                            style: GoogleFonts.openSans(),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),

                      Center(
                        child: Text(
                          "Y O U R  M E S S A G E",
                          style: GoogleFonts.openSans(),
                        ),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        maxLines: 6,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 50),
                      SizedBox(
                        height: 40,
                        width: 150,

                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(
                            "SEND",
                            style: GoogleFonts.openSans(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }

              SizedBox(height: 40);

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Material(
                    child: InkWell(
                      onTap: () {},
                      splashColor: Colors.grey,
                      highlightColor: Colors.transparent,
                      child: Image.network(
                        "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAOEAAADhCAMAAAAJbSJIAAAAclBMVEX///8AAADx8fGxsbH39/e+vr6KioopKSkoKCj7+/vg4OBAQECNjY0JCQkNDQ1aWlpfX19LS0tGRkbp6enQ0NCDg4OhoaEjIyPb29urq6vm5uaamprDw8MwMDBubm4dHR02NjaVlZVUVFR3d3dmZmYVFRV4y9GXAAAC9klEQVR4nO3dC3LaMBRGYTAmwUB4Q3iEJqFk/1tshnZSaKfgK1+k3+45C2D0zYAsGyFarbQVeb+7GU6mg/3rqP3V00WjU7P3IvFY7WWL3bfXdvl689QjNtVfTUe3UZcdUw+6fPPVm1V3Kks98JItxkG8z15SD71MRWcW6mu3u6lHX6LuY7ivDsL+tIpPX5gvq/nkhet9VaC4cFXZpy3MJw5AZWE28AAKC+fPLkBdYd/Hpyt0A6oKs17ThT6TjLDw6AfUFO4cgZLCtSdQUhh2L18jYeW7CXWh73tUUXhouvDFGagn9J1mBIUdb6Cc0G89Kip0/xTKCYOfbNdFuPUHigkfGi90v1SoCb0XbHrC98YLHZ9daArvMZNqCf1XbGpC51vfX61Ts85yeoz/R3lq1ll3Aa5Sq85a3AM4TK06L3yieR4cjsuHvxtu+qlRF4VNNOPOQumTdrWQO6el0kx5s4Bldy32O31VmC8WH9vUY7ZlX7MprVbKZL51mqQesTWzsF4fwlbABT/1gM1Zhd9TD9icVbhLPWBzXaOwbjOpfVmqteQsk1VYlx3qv0OIUD+ECPVDiFA/hAj1Q4hQP4QI9UOIUD+EdRDm2ZXyjVG4vfZqP4t8OM38+GE0VO4t6ncbfj97tXSIKKxwOkmV4m2JmqcBtqfRhHf4IUWp9tFmG+u3g171om2YQogQ4f8rfESIECFChAgRIkSIECFChAgRIkSIECFChAgRIkSIsHbC5u9UyBIJI24Zqvh/OKFt4gnT7PoaxwN+vk89D8sv1yj6MVhF/u8K6+7L+bVXOxWbd6sm7KC9HkKE+iFEqB9ChPohRKgfQoT6IUSoH0KE+iFEqB9ChPohRKgfQoT6IUSoH0KE+iFEqB9ChPohRKgfQoT6IUSoH0KE+iFEqB9ChPohRKgfQoT6IUSoH0KE+iFEqB9ChPohRKgfQoT6IUSoX/OF1nN46ydc24Cz1OMNaGASRj+a1CHTKbVRD5d1K1vuy/GeZnc+HvgHllpO87YiSVIAAAAASUVORK5CYII=",
                        width: 30,
                      ),
                    ),
                  ),
                  SizedBox(width: 30),
                  Material(
                    child: InkWell(
                      onTap: () {},
                      splashColor: Colors.grey,
                      highlightColor: Colors.transparent,
                      child: Image.network(
                        "data:image/png;base64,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",
                        width: 30,
                      ),
                    ),
                  ),
                  SizedBox(width: 30),
                  Material(
                    child: InkWell(
                      onTap: () {},
                      splashColor: Colors.grey,
                      highlightColor: Colors.transparent,
                      child: Image.network(
                        "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAOEAAADhCAMAAAAJbSJIAAAAeFBMVEX///8AAADf399oaGju7u7z8/MVFRVAQEAfHx+/v7/8/Pz39/fm5ubq6ur6+vpNTU3Z2dmZmZmysrKfn59XV1eoqKhSUlJiYmJ9fX1vb2+IiIhra2vGxsZ3d3dHR0fOzs62trYmJiaRkZESEhI6OjouLi4bGxstLS2Dj/pBAAADnElEQVR4nO2ca3eiQAxARW1tEVu0vqj13db//w/X3XZ3rUKCMmGAc+9nPOQegcmEhFYLAAAAAAAAAAAAAAAAAAAAAAAAAKrOUzx6TTqdxXL4FvmOxYJ4uQ3+s5qEvgNyTLwKznnxHZNTXi/8jvTavsNyRjhNEzyy9h2ZI8LLK/Qvse/Y3NDJFAyCru/gXDASBIOZ7+gcEEqCQfDmO77ivMiGU9/xFedBNgxqv2TEimD9F/6JZjj2HWFREs0w8B1hUcaq4ZPvEAvyrBoOfIdYEN2w7ntF/Srt+w6xIEvV0HeERRGz0t+sfEdYlLZmOPQdYWE+FMPaZ21aUtOAzLv5u6fWoyS48B2dE4QF47Pui+EXYXZeU//HzDcZ1cT7xgi2Wrs0wdmd77BcEl/kp++PvmNyTTw/9UuasEpc0t4M50kyH24aUuoGAAAAcEy/G0WDRmXy/wij0evJ/vNjMXwrXbQrct4aFcqHnx28nm9TtmWrXbmJb3AvcLHLb0uH7w+n/0//5T2zeNCblFgfyYziD+eGkXj0w4mh0iAQ7EpzvM5wkNNw/akIHplU0rCbzzC1Ue6CaTlv7gwM7/S3kt9sqmd4l8Owu88reLwb62gYXSEYBPOqGfZVw8H2GsEyFF0bZi+CGZhfqNcZPsmG/dbsWkH7x41Tw1DtscpzEq+G8uvGg9oml4pxr4BLw23vJkPj9kCXhjdj2nhVCcOk8YamvWXVMFw23tDyTqyIoeHj9DpD5fDb6TXe0HACyc7wMO0sOtNDzqPtEnAjw+ko+io19aNR1mzcD+wuUxPD8c/fxXmyObNKsYXh5uIsqR07PzFrb3FvuE1LUNRmZLsb0bnhNn1oUf0XzfZQrg33WdmJWmKsi2FmN5XaUm6VfTs2FFJobfLBarDasaHwvkUrcWxqYSgOLyirotXgg1tDcfh7KP/Wqjbs1LAjnmpd5McVMZRfCcoFc7NxVaeGyuNQ3mc818FQqV7LJX+rpOa6kJUqhlJtkTM3q/2TS8NP5Tsa8luNOhg+KHs8eYPRBMNN4w3FKTIMMcQQQwwxrI2h0m2CIYYYYujAUO9NxBBDDK0N83SyY4ghhhhiiGHTDXNO59XYkP8QQwwxtDfMO8uNIYYYYohhtmH+L39giCGGGN5qKI8UYIghhhhimMdQnuzZFzJ8NzKcdQRm5/Nk0Vg6PFG+MrcWT1bCJ6MAAAAAAAAAAAAAAAAAAAAAAAAA4BZ+AazKRCM7jPvVAAAAAElFTkSuQmCC",
                        width: 40,
                      ),
                    ),
                  ),
                  SizedBox(width: 30),
                  Material(
                    child: InkWell(
                      onTap: () {},
                      splashColor: Colors.grey,
                      highlightColor: Colors.transparent,
                      child: Image.network(
                        "data:image/png;base64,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",
                        width: 40,
                      ),
                    ),
                  ),
                ],
              );

              SizedBox(height: 60);
              Text(
                "CSS DESIGN AWARDS © 2009 - 2025",
                style: GoogleFonts.openSans(
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              );
            },
          ),
        ),
      ),
    );

    Widget projectTile(Map<String, String> project) {
      return Column(
        children: [
          Image.asset(
            project['image']!,
            width: double.infinity,
            height: 220,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 10),
          ListTile(
            title: Text(
              project['title']!,
              style: GoogleFonts.openSans(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: Colors.black,
              ),
            ),
            subtitle: Row(
              children: [
                Icon(Icons.emoji_events, color: Colors.grey.shade500),
                const SizedBox(width: 5),
                Text("UI", style: GoogleFonts.openSans(color: Colors.black)),
                const SizedBox(width: 20),
                Icon(Icons.emoji_events, color: Colors.grey.shade500),
                const SizedBox(width: 5),
                Text("UX", style: GoogleFonts.openSans(color: Colors.black)),
                SizedBox(width: 20),
                Icon(Icons.emoji_events, color: Colors.grey.shade500),
                SizedBox(width: 5),
                Text("INN", style: GoogleFonts.openSans(color: Colors.black)),
                const SizedBox(width: 20),
                if (project.containsKey('rating'))
                  Text(
                    "| ${project['rating']!}",
                    style: GoogleFonts.openSans(color: Colors.black),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 30),
        ],
      );
    }

    Widget nomineeTile(String title) {
      return ListTile(
        title: Text(
          title,
          style: GoogleFonts.openSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        subtitle: Row(
          children: [
            Icon(Icons.emoji_events, color: Colors.grey.shade500),
            const SizedBox(width: 4),
            Text("UI", style: GoogleFonts.openSans(color: Colors.black)),
            const SizedBox(width: 30),
            Icon(Icons.emoji_events, color: Colors.grey.shade500),
            const SizedBox(width: 4),
            Text("UX", style: GoogleFonts.openSans(color: Colors.black)),
            const SizedBox(width: 30),
            Icon(Icons.emoji_events, color: Colors.grey.shade500),
            const SizedBox(width: 4),
            Text("INN", style: GoogleFonts.openSans(color: Colors.black)),
          ],
        ),
      );
    }

    Widget expandBox(bool show, String text) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: show ? 200 : 0,
        width: double.infinity,
        color: show ? Colors.grey.shade100 : Colors.white,
        child: show
            ? Center(
                child: Text(
                  text,
                  style: GoogleFonts.openSans(
                    fontSize: 20,
                    fontStyle: FontStyle.italic,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              )
            : null,
      );
    }
  }
}
