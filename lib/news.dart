import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  bool isLoading = true;
  List articles = [];

  @override
  void initState() {
    super.initState();
    fetchNews();
  }

  Future<void> fetchNews() async {
    try {
      final url = Uri.parse("https://newsapi.org/v2/everything?q=sports&apiKey=API_KEY");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          // توقع إن الـ API بيرجع list باسم articles
          articles = data["articles"] ?? [];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("Football News 📰"),
        backgroundColor: Colors.greenAccent,
      ),
      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(color: Colors.greenAccent),
      )
          : articles.isEmpty
          ? const Center(
        child: Text(
          "No News Found",
          style: TextStyle(color: Colors.white70),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final item = articles[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 15),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.sports_soccer,
                color: Colors.green,
              ),
              title: Text(
                item["title"] ?? "",
                style: const TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                item["description"] ?? "",
                style: const TextStyle(color: Colors.white70),
              ),
            ),
          );
        },
      ),
    );
  }
}
