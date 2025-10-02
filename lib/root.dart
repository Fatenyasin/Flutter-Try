import 'package:flutter/material.dart';
import 'package:untitled/Screens/multi_image_select.dart';
import 'package:untitled/Screens/multi_selection.dart';
import 'package:untitled/Screens/toggle_selection.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}


class _RootState extends State<Root> {

  final PageController controller=PageController();
  List<Widget>screens=[
    Multiselection(),
    ToggleSelection(),
    MultiImageSelect(),
  ];
  int selectedindex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: PageView(
controller: controller,
  children: screens,
  onPageChanged: (v){
  setState(() {
selectedindex=v;

  });
  },
),


      bottomNavigationBar:  Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 60),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Row(
                children: [

                  GestureDetector(
                    onTap: (){
                      controller.jumpToPage(selectedindex--);
                    },
                    child: Container(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.black)
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.arrow_back,color: Colors.black,),

                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 20,),

                  GestureDetector(
                    onTap:(){
                      setState(() {
                        controller.jumpToPage(selectedindex++);
                      });
                    } ,
                    child: Container(
                                 padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.black,
                      ),
                      child: Row(
                        children: [
                          Text("Next Page",style: TextStyle(color:Colors.white,fontWeight: FontWeight.bold),),
                          SizedBox(width: 15,),

                          Icon(Icons.arrow_forward,color: Colors.white,),

                        ],
                      ),
                    ),
                  ),

                ],
              )



            ],

        ),
      ),
    );
  }
}
