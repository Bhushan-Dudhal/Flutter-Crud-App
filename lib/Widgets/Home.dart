import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:crud/Widgets/Setting.dart';
import 'package:crud/Widgets/UiHelper.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();

  TextEditingController uptname = TextEditingController();
  TextEditingController uptemail = TextEditingController();
  showCretBox() {
    return UiHelper.showBox(
      name,
      email,
      context,
      () {
        Navigator.pop(context);
      },
      () {
        create(name.text, email.text);
        // Navigator.pop(context);
      },
      "Enter Your Name",
      "Enter Your Email",
      "Create user",
      Icons.person,
      Icons.mail,
      "cancel",
      "create",
    );
  }

  showUptBox(String docId, String name, String email) {
    uptname.text = name;
    uptemail.text = email;
    return UiHelper.showBox(
      uptname,
      uptemail,
      context,
      () {
        uptemail.clear();
        uptname.clear();
        Navigator.pop(context);
      },
      () {
        update(uptname.text.toString(), uptemail.text.toString(), docId);
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.green,
            content: Text("User Updated Successfully"),
            duration: Duration(seconds: 5),
            action: SnackBarAction(label: "OK", onPressed: () {}),
          ),
        );
      },
      "Enter Your Updated Name",
      "Enter Your Updated Email ",
      "Update Your Details",
      Icons.person,
      Icons.mail,
      "cancel",
      "updated",
    );
  }

  delet(String docId) async {
    await FirebaseFirestore.instance.collection("Users").doc(docId).delete();
    UiHelper.customeAlret(context, "User Deleted Successfuly");
  }

  create(String name, String email) async {
    if (name == '' || email == '') {
      return UiHelper.customeAlret(context, "Enter-Required-Fields");
    } else {
      await FirebaseFirestore.instance.collection("Users").add({
        "name": name,
        "email": email,
      });

      this.name.clear();
      this.email.clear();

      Navigator.pop(context);
    }
  }

  update(String uptname, String uptemail, String docId) async {
    if (uptname == '' || uptemail == '') {
      return UiHelper.customeAlret(context, "Enter-Required-Fields");
    } else {
      await FirebaseFirestore.instance.collection("Users").doc(docId).update({
        "name": uptname,
        "email": uptemail,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CRUD APP"),
        centerTitle: true,
        actions: [
          PopupMenuButton(
            itemBuilder: (_) {
              return [
                PopupMenuItem(child: ListTile(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>Setting())),
                  leading: Icon(Icons.settings),
                  title: Text("setting"),
                ))
              ];
            },
          ),
        ],
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection("Users").snapshots(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.active) {
            if (snap.hasData) {
              return ListView.builder(
                itemCount: snap.data!.docs.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(child: Text("${index + 1}")),

                    title: Text(
                      "${snap.data!.docs[index]['name'] ?? "Not Name"}",
                    ),
                    subtitle: Text(
                      "${snap.data!.docs[index]['email'] ?? "Not Email"}",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            showUptBox(
                              snap.data!.docs[index].id,
                              snap.data!.docs[index]['name'],
                              snap.data!.docs[index]['email'],
                            );
                          },
                          icon: Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () {
                            delet(snap.data!.docs[index].id);
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  );
                },
              );
            } else if (snap.hasError) {
              return UiHelper.customeAlret(context, snap.hasError.toString());
            } else {
              return Center(child: Text("Data is Not Found"));
            }
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showCretBox();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
