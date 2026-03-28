import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> posts = ["Marketing Tips", "Design Ideas", "Content Plan"];

  void addPost(String post) {
    setState(() {
      posts.add(post);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      appBar: AppBar(
        title: const Text("Dashboard"),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff6A11CB), Color(0xff2575FC)],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage("https://i.pravatar.cc/300"),
              ),
              title: Text("Afia Jabeen"),
              subtitle: Text("Social Media Manager"),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _statCard("Followers", "12K", Colors.blue)),
                const SizedBox(width: 10),
                Expanded(child: _statCard("Posts", "120", Colors.orange)),
                const SizedBox(width: 10),
                Expanded(child: _statCard("Likes", "8K", Colors.pink)),
              ],
            ),
            const SizedBox(height: 25),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Quick Actions",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _quickAction(Icons.add, "Post"),
                _quickAction(Icons.schedule, "Schedule"),
                _quickAction(Icons.bar_chart, "Stats"),
                _quickAction(Icons.campaign, "Ads"),
              ],
            ),
            const SizedBox(height: 25),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Recent Posts",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            Column(
              children: posts.map((post) => _postCard(post)).toList(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        onPressed: () async {
          final newPost = await showDialog<String>(
            context: context,
            builder: (context) => const AddPostDialog(),
          );
          if (newPost != null && newPost.isNotEmpty) addPost(newPost);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _statCard(String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _quickAction(IconData icon, String text) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.deepPurple.withOpacity(0.1),
          child: Icon(icon, color: Colors.deepPurple),
        ),
        const SizedBox(height: 5),
        Text(text),
      ],
    );
  }

  Widget _postCard(String title) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: const Text("Tap to manage"),
        trailing: const Icon(Icons.more_vert),
      ),
    );
  }
}

class AddPostDialog extends StatefulWidget {
  const AddPostDialog({super.key});

  @override
  State<AddPostDialog> createState() => _AddPostDialogState();
}

class _AddPostDialogState extends State<AddPostDialog> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Add New Post"),
      content: TextField(
        controller: controller,
        decoration: const InputDecoration(hintText: "Write your post..."),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context, controller.text);
          },
          child: const Text("Post"),
        ),
      ],
    );
  }
}