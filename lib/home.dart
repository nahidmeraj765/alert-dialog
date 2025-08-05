import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    void showAlertDialog() {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Login Alert"),
          content: Text("Are you sure, you want to continue?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("No", style: TextStyle(color: Colors.red)),
            ),
            TextButton(
              onPressed: () {},
              child: Text("Yes", style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );
    }

    void showAlertDialogWithIcon() {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text("Blocked by Play Protect"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(Icons.warning, color: Colors.red),
                  SizedBox(width: 10),
                  Text("WARNING!"),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "Play Protect doesn't recognize this app's developer. Apps from unknown developers can sometimes be unsafe.",
              ),
              SizedBox(height: 20),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {},
              child: Text(
                "INSTALL ANYWAY",
                style: TextStyle(color: Colors.green[400]),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[400],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
              ),
              child: Text("OK"),
            ),
          ],
        ),
      );
    }

    void showSimpleDialog() {
      showDialog(
        context: context,
        builder: (context) => SimpleDialog(
          title: Text("Call 'Abbu' from"),
          children: [
            Column(
              children: [
                Row(
                  children: [
                    SizedBox(width: 10),
                    Icon(Icons.phone),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("SIM1"), Text("Banglalink")],
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    SizedBox(width: 10),
                    Icon(Icons.phone),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [Text("SIM2"), Text("Teletalk")],
                    ),
                    SizedBox(height: 5),
                  ],
                ),
              ],
            ),
          ],
        ),
      );
    }

    void showBottomSheetAlert() {
      showModalBottomSheet(context: context, builder: (context) => Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.share),
              title: Text("Share"),
              onTap: (){},
            ),
            ListTile(
              leading: Icon(Icons.link),
              title: Text("Get link"),
              onTap: (){},
            ),
            ListTile(
              leading: Icon(Icons.edit),
              title: Text("Edit name"),
              onTap: (){},
            ),
            ListTile(
              leading: Icon(Icons.delete),
              title: Text("Delete collection"),
              onTap: (){},
              onLongPress: (){},
            ),
          ],
        ),
      ));
    }

    return Scaffold(
      appBar: AppBar(title: Text("Alert Dialog"), centerTitle: true, backgroundColor: const Color.fromARGB(255, 183, 206, 245),),
      backgroundColor: const Color.fromARGB(255, 217, 227, 244),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OutlinedButton(
              onPressed: () {
                showAlertDialog();
              },
              child: Text("Log In"),
            ),
            SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                showAlertDialogWithIcon();
              },
              child: Text("Install"),
            ),
            SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                showSimpleDialog();
              },
              child: Text("Sim Manager"),
            ),
            SizedBox(height: 20),
            OutlinedButton(
              onPressed: () {
                showBottomSheetAlert();
              },
              child: Text("Options"),
            ),
          ],
        ),
      ),
    );
  }
}
