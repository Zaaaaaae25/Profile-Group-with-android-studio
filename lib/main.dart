
import 'package:flutter/material.dart';
import 'package:boxies/biodata.dart';
import 'package:boxies/dasboard_awal.dart';
import 'package:action_slider/action_slider.dart';
void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: WelcomePage(),
  ));
}

class WelcomePage extends StatefulWidget {

  @override
  WelcomePageState createState() => WelcomePageState();
}

class WelcomePageState extends State<WelcomePage> {
  final ActionSliderController _sliderController = ActionSliderController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(

          width: double.infinity,
          height: MediaQuery.of(context).size.height,
          padding: EdgeInsets.symmetric(horizontal: 30, vertical: 50),
          child: Column(
            // even space distribution
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Column(
                children: <Widget>[
                  Text(
                    "Welcome To BoXieS",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,

                    ),

                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text("Hanya Ada Manusia Istimewa",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: 15,

                    ),)
                ],
              ),
              Container(
                height: MediaQuery.of(context).size.height / 3,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/logo.png")
                    )
                ),
              ),

              Column(
                children: <Widget>[
                  ActionSlider.standard(
                    controller: _sliderController,
                      child: const Text('Geser untuk Masuk '),
                      action: (controller) async {
                        controller.loading(); //starts loading animation
                        await Future.delayed(const Duration(seconds: 3));
                        controller.success();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => dasboard_awal()),
                        );_sliderController.reset();//starts success animation
                      },
                       //many more parameters
                  )

                ],
              )



            ],
          ),
        ),
      ),
    );
  }
}