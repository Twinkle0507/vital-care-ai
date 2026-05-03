import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../services/api_service.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:permission_handler/permission_handler.dart';

class AvatarScreen extends StatefulWidget {
  @override
  _AvatarScreenState createState() => _AvatarScreenState();
}

class _AvatarScreenState extends State<AvatarScreen> {

  TextEditingController controller = TextEditingController();
  String reply = "";

  FlutterTts tts = FlutterTts();
  SpeechToText speech = SpeechToText();

  bool isListening = false;

  //////////////////////////////////////////////////////
  // 🔊 SPEAK (AI बोले)
  //////////////////////////////////////////////////////
  void speak(String text) async {
  await tts.setLanguage("en-IN"); // more natural
  await tts.setPitch(1.1);
  await tts.setSpeechRate(0.45);

  await tts.speak(text);
}

  //////////////////////////////////////////////////////
  // 🎤 MIC (सिर्फ record करेगा)
  //////////////////////////////////////////////////////
  void startListening() async {
  bool available = await speech.initialize();

  if (available) {
    speech.listen(
      listenMode: ListenMode.dictation,
      partialResults: true,
      onResult: (result) async {

        if (result.finalResult) {

          String userMsg = result.recognizedWords;

          String res = await ApiService.sendChat(userMsg);

          setState(() {
            reply = res;
          });

          speak(res);

          // 🔥 फिर से सुनना शुरू
          startListening();
        }
      },
    );
  }
}
  //////////////////////////////////////////////////////
  // 📤 SEND (यहीं API call होगा)
  //////////////////////////////////////////////////////
  void sendMessage() async {
    String msg = controller.text.trim();
    if (msg.isEmpty) return;

    // 🔴 mic बंद
    speech.stop();
    setState(() => isListening = false);

    String res = await ApiService.sendMessage(msg);

    setState(() {
      reply = res;
    });

    // 🔊 AI बोले
    speak(res);
  }

  //////////////////////////////////////////////////////
  // UI
  //////////////////////////////////////////////////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          SizedBox(height: 50),

          //////////////////////////////////////////////////////
          // 🤖 AVATAR CENTER
          //////////////////////////////////////////////////////
          Column(
            children: [

              SizedBox(height: 20),

              Center(
                child: SizedBox(
                  height: 200,
                  width: 200,
                  child: Lottie.asset('assets/Robot-Bot 3D.json'),
                ),
              ),

              SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  reply.isEmpty ? "Ask me anything..." : reply,
                  style: TextStyle(color: Colors.white, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),

          //////////////////////////////////////////////////////
          // 🔽 INPUT AREA
          //////////////////////////////////////////////////////
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: controller,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: "Type or speak...",
                      hintStyle: TextStyle(color: Colors.grey),
                      filled: true,
                      fillColor: Colors.grey[900],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                // 🎤 MIC BUTTON
                CircleAvatar(
                  backgroundColor: isListening ? Colors.red : Colors.orange,
                  child: IconButton(
                    icon: Icon(Icons.mic, color: Colors.white),
                    onPressed: startListening,
                  ),
                ),

                SizedBox(width: 10),

                // 📤 SEND BUTTON
                CircleAvatar(
                  backgroundColor: Colors.green,
                  child: IconButton(
                    icon: Icon(Icons.send, color: Colors.white),
                    onPressed: sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}