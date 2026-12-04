
import 'package:flutter/material.dart';

class prayer extends StatefulWidget {
  const prayer({super.key});

  @override
  State<prayer> createState() => _prayerState();
}

class _prayerState extends State<prayer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/mosque.png'),
            fit: BoxFit.cover,
          ),
        ),

        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
             
              
              children: [
                
                Text("Prayer time", style: TextStyle(
                color: Colors.white,
                  fontSize: 30,
                  
      ),),
                

                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.search,color: Colors.white,size: 20,),
                 
                ),
              ],
            ),

            Column(
              crossAxisAlignment:CrossAxisAlignment.start,
              children: [
                
                Text("Karachi",
                style:TextStyle(color: Colors.white,fontSize: 30)),
                Text("Tue, 10 November 2026",style:TextStyle(color: Colors.white,fontSize: 30)),
                
              ],
            ),

           
             
Expanded(
  
  child: ListView.builder(
    itemCount: 5,
    itemBuilder: (context, index) {

      final prayerNames = [
        "Fajar",
        "Zuhar",
        "Asar",
        "Magrib",
        "Esha",
      ];

      final prayerTimes = [
        "5:30",
        "1:30",
        "4:30",
        "6:30",
        "8:30",
      ];

      return Card.filled(
         color: Colors.deepPurple.withOpacity(0.7),

  margin: EdgeInsets.symmetric(
    horizontal: 15,
    vertical: 8,
  ),

  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),
  ),

  child: Padding(
    padding: EdgeInsets.all(20),
        child: Row(
      
          children: [
            Icon(Icons.timer),
            Text(prayerNames[index]),

            Spacer(),

            Text(prayerTimes[index]),
          ],
        ),
      ),
      );
    },
  ),
),

            
          ],
        ),
      ),
    );
  }
}
