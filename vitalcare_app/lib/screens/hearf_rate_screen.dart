import 'package:flutter/material.dart';

class HeartRateScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Heart Rate"),
        backgroundColor: Color(0xFF3E7F65),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ❤️ Current BPM
            Center(
              child: Column(
                children: [
                  Text(
                    "72 BPM",
                    style: TextStyle(
                        fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                  Text("Normal"),
                ],
              ),
            ),

            SizedBox(height: 30),

            // 📊 Graph (dummy)
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xFFE8F5F0),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Center(
                child: Text("Heart Rate Graph (24h)"),
              ),
            ),

            SizedBox(height: 20),

            // ⏱ Filter
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: () {}, child: Text("24H")),
                ElevatedButton(onPressed: () {}, child: Text("7D")),
              ],
            ),

            SizedBox(height: 30),

            // 🔔 Alert
            Text("Alert Settings",
                style: TextStyle(fontWeight: FontWeight.bold)),

            SizedBox(height: 10),

            SwitchListTile(
              title: Text("Notify when abnormal heart rate"),
              value: true,
              onChanged: (val) {},
            ),
          ],
        ),
      ),
    );
  }
}