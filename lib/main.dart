import 'package:flutter/material.dart';

void main() {
  runApp(const HairBeardApp());
}

class HairBeardApp extends StatelessWidget {
  const HairBeardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Haircut & Beard Style Recommender",
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const RecommenderPage(),
    );
  }
}

class RecommenderPage extends StatefulWidget {
  const RecommenderPage({super.key});

  @override
  State<RecommenderPage> createState() => _RecommenderPageState();
}

class _RecommenderPageState extends State<RecommenderPage> {
  String? _selectedFaceShape;

  // List of face shapes
  final List<String> _faceShapes = ['Round', 'Oval', 'Square', 'Diamond', 'Triangle'];

  // Recommendations for each face shape
  final Map<String, Map<String, String>> recommendations = {
    'Round': {'Haircut': 'Medium or short hairstyle', 'Beard': 'Short beard'},
    'Oval': {'Haircut': 'Any hairstyle works', 'Beard': 'Optional short beard'},
    'Square': {'Haircut': 'Short, clean hairstyle', 'Beard': 'Short beard'},
    'Diamond': {'Haircut': 'Short to medium hairstyle', 'Beard': 'Short beard'},
    'Triangle': {'Haircut': 'Short to medium hairstyle', 'Beard': 'Short to medium beard'},
  };

  // Images for each face shape
  final Map<String, String> images = {
    'Round': 'assets/roundf.jpg',
    'Oval': 'assets/oval.jpg',
    'Square': 'assets/squaref.jpg',
    'Diamond': 'assets/diamond.jpg',
    'Triangle': 'assets/triangle.jpg',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Haircut & Beard Recommender")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Dropdown to select face shape
              DropdownButtonFormField<String>(
                value: _selectedFaceShape,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Select your face shape',
                ),
                items: _faceShapes
                    .map((face) => DropdownMenuItem(
                  value: face,
                  child: Text(face),
                ))
                    .toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedFaceShape = newValue;
                  });
                },
              ),
              const SizedBox(height: 24),

              // Show content only if a face shape is selected
              if (_selectedFaceShape != null) ...[
                // Image with rounded corners
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    images[_selectedFaceShape!]!,
                    width: 900,
                    height: 340,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 24),

                // Haircut Card
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Card(
                    color: Colors.green[50],
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.content_cut, size: 36, color: Colors.green),
                      title: const Text(
                        'Recommended Haircut',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(recommendations[_selectedFaceShape!]!['Haircut']!),
                    ),
                  ),
                ),

                // Beard Card
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Card(
                    color: Colors.green[50],
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.face, size: 36, color: Colors.green),
                      title: const Text(
                        'Recommended Beard',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(recommendations[_selectedFaceShape!]!['Beard']!),
                    ),
                  ),
                ),
              ],

              // Default message if nothing selected
              if (_selectedFaceShape == null)
                const Padding(
                  padding: EdgeInsets.only(top: 32.0),
                  child: Text(
                    'Please select your face shape above to see recommendations.',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}