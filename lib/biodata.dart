import 'package:flutter/material.dart';
  import 'package:fan_carousel_image_slider/fan_carousel_image_slider.dart';
  import 'package:boxies/dasboard_awal.dart';
class Biodata extends StatelessWidget {
  List<String> items= [
    'assets/Eza.jpg',
    'assets/lulu.jpg',
    'assets/ardi.jpg',
    'assets/Rienaldy.jpg',
  ];


  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text("BoXieS"),
      ),body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        SizedBox(height: 100),
        SizedBox(
          height: 450,
          width: MediaQuery.of(context).size.width,
          child: FanCarouselImageSlider.sliderType1(

            imagesLink: items,
            isAssets: true,
            autoPlay: true,
            sliderHeight: 400,
            showIndicator: true,
          ),
        ),
      ],
    ),

    );
  }
}
