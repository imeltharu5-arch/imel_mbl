import 'package:flutter/material.dart';
import 'data.dart';
class ResultPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 5,
        shadowColor: Colors.orange,
        title: Text(
          'BMI Calculator',
          style: TextStyle(
            fontSize: 25,
            color: Colors.white,
            fontWeight: FontWeight(1000),
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),
            Text(
              "Your Result",
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight(1000),
              ),
            ),
            SizedBox(height: 50),
            Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(left: 20),
              child: Text(
                "Gender: ${gender == 1? 'Male' : 'Female'}\nAge: $ageVal\nWeight: $weightVal kg\nHeight: $heightValue",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight(1000),
                ),
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.teal, borderRadius: BorderRadius.circular(15)),
                  
                  child: Column(
                    children: [
                      Text(
                        "Normal",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight(1000),
                        ),
                      ),
                      SizedBox(height: 20,),
                      Text(
                        "$bmi",
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.white,
                          fontWeight: FontWeight(1000),
                        ),
                      ),
                      SizedBox(height: 20,),
                      Text(
                        "Maintain a balanced diet and regular physical activity to support overall well-being and prevent the onset of weight-related issues.",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight(1000),
                        ),
                      ),
                      
                
                
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(8.0),
                height: 80.0,
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                ),
              
                child: Text(
                  'Re-Calculate',
                  textAlign: TextAlign.center,
              
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight(1000),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
