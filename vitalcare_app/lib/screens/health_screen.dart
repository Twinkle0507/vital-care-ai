import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/api_service.dart';

class HealthScreen extends StatefulWidget {
  @override
  _HealthScreenState createState() => _HealthScreenState();
}

class _HealthScreenState extends State<HealthScreen> {

  String selectedRange = "24h";
  final List<String> ranges = ["24h", "1M", "1Y"];

  double temp = 0;
  int hr = 0;

  List<double> tempData = [];
  List<double> hrData = [];

  @override
  void initState() {
    super.initState();

    fetchData();

    Timer.periodic(Duration(seconds: 5), (_) {
      fetchData();
    });
  }

  //////////////////////////////////////////////////////
  // 🔥 FETCH DATA FROM DJANGO
  //////////////////////////////////////////////////////
  void fetchData() async {
    try {
      var data = await ApiService.getLatestData();

      setState(() {
        temp = (data["temperature"] ?? 0).toDouble();
        hr = data["heart_rate"] ?? 0;

        tempData.add(temp);
        hrData.add(hr.toDouble());

        if (tempData.length > 10) tempData.removeAt(0);
        if (hrData.length > 10) hrData.removeAt(0);
      });
    } catch (e) {
      print("Error fetching data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF6F7FB),

      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          children: [

            SizedBox(height: 10),

            // 🔝 SUMMARY BOXES
            Row(
              children: [
                Expanded(
                  child: summaryBox(
                    "Temperature",
                    "${temp.toStringAsFixed(1)}°C",
                    Colors.green,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: summaryBox(
                    "Heart Rate",
                    "$hr BPM",
                    Colors.red,
                  ),
                ),
              ],
            ),

            SizedBox(height: 25),

            // 🌡 TEMPERATURE
            buildSection(
              title: "Temperature",
              value: "${temp.toStringAsFixed(1)}°C",
              color: Colors.green,
              data: tempData,
            ),

            SizedBox(height: 25),

            // ❤️ HEART RATE
            buildSection(
              title: "Heart Rate",
              value: "$hr BPM",
              color: Colors.red,
              data: hrData,
            ),
          ],
        ),
      ),
    );
  }

  //////////////////////////////////////////////////////
  // 🔧 SUMMARY BOX
  //////////////////////////////////////////////////////
  Widget summaryBox(String title, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(value,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          Text(title, style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  //////////////////////////////////////////////////////
  // 🔧 SECTION (GRAPH)
  //////////////////////////////////////////////////////
  Widget buildSection({
    required String title,
    required String value,
    required Color color,
    required List<double> data,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // TITLE
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),

        SizedBox(height: 10),

        // RANGE SELECTOR
        Row(
          children: ranges.map((range) {
            bool isSelected = selectedRange == range;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedRange = range;
                });
              },
              child: Container(
                margin: EdgeInsets.only(right: 8),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isSelected ? color : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: color),
                ),
                child: Text(
                  range,
                  style: TextStyle(
                    fontSize: 12,
                    color: isSelected ? Colors.white : color,
                  ),
                ),
              ),
            );
          }).toList(),
        ),

        SizedBox(height: 12),

        // 📊 GRAPH
        Container(
          height: 120,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: data.isEmpty
              ? Center(child: Text("No data"))
              : LineChart(
                  LineChartData(
                    gridData: FlGridData(show: false),
                    titlesData: FlTitlesData(show: false),
                    borderData: FlBorderData(show: false),

                    lineBarsData: [
                      LineChartBarData(
                        spots: data
                            .asMap()
                            .entries
                            .map((e) => FlSpot(e.key.toDouble(), e.value))
                            .toList(),
                        isCurved: true,
                        color: color,
                        barWidth: 3,

                        belowBarData: BarAreaData(
                          show: true,
                          color: color.withOpacity(0.2),
                        ),

                        dotData: FlDotData(show: false),
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}