import 'package:flutter/material.dart';
import 'pages/form_page.dart';
import 'pages/movie_api_page.dart';

void main() {
  runApp(const CinemaKita());
}

class CinemaKita extends StatelessWidget {
  const CinemaKita({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CinemaKita',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0C29), 
      appBar: AppBar(
        title: const Text("CINEMAKITA", 
          style: TextStyle(
            color: Colors.purpleAccent, 
            fontWeight: FontWeight.w900, 
            letterSpacing: 3
          )
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Promo Tiket Ungu Aktif!")),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6A11CB), Color(0xFF2575FC)], 
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.4), 
                      blurRadius: 20, 
                      offset: const Offset(0, 10)
                    )
                  ],
                ),
                child: const Row(
                  children: [
                    Icon(Icons.confirmation_num, size: 40, color: Colors.white),
                    SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        "PROMO: DISKON NONTON 50% KHUSUS HARI INI!", 
                        style: TextStyle(
                          color: Colors.white, 
                          fontSize: 18, 
                          fontWeight: FontWeight.bold
                        )
                      )
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 60),
            
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purpleAccent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const MovieApiPage())
              ),
              child: const Text("JELAJAHI FILM", 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
              ),
            ),
            
            const SizedBox(height: 15),

            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.purpleAccent, width: 2),
                minimumSize: const Size(double.infinity, 60),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Navigator.push(
                context, 
                MaterialPageRoute(builder: (_) => const FormReviewPage())
              ),
              child: const Text("TULIS REVIEW", 
                style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold)
              ),
            ),
          ],
        ),
      ),
    );
  }
}