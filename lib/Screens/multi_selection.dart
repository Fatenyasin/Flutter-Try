import 'package:flutter/material.dart';

class Multiselection extends StatefulWidget {
  const Multiselection({super.key});

  @override
  State<Multiselection> createState() => _MultiselectionState();
}

class _MultiselectionState extends State<Multiselection> {

  List<Map> gifts=[

    {
      "name" : "Lion",
      "image" : "assets/animals/lion.png",

    },

    {
      "name" : "cow",
      "image" : "assets/animals/cow.png",

    },

    {
      "name" : "deer",
      "image" : "assets/animals/deer.png",

    },

    {
      "name" : "giraffe",
      "image" : "assets/animals/giraffe.png",

    },

    {
      "name" : "pingeon",
      "image" : "assets/animals/pingeon.png",

    },

    {
      "name" : "rat",
      "image" : "assets/animals/rat.png",

    },

    {
      "name" : "Tiger",
      "image" : "assets/animals/tiger.png",

    },

    {
      "name" : "White tiger",
      "image" : "assets/animals/white-tiger.png",

    },






  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.grey.shade900,
     body:


     Padding(
       padding: const EdgeInsets.all(30.0),
       child: GridView.builder(
           itemCount:gifts.length ,
           gridDelegate:
           SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount:3,
       mainAxisSpacing: 40,
       crossAxisSpacing: 10,
             childAspectRatio: .9,
           ),


           itemBuilder: (context,index){
        return Stack(
          children:[

            Padding(
              padding: const EdgeInsets.only(top :20),
              child: Container(

              decoration: BoxDecoration(
               gradient: LinearGradient(colors: [
                 Colors.black12,
                 Colors.black26,
                 Colors.black12,

               ]),
              borderRadius: BorderRadius.circular(8)
              ),

              ),
            ),

            Column(
            children: [
              Image.asset(
                  height: 150,
                  width:400,
                  gifts[index]['image']),

              SizedBox(height: 5,),

              Text (
                  "${gifts[index]['name']}".toUpperCase(),
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,

                ),
              ),


            ],
          ),

            Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 3),
                color: Colors.pink,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    "Send",style: TextStyle(color: Colors.white,fontWeight:FontWeight.bold),
                  ),
                ),

              ),
            ),

          ]
        );
           },

           ),
     ));
  }
}

