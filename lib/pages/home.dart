import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? quote, author;
  bool isLoading = true; // Add loading state
  bool business = true,
      amazing = false,
      fitness = false,
      happiness = false,
      love = false;

  Future<void> fetchQuotes(String category) async {
    setState(() {
      isLoading = true;
    });

    try {
      final response = await http.get(
        Uri.parse("https://api.api-ninjas.com/v1/quotes?category=$category"),
        headers: {
          'X-Api-Key': 'c6ymQSpn7bMum9c2vMPKkQ==UE7mso7m2Hns4pZv', // Fixed: was 'X-Api-key', should be 'X-Api-Key'
        },
      );

      print('Response status: ${response.statusCode}'); // Debug line
      print('Response body: ${response.body}'); // Debug line

      if (response.statusCode == 200) {
        List<dynamic> jsonData = jsonDecode(response.body);
        if (jsonData.isNotEmpty) {
          Map<String, dynamic> quoteData = jsonData[0];
          setState(() {
            quote = quoteData["quote"];
            author = quoteData["author"];
            isLoading = false;
          });
        } else {
          setState(() {
            quote = "No quotes found for this category";
            author = "Try another category";
            isLoading = false;
          });
        }
      } else {
        setState(() {
          quote = "API Error: ${response.statusCode}";
          author = response.body;
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        quote = "Network error occurred: $e";
        author = "Check your connection";
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    fetchQuotes('business');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Stack(
          children: [
            Image.asset(
              "assets/quotes.jpg",
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width, // Fixed: was using height
              fit: BoxFit.cover,
            ),
            SafeArea( // Added SafeArea for better device compatibility
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: Text(
                      'Quotify',
                      style: TextStyle(
                        color: Colors.blueGrey,
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  Container(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            business = true;
                            fitness = false;
                            happiness = false;
                            amazing = false;
                            love = false;
                            await fetchQuotes("business");
                            setState(() {});
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 5,
                            ),
                            margin: EdgeInsets.only(left: 20),
                            decoration: BoxDecoration(
                              color: business ? Colors.teal : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Business',
                              style: TextStyle(
                                color: business ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        GestureDetector(
                          onTap: () async {
                            business = false;
                            fitness = false;
                            happiness = false;
                            amazing = true;
                            love = false;
                            await fetchQuotes("amazing");
                            setState(() {});
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 5,
                            ),
                            margin: EdgeInsets.only(left: 20),
                            decoration: BoxDecoration(
                              color: amazing ? Colors.teal : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Amazing',
                              style: TextStyle(
                                color: amazing ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        GestureDetector(
                          onTap: () async {
                            business = false;
                            fitness = true;
                            happiness = false;
                            amazing = false;
                            love = false;
                            await fetchQuotes("fitness");
                            setState(() {});
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 5,
                            ),
                            margin: EdgeInsets.only(left: 20),
                            decoration: BoxDecoration(
                              color: fitness ? Colors.teal : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Fitness',
                              style: TextStyle(
                                color: fitness ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        GestureDetector(
                          onTap: () async {
                            business = false;
                            fitness = false;
                            happiness = true;
                            amazing = false;
                            love = false;
                            await fetchQuotes("happiness");
                            setState(() {});
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 5,
                            ),
                            margin: EdgeInsets.only(left: 20),
                            decoration: BoxDecoration(
                              color: happiness ? Colors.teal : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Happiness',
                              style: TextStyle(
                                color: happiness ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        GestureDetector(
                          onTap: () async {
                            business = false;
                            fitness = false;
                            happiness = false;
                            amazing = false;
                            love = true;
                            await fetchQuotes("love");
                            setState(() {});
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 5,
                            ),
                            margin: EdgeInsets.only(left: 20, right: 20),
                            decoration: BoxDecoration(
                              color: love ? Colors.teal : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              'Love',
                              style: TextStyle(
                                color: love ? Colors.white : Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 40),

                  Container(
                    margin: EdgeInsets.only(left: 20, right: 20),
                    height: MediaQuery.of(context).size.height / 1.75,
                    decoration: BoxDecoration(
                      color: Colors.white38,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: isLoading
                        ? Center(
                      child: CircularProgressIndicator(
                        color: Colors.teal,
                      ),
                    )
                        : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            quote ?? "No quote available", // Use null-aware operator
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        SizedBox(height: 60),
                        Text(
                          '- ${author ?? "Unknown"}', // Use null-aware operator
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.end,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}