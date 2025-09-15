import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

const bottomCantainerHeight = 80.0;
const activeContainerColor = Color(0xFF1D1E33);
const bottomContainerColor = Color(0xffEB1555);

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text(
            "BMI Calculator",
            style: TextStyle(color: Colors.white),
          ),
        ),
        backgroundColor: const Color(0xFF0A0E21),

      ),
      backgroundColor: const Color(0xFF0A0E21),
      body: Column(
        children: [
          Expanded(
            child: Row(
              children: const [
                Expanded(
                  child: ReusableCard(
                      color: activeContainerColor,
                      cardChild:Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Icon(FontAwesomeIcons.mars,
                          size: 50,



                          ),
                          SizedBox(
                            height: 10,
                          ),

                          Text("Male", style: TextStyle(
                            fontSize: 30.0,
                            color: Color(0xff8D8E98)
                          ),)


                        ],
                      )
                  ),
            
                ),
                Expanded(
                  child: ReusableCard(color: activeContainerColor),
                ),
              ],
            ),
          ),
          const Expanded(
            child: ReusableCard(color: activeContainerColor),
          ),
          Expanded(
            child: Row(
              children: const [
                Expanded(
                  child: ReusableCard(color: activeContainerColor),
                ),
                Expanded(
                  child: ReusableCard(color: activeContainerColor),
                ),
              ],
            ),
          ),
          Container(

            color: bottomContainerColor,
            margin: const EdgeInsets.only(top: 0.0),
            width: double.infinity,
            height: bottomCantainerHeight,
          ),
        ],
      ),
    );
  }
}

class ReusableCard extends StatelessWidget {
  const ReusableCard({Key? key, required this.color, this.cardChild}) : super(key: key);

  final Color color;
  final Widget? cardChild;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: cardChild,
      margin: const EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: color,
      ),
    );
  }
}
