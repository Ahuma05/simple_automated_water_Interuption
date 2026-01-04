import 'package:flutter/material.dart';

class CreateNoticeScreen extends StatelessWidget {
  const CreateNoticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final areaController = TextEditingController();
    final messageController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("New Water Interruption")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: areaController,
                  decoration: const InputDecoration(
                    labelText: "Affected Area",
                    prefixIcon: Icon(Icons.location_on),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: messageController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: "Notification Message",
                    prefixIcon: Icon(Icons.message),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.send),
                    label: const Text("SEND NOTIFICATION"),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Notification sent successfully"),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
