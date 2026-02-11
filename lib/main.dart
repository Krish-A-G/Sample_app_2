import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Club {
  String name;
  String about;
  String type;
  String logo;

  Club(this.name, this.about, this.type, this.logo);
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Club> clubs = [
    Club("Tech Club", "Coding and AI projects", "Tech",
        "https://cdn-icons-png.flaticon.com/512/2721/2721297.png"),
    Club("Art Club", "Drawing and creativity", "Arts",
        "https://cdn-icons-png.flaticon.com/512/686/686589.png"),
    Club("Sports Club", "Games and fitness", "Sports",
        "https://cdn-icons-png.flaticon.com/512/857/857455.png"),
  ];

  String search = "";
  String picked = "All";

  @override
  Widget build(BuildContext context) {
    var nav = Navigator.of(context);

    var visible = clubs.where((c) {
      return c.name.toLowerCase().contains(search.toLowerCase()) &&
          (picked == "All" || c.type == picked);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Clubs")),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            decoration: const InputDecoration(
              hintText: "Search clubs",
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (v) => setState(() => search = v),
          ),
        ),
        DropdownButton(
          value: picked,
          items: ["All", "Tech", "Arts", "Sports"]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) => setState(() => picked = v!),
        ),
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            children: visible.map((c) {
              return Card(
                child: InkWell(
                  onTap: () => nav.push(
                    MaterialPageRoute(builder: (_) => Join(club: c)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.network(c.logo, height: 60),
                      const SizedBox(height: 8),
                      Text(c.name),
                      Text(c.type),
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: Text(
                          c.about,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 12),
                        ),
                      )
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        )
      ]),
    );
  }
}

class Join extends StatefulWidget {
  final Club club;
  const Join({super.key, required this.club});

  @override
  State<Join> createState() => _JoinState();
}

class _JoinState extends State<Join> {
  var formKey = GlobalKey<FormState>();

  String id = "";
  String name = "";
  String email = "";
  String reason = "";

  @override
  Widget build(BuildContext context) {
    var nav = Navigator.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(widget.club.name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(children: [
            TextFormField(
              decoration: const InputDecoration(labelText: "Student ID"),
              validator: (v) => v!.isEmpty ? "Enter ID" : null,
              onSaved: (v) => id = v!,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: "Name"),
              validator: (v) => v!.isEmpty ? "Enter Name" : null,
              onSaved: (v) => name = v!,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: "Email"),
              validator: (v) =>
                  !RegExp(r'\S+@\S+\.\S+').hasMatch(v!) ? "Invalid Email" : null,
              onSaved: (v) => email = v!,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: "Why join"),
              onSaved: (v) => reason = v ?? "",
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  formKey.currentState!.save();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Enrollment Submitted")),
                  );
                  nav.pop();
                }
              },
              child: const Text("Submit"),
            )
          ]),
        ),
      ),
    );
  }
}
