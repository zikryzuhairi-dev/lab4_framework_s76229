import 'package:flutter/material.dart';
void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ClubForm(),
  ));
}
class ClubForm extends StatefulWidget {
  const ClubForm({super.key});
  @override
  State<ClubForm> createState() =>
      _ClubFormState();
}
class
_ClubFormState extends State<ClubForm> {
// TODO 1: Create the form key
final formKey = GlobalKey<FormState>();
final TextEditingController nameController = TextEditingController();
final TextEditingController ageController = TextEditingController();
String result =
    '';
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text('Join Sports Club')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name'
                ,
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
// TODO 2: Return the error message 'Name is required'
                  return 'Name is required ';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: ageController,
// TODO 3: Show the number keyboard
              keyboardType:
              TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Age'
                ,
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Age is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
// TODO 4: Use setState to set result to
// 'Welcome, <name> (age <age>)'
                  setState(() {
                    result =
                    'Welcome, ${nameController.text} (age ${ageController.text})';
                  });
                }
              },
              child: const Text('Join'),
            ),
            const SizedBox(height: 16),
            Text(result, style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    ),
  );
}
}