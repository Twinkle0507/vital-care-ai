import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class RoutineScreen extends StatefulWidget {
  @override
  _RoutineScreenState createState() => _RoutineScreenState();
}

class _RoutineScreenState extends State<RoutineScreen> {

  List<String> summaries = [];
  File? image;

  final picker = ImagePicker();

  //////////////////////////////////////////////////////
  // 📷 PICK IMAGE
  //////////////////////////////////////////////////////
  Future pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        image = File(picked.path);
      });

      uploadImage();
    }
  }

  //////////////////////////////////////////////////////
  // 🚀 UPLOAD TO DJANGO
  //////////////////////////////////////////////////////
  Future uploadImage() async {
    if (image == null) return;

    var request = http.MultipartRequest(
      'POST',
      Uri.parse("http://10.167.135.128:8000/api/upload-report/"),
    );

    request.files.add(
      await http.MultipartFile.fromPath('image', image!.path),
    );

    var res = await request.send();

    var response = await http.Response.fromStream(res);
    var data = jsonDecode(response.body);

    setState(() {
      summaries.add(data["summary"]); // 🔥 add summary
    });
  }

  //////////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFF6F7FB),

      child: Column(
        children: [

          // 🔝 HEADER
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text("Medical Reports",
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),

                GestureDetector(
                  onTap: pickImage,
                  child: CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Icon(Icons.upload, color: Colors.white),
                  ),
                )
              ],
            ),
          ),

          //////////////////////////////////////////////////////
          // 📄 SUMMARY LIST
          //////////////////////////////////////////////////////
          Expanded(
            child: summaries.isEmpty
                ? Center(child: Text("No reports uploaded"))
                : ListView.builder(
                    itemCount: summaries.length,
                    itemBuilder: (context, index) {

                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 5)
                          ],
                        ),
                        child: Text(
                          summaries[index],
                          style: TextStyle(fontSize: 14),
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }
}