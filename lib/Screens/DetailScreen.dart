import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  @override
  State<DetailScreen> createState() {
    return DetailApp();
  }
}

class DetailApp extends State<DetailScreen> {
  final List<String> imagePaths = [
    'assets/images/image1.jpg',
    'assets/images/image2.jpg',
    'assets/images/image3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: 250.0,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 3),
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              viewportFraction: 1.0, // ⭐️ One item per screen
              enlargeCenterPage: false,
            ),
            items: imagePaths.map((image) {
              return Builder(
                builder: (BuildContext context) {
                  return Container(
                      width: MediaQuery.of(context).size.width,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(color: Colors.amber),
                      child: Image.asset(fit: BoxFit.cover, image));
                },
              );
            }).toList(),
          ),

          Container(
            margin:EdgeInsets.only(top:20,left:10,right:10),

            child:Row(
              mainAxisAlignment:MainAxisAlignment.spaceBetween,
              children: [

                Container(
                  child:Text("Product Title",style:TextStyle(fontSize:24,fontWeight:FontWeight.bold),),
                ),
                Container(
                  child:Text("\$300.00",style:TextStyle(fontSize:24,fontWeight:FontWeight.bold,color:Colors.red),),
                )
              ],
            )
          ),

          Container(
            margin:EdgeInsets.only(left:8,top:5),

            child:Row(

              children: [

                Icon(Icons.star,color:Colors.orange,size:20,),
                Icon(Icons.star,color:Colors.orange,size:20,),
                Icon(Icons.star,color:Colors.orange,size:20,),
                Icon(Icons.star,color:Colors.black,size:20,),
                Icon(Icons.star,color:Colors.black,size:20,),
              ],
            ),
          ),

          Container(
            margin:EdgeInsets.only(top:10,right:9,left:9),

        

            child:Text("It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English.",style:TextStyle(color:Colors.grey,fontWeight:FontWeight.bold),),
          ),
          Container(
            margin:EdgeInsets.only(top:23,right:7,left:7),

            child:Row(

              children: [

                Container(
                  padding:EdgeInsets.all(6),

                  decoration:BoxDecoration(
                    color:Colors.grey.shade300,
                    borderRadius:BorderRadius.circular(10)
                  ),

                  child:Icon(Icons.shopping_cart,color:Colors.red,),
                )


              ],


            ),


          )


        ],
      ),
    );
  }
}
