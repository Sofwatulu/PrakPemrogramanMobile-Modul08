import 'dart:convert'; // <-- PASTIKAN BARIS INI ADA
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'screen_arguments.dart';
import 'tujuan.dart';

class Home extends StatefulWidget {
  // ... (sisa kode Anda sudah benar)
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? gameId,
      title,
      thumbnail,
      shortDescription,
      description,
      genre,
      platform,
      release,
      cover,
      publisher;

  bool _isLoading = true;

  Future<void> getGame(String gameId) async {
    try {
      final response = await http.get(
        Uri.parse('https://www.freetogame.com/api/game?id=$gameId'),
      );
      if (response.statusCode == 200) {
        final results = jsonDecode(response.body); // jsonDecode memerlukan dart:convert
        setState(() {
          this.gameId = gameId;
          title = results['title'];
          thumbnail = results['thumbnail'];
          shortDescription = results['short_description'];
          description = results['description'];
          genre = results['genre'];
          platform = results['platform'];
          publisher = results['publisher'];
          release = results['release_date'];
          if (results['screenshots'] != null &&
              results['screenshots'].isNotEmpty) {
            cover = results['screenshots'][0]['image'];
          }
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    getGame('475');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0081c9),
      body: SafeArea(
        child: Center(
          child: _isLoading
              ? const CircularProgressIndicator(color: Colors.white)
              : Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                child: Container(
                  padding: const EdgeInsets.all(15),
                  margin: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Image.network(thumbnail ?? ''),
                      const SizedBox(height: 15),
                      Text(
                        title ?? 'No Title',
                        style: const TextStyle(fontSize: 24),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text("Genre: ${genre ?? ''}"),
                              Text("Platform: ${platform ?? ''}"),
                            ],
                          ),
                          Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text("Publisher: ${publisher ?? ''}"),
                              Text("Release: ${release ?? ''}"),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    Tujuan.routeName, // Ini akan memanggil '/tujuan'
                    arguments: ScreenArguments(
                      cover: cover ?? '',
                      title: title ?? 'No Title',
                      description: description ?? '',
                      shortDesc: shortDescription ?? '',
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}