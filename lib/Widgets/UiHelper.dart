import 'package:flutter/material.dart';

class UiHelper {
  static customeAlret(BuildContext context, String text) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(text,style: TextStyle(fontWeight: FontWeight.bold),),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Ok"),
            ),
          ],
        );
      },
    );
  }

  static showBox(
    TextEditingController controlle1,
    TextEditingController controller2,
    BuildContext context,
    VoidCallback voidcallback1,
    VoidCallback voidcallback2,
    String constext1,
    String constext2,
    String boxtitle,
    IconData iconData1,
    IconData iconData2,
    String btntext1,
    String btntext2
  ) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(boxtitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 300,
                height: 45,
                child: TextField(
                  controller: controlle1,
                  decoration: InputDecoration(
                    suffixIcon: Icon(iconData1),
                    label: Text(constext1),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 15,
              ),
              SizedBox(
                width: 300,
                height: 45,
                child: TextField(
                  controller: controller2,
                  decoration: InputDecoration(
                    suffixIcon: Icon(iconData2),
                    label: Text(constext2),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),
            ],
          ),
          actions: [
            SizedBox(
              height: 35,
              width: 90,
              child: OutlinedButton(onPressed: voidcallback1, child: Text(btntext1,style: TextStyle(color: Colors.white),),style: OutlinedButton.styleFrom(backgroundColor: Colors.blueGrey),),
            ),

             SizedBox(
              height: 35,
              width: 100,
              child: OutlinedButton(onPressed: voidcallback2, child: Text(btntext2,style: TextStyle(color: Colors.white),),style: OutlinedButton.styleFrom(backgroundColor: Colors.blueGrey),),
            ),
          ],
        );
      },
    );
  }
}
