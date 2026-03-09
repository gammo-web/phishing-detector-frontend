import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(PhishingApp());
}

class PhishingApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Phishing Detector',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFF0A1F44),
        scaffoldBackgroundColor: Color(0xFFF4F6FA),
      ),
      home: EmailChecker(),
    );
  }
}

class EmailChecker extends StatefulWidget {
  @override
  _EmailCheckerState createState() => _EmailCheckerState();
}

class _EmailCheckerState extends State<EmailChecker> {
  final TextEditingController _controller = TextEditingController();

  String resultText = "";
  Color resultColor = Colors.grey;
  bool isLoading = false;
  double probability = 0;

  Future<void> checkEmail() async {
    setState(() {
      isLoading = true;
      resultText = "";
      probability = 0;
    });

    try {
      final response = await http.post(
        Uri.parse('https://phishing-email-backend.onrender.com/predict'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": _controller.text}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          probability = (data['probability'] / 100);

          if (data['prediction'] == "phishing") {
            resultText = "⚠ PHISHING DETECTED";
            resultColor = Colors.red;
          } else {
            resultText = "✅ SAFE EMAIL";
            resultColor = Colors.green;
          }
        });
      } else {
        setState(() {
          resultText = "Server error. Try again.";
          resultColor = Colors.orange;
        });
      }
    } catch (e) {
      setState(() {
        resultText = "Network error. Check connection.";
        resultColor = Colors.orange;
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  void clearEmail() {
    _controller.clear();
    setState(() {
      resultText = "";
      probability = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF0A1F44),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.security),
            SizedBox(width: 10),
            Text("Phishing Detector"),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20),

              Text(
                "Paste an email below and our AI will analyze whether it is phishing or legitimate.",
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 20),

              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: TextField(
                    controller: _controller,
                    maxLines: 6,
                    decoration: InputDecoration(
                      hintText: "Paste email content here...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: isLoading ? null : checkEmail,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF0A1F44),
                  padding: EdgeInsets.all(15),
                ),
                child: isLoading
                    ? SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                    : Text("Analyze Email", style: TextStyle(fontSize: 18)),
              ),

              SizedBox(height: 10),

              ElevatedButton(
                onPressed: clearEmail,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding: EdgeInsets.all(12),
                ),
                child: Text("Clear Email"),
              ),

              SizedBox(height: 30),

              if (resultText != "")
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          resultText,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: resultColor,
                          ),
                        ),

                        SizedBox(height: 20),

                        Text("Risk Level", style: TextStyle(fontSize: 16)),

                        SizedBox(height: 10),

                        LinearProgressIndicator(
                          value: probability,
                          minHeight: 10,
                          backgroundColor: Colors.grey[300],
                          color: resultColor,
                        ),

                        SizedBox(height: 10),

                        Text(
                          "Probability: ${(probability * 100).toStringAsFixed(1)}%",
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
