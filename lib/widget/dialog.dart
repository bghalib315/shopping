import 'package:flutter/material.dart';
import 'package:ourpro/helper/local_database.dart';



int GetErrorDialog(
    BuildContext context, String title, Widget body, Function() action) {
  var res = 0;
  showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("$title"),
          content: Container(
              constraints: const BoxConstraints(
                  minWidth: 200, maxWidth: 300, maxHeight: 500, minHeight: 250),
              child: Center(child: body)),
          actions: [
            TextButton(
                onPressed: () {
                  res = 0;
                  Navigator.of(context).pop();
                },
                child: const Text("Close")),
            TextButton(
              onPressed: () {
                res = 1;
                Navigator.pop(context);
              },
              child: const Text('Ok'),
            ),
          ],
          actionsAlignment: MainAxisAlignment.center,
        );
      });

  return res;
}

void GetDeleteDialog(BuildContext context, String title, Widget body) {
  showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("$title"),
          content: Container(
              constraints: const BoxConstraints(
                  minWidth: 200, maxWidth: 300, maxHeight: 500, minHeight: 250),
              child: Center(child: body)),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text("Close")),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Ok'),
            ),
          ],
          actionsAlignment: MainAxisAlignment.center,
        );
      });
}

void getdialog(BuildContext context, String title, Widget body, String tbl,
    int ind) async {
  bool state;
  showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("$title"),
          content: Container(
              constraints: const BoxConstraints(
                  minWidth: 200, maxWidth: 300, maxHeight: 500, minHeight: 250),
              child: Center(child: body)),
          actions: [
            TextButton(
                onPressed: () {
                  state = false;
                  Navigator.of(context).pop();
                },
                child: const Text("Close")),
            TextButton(
              onPressed: () async {
                await SQL_Helper().deleteById(tbl, ind);
                Navigator.pop(context);
              },
              child: const Text('Ok'),
            ),
          ],
          actionsAlignment: MainAxisAlignment.center,
        );
      });
}
