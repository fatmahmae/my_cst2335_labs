import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Lab 3",
      home: BrowseCategoriesPage(),
    );
  }
}

class BrowseCategoriesPage extends StatelessWidget {
  const BrowseCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [

                Center(
                  child: Text(
                    "BROWSE CATEGORIES",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                SizedBox(height: 10),

                Text(
                  "Not sure about exactly which recipe you're looking for? Do a search, or\n"
                      "dive into our most popular categories.",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 28),

                // BY MEAT
                SectionTitle(text: "BY MEAT"),
                SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleImageWithCenterText(
                      imagePath: "assets/images/beef.jpg",
                      text: "BEEF",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithCenterText(
                      imagePath: "assets/images/chicken.jpg",
                      text: "CHICKEN",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithCenterText(
                      imagePath: "assets/images/pork.jpg",
                      text: "PORK",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithCenterText(
                      imagePath: "assets/images/seafood.jpg",
                      text: "SEAFOOD",
                    ),
                  ],
                ),
                SizedBox(height: 30),

                // BY COURSE
                SectionTitle(text: "BY COURSE"),
                SizedBox(height:14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleImageWithBottomText(
                      imagePath: "assets/images/main_dishes.jpg",
                      text: "Main Dishes",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithBottomText(
                      imagePath: "assets/images/salad.jpg",
                      text: "Salad Recipes",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithBottomText(
                      imagePath: "assets/images/side_dishes.jpg",
                      text: "Side Dishes",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithBottomText(
                      imagePath: "assets/images/crockpot.jpg",
                      text: "Crockpot",
                    ),
                  ],
                ),
                SizedBox(height: 30),

                // BY DESSERT
                SectionTitle(text: "BY DESSERT"),
                SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleImageWithBottomText(
                      imagePath: "assets/images/ice_cream.jpg",
                      text: "Ice Cream",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithBottomText(
                      imagePath: "assets/images/brownies.jpg",
                      text: "Brownies",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithBottomText(
                      imagePath: "assets/images/pies.jpg",
                      text: "Pies",
                    ),
                    SizedBox(width: 18),
                    CircleImageWithBottomText(
                      imagePath: "assets/images/cookies.jpg",
                      text: "Cookies",
                    ),
                  ],
                ),
                SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 25,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.8,
        ),
      ),
    );
  }
}


class CircleImageWithCenterText extends StatelessWidget {
  final String imagePath;
  final String text;

  const CircleImageWithCenterText({
    super.key,
    required this.imagePath,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    const double radius = 70;
    const double size = radius * 2;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircleAvatar(
            radius: radius,
            backgroundImage: AssetImage(imagePath),
          ),



          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withOpacity(0.25),
            ),
          ),

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

class CircleImageWithBottomText extends StatelessWidget {
  final String imagePath;
  final String text;

  const CircleImageWithBottomText({
    super.key,
    required this.imagePath,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    const double radius = 70;
    const double size = radius * 2;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          CircleAvatar(
            radius: radius,
            backgroundImage: AssetImage(imagePath),
          ),


          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.55),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
