import 'package:flutter/material.dart';

class AddServicePage extends StatefulWidget {
  const AddServicePage({super.key});

  @override
  State<AddServicePage> createState() => _AddServicePageState();
}

class _AddServicePageState extends State<AddServicePage> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController coverImageController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController timingController = TextEditingController();
  final TextEditingController priceRangeController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();
  final TextEditingController IdController = TextEditingController();
  final TextEditingController categoryController = TextEditingController();

  List<Map<String, TextEditingController>> dishes = [];


void addNewDish() {
  setState(() {
    dishes.add({
      "name": TextEditingController(),
      "price": TextEditingController(),
    });
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA32E34),
     appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 219, 213, 213),
        title: const Text(
          "Add Service",
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)), 
        ),
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 0, 0, 0)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              buildField("Name", nameController),
              buildField("Cover Image (URL or path)", coverImageController),
              buildField("category", categoryController),
              buildField("Description", descriptionController, maxLines: 3),
              buildField("Duration", timingController),
              buildField("Price Range", priceRangeController),
              buildField("Contact Number", contactController),
              buildField("Email", emailController),
              buildField("Website", websiteController),
              buildField("Id", IdController),


                      const SizedBox(height: 20),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 40, vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {

                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  backgroundColor: const Color(0xFFA32E34),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  title: const Text(
                                    "Service Details",
                                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                                  ),
                                  content: SingleChildScrollView(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        buildPopupText("Name", nameController.text),
                                        buildPopupText("Category", categoryController.text),
                                        buildPopupText("Contact", contactController.text),
                                        buildPopupText("Email", emailController.text),
                                        buildPopupText("Website", websiteController.text),
                                        buildPopupText("ID", IdController.text),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                     onPressed: () {
                                      nameController.clear();
                                      coverImageController.clear();
                                      categoryController.clear();
                                      descriptionController.clear();
                                      timingController.clear();
                                      priceRangeController.clear();
                                      contactController.clear();
                                      emailController.clear();
                                      websiteController.clear();
                                      IdController.clear();

                                      Navigator.pop(context);

                                      setState(() {});
                                    },
                                      child: const Text(
                                        "Close",
                                        style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );

                }
              },
                child: const Text(
                  "Save Service",
                  style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                Widget buildField(
                  String label,
                  TextEditingController controller, {
                  int maxLines = 1,
                  Color? backgroundColor,
                }) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                     color: backgroundColor ?? const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: TextFormField(
                      controller: controller,
                      maxLines: maxLines,
                      style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                      decoration: InputDecoration(
                        labelText: label,
                        labelStyle: const TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter $label";
                        }
                        return null;
                      },
                    ),
                  );
                }
                Widget buildPopupText(String label, String value) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "$label: ",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(
                          text: value,
                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
            }      