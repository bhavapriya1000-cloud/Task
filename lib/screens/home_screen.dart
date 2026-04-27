import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController controller = TextEditingController();
  int? editingIndex;

  final box = Hive.box('tasksBox');

  void addData() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      if (editingIndex == null) {
        box.add(text); // ADD
      } else {
        box.putAt(editingIndex!, text); // EDIT
        editingIndex = null;
      }

      controller.clear();
    });
  }

  void deleteData(int index) {
    setState(() {
      box.deleteAt(index);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        foregroundColor: Colors.black,
        title: Text(
          "WINZ",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
        actions: [
          SizedBox(width: 15),
          Icon(Icons.person),
          SizedBox(width: 15),
          Icon(Icons.menu),
          SizedBox(width: 15),
          Icon(Icons.settings),
          SizedBox(width: 15),
        ],
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: "Ask Cosmos AI",
                fillColor: Colors.grey,
                filled: true,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            SizedBox(height: 20),

            Text(
              "Task",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: controller,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter task",
                labelStyle: TextStyle(color: Colors.white),
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: addData,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrangeAccent,
                foregroundColor: Colors.black,
              ),
              child: Text("Add"),
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: box.length,
                itemBuilder: (context, index) {
                  final task = box.getAt(index);

                  return ListTile(
                    title: Text(
                      task,
                      style: TextStyle(color: Colors.white),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () {
                            setState(() {
                              controller.text = task;
                              editingIndex = index;
                            });
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteData(index),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
