import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:user_management_app/models/user%20models.dart';
import 'package:user_management_app/provider/provider.dart';


class AddUserScreen extends StatefulWidget {
  @override
  _AddUserScreenState createState() => _AddUserScreenState();
}

class _AddUserScreenState extends State<AddUserScreen> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();

  File? selectedImage;
  final picker = ImagePicker();

  //  Pick Image
  Future<void> pickImage() async {
    final pickedFile =
        await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserProvider>(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Title
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Add A New User",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ),

            SizedBox(height: 15),

            //  Avatar with Shadow
            Stack(
              alignment: Alignment.center,
              children: [
                GestureDetector(
                  onTap: pickImage,
                  child: Container(
                    height: 75,
                    width: 75,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [Colors.blue, Colors.lightBlueAccent],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                      image: selectedImage != null
                          ? DecorationImage(
                              image: FileImage(selectedImage!),
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: selectedImage == null
                        ? Icon(Icons.person,
                            color: Colors.white, size: 35)
                        : null,
                  ),
                ),

                // Camera icon
                Positioned(
                  bottom: 0,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.camera_alt, size: 14),
                  ),
                )
              ],
            ),

            SizedBox(height: 20),

            // Name Label
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Name",
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),
            SizedBox(height: 5),

            // Name Field
            buildField(nameController),

            SizedBox(height: 15),

            // Age Label
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Age",
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),
            SizedBox(height: 5),

            // Age Field
            buildField(ageController, isNumber: true),

            SizedBox(height: 20),

            // 🔥 Buttons (Same Size)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  height: 40,
                  width: 90,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      "Cancel",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                SizedBox(
                  height: 40,
                  width: 90,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
  if (nameController.text.isEmpty || ageController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Please enter name and age")),
    );
    return;
  }

  final user = UserModel(
    name: nameController.text,
    phone: "",
    age: int.parse(ageController.text),
    image: selectedImage?.path ?? "",
  );

  Provider.of<UserProvider>(context, listen: false).addUser(user);

  Navigator.pop(context);
},
                    child: Text("Save",style: TextStyle(color: Colors.white),),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // 🔹 Input Field
  Widget buildField(TextEditingController controller,
      {bool isNumber = false}) {
    return TextField(
      controller: controller,
      keyboardType:
          isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[200],
        contentPadding:
            EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}