import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: AlertExample()));
}

class AlertExample extends StatelessWidget {
  void showAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Alert Dialog"),
          content: Text("This is a simple alert dialog box."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close the dialog
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Alert Dialog Example")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => showAlert(context),
          child: Text("Show Alert"),
        ),
      ),
    );
  }
}
