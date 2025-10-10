import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sushi_restaurant/components/button.dart';
import 'package:sushi_restaurant/themes/colors.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const SizedBox(height: 25),
          //shop name
          Text('SUSHI MAN',
              style: GoogleFonts.dmSerifDisplay(
                  color: Colors.white, fontSize: 28)),
          //icon
          Padding(
            padding: const EdgeInsets.all(50.0),
            child: Image.asset('sushi.png'),
          ),
          //title
          Text('THE TASTE OF JAPANESE FOOD',
              style: GoogleFonts.dmSerifDisplay(
                  color: Colors.white, fontSize: 44)),

          const SizedBox(
            height: 10,
          ),

          //subtitle
          Text(
            'Feel the taste of the most popular Japanese food anytime',
            style: TextStyle(color: Colors.grey[200], height: 2),
          ),
          const SizedBox(
            height: 10,
          ),
          //get started button
          MyButton(
            text: 'Get Started',
            onTap: () {
              // go to menu page
              Navigator.pushNamed(context, '/menupage');
            },
          )
        ],
      ),
    );
  }
}
