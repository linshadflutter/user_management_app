import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:user_management_app/provider/provider.dart';
import 'package:user_management_app/screens/add_user.dart';

class UserListScreen extends StatefulWidget {
  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  String searchQuery = "";
  int selectedSort = 0;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserProvider>(context);

    final users = searchQuery.isEmpty
        ? provider.users
        : provider.searchUser(searchQuery);

    return Scaffold(
      backgroundColor: Colors.grey[200],

      //  FIXED ROUND FAB
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        elevation: 3,
        shape: CircleBorder(), // ✅ makes it perfectly round
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () {
          showDialog(context: context, builder: (context) => AddUserScreen());
        },
      ),

      body: Column(
        children: [
          //  HEADER
          Container(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 10,
              left: 16,
              right: 16,
              bottom: 16,
            ),
            width: double.infinity,
            color: Colors.black,
            child: Row(
              children: [
                Icon(Icons.location_on, color: Colors.white, size: 16),
                SizedBox(width: 5),
                Text(
                  "Nilambur",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),

          //  SEARCH + FILTER
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 45,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                searchQuery = value;
                              });
                            },
                            decoration: InputDecoration(
                              hintText: "search by name",
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: 10),

                Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: Icon(Icons.filter_list, color: Colors.white),
                    onPressed: () {
                      showSortDialog(context);
                    },
                  ),
                ),
              ],
            ),
          ),

          //  USER LIST TITLE
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 2,
            ), // ✅ reduced
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "User Lists",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          //  LIST
          Expanded(
            child: users.isEmpty
                ? Center(child: Text("No Users"))
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final user = users[index];

                      return Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundColor: Colors.grey[400],
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(25),
                                child: user.image.isNotEmpty
                                    ? Image.file(
                                        File(user.image),
                                        width: 50,
                                        height: 50,
                                        fit: BoxFit.cover,
                                      )
                                    : Icon(Icons.person),
                              ),
                            ),
                            SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.name,
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Age: ${user.age}",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  //  SORT DIALOG
  void showSortDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Sort",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    RadioListTile(
                      value: 0,
                      groupValue: selectedSort,
                      onChanged: (value) {
                        setState(() => selectedSort = value!);
                        Provider.of<UserProvider>(
                          context,
                          listen: false,
                        ).sortAll();
                        Navigator.pop(context);
                      },
                      title: Text("All"),
                    ),

                    RadioListTile(
                      value: 1,
                      groupValue: selectedSort,
                      onChanged: (value) {
                        setState(() => selectedSort = value!);
                        Provider.of<UserProvider>(
                          context,
                          listen: false,
                        ).sortElder();
                        Navigator.pop(context);
                      },
                      title: Text("Age: Elder"),
                    ),

                    RadioListTile(
                      value: 2,
                      groupValue: selectedSort,
                      onChanged: (value) {
                        setState(() => selectedSort = value!);
                        Provider.of<UserProvider>(
                          context,
                          listen: false,
                        ).sortYounger();
                        Navigator.pop(context);
                      },
                      title: Text("Age: Younger"),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
