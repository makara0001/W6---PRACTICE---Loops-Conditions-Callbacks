import 'package:flutter/material.dart';

class Joke {
  final String title;
  final String description;
  bool isFavorite;

  Joke({
    required this.title,
    required this.description,
    this.isFavorite = false,
  });
}

final List<Joke> jokeDatabase = [
  Joke(
    title: 'Why does Goku love going to the gym?',
    description: 'Because he always wants to hit a new Saiyan-level!',
  ),
  Joke(
    title: 'What do you call a titan that drinks too much coffee?',
    description: 'The Attack-on-Titan-ium energy!',
  ),
  Joke(
    title: 'Why did Naruto open a ramen shop?',
    description: 'Because he wanted to make some dough, Believe It!',
  ),
  Joke(
    title: 'How does Light Yagami keep track of his homework?',
    description: 'He puts it in his Death Notebook.',
  ),
  Joke(
    title: 'Why are biological anime programmers so bad at spelling?',
    description: 'Because they can\'t C#!',
  ),
];

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: JokesScreen()),
);

class JokesScreen extends StatefulWidget {
  const JokesScreen({super.key});

  @override
  State<JokesScreen> createState() {
    return _JokesScreenState();
  }
}

class _JokesScreenState extends State<JokesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Favorite Jokes",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        children: [
          for (final joke in jokeDatabase)
            ListTile(
              title: Text(
                joke.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(joke.description),
              trailing: IconButton(
                icon: Icon(
                  joke.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: joke.isFavorite ? Colors.red : Colors.grey,
                ),
                onPressed: () {
                  setState(() {
                    joke.isFavorite = !joke.isFavorite;
                  });
                },
              ),
            ),
        ],
      ),
    );
  }
}
