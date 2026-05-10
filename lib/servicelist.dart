import 'package:flutter/material.dart';

class Servicelist extends StatefulWidget {


  const Servicelist({
    super.key,

  });

  @override
  State<Servicelist> createState() => _ServicelistState();
}

class _ServicelistState extends State<Servicelist> {
  static const Color bgColor =  Color(0xFFA32E34);
  static const Color cardColor = Color.fromARGB(255, 255, 255, 255);

  String selectedServiceType = "Select Service";


  List<Map<String, dynamic>> menuCards = [
    {
      "name": TextEditingController(),
      "price": TextEditingController(),
      "description": TextEditingController(),
      "category": "Category",
      "availability": null,
    }
  ];
  bool isFormValid() {
  for (var item in menuCards) {
    if (item["name"].text.trim().isEmpty ||
        item["price"].text.trim().isEmpty ||
        item["description"].text.trim().isEmpty ||
        item["availability"] == null) {
      return false;
    }
  }
  return true;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 233, 230, 230),
        title: const Text(
          "Service List Edit",
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
        ),
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 0, 0, 0)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [      
           const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: selectedServiceType,
                  dropdownColor: Colors.white,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.black,
                  ),
                  style: const TextStyle(color: Colors.black),
                  items: const [

                    DropdownMenuItem(
                      value: "Select Service",
                      child: Center(child: Text("Services")),
                    ),

                    DropdownMenuItem(
                      value: "Salon for women",
                      child: Center(child: Text("Salon for women")),
                    ),

                    DropdownMenuItem(
                      value: "Bathroom & Kitchen Cleaning",
                      child: Center(
                        child: Text("Bathroom & Kitchen Cleaning"),
                      ),
                    ),

                    DropdownMenuItem(
                      value: "AC & Appliances",
                      child: Center(child: Text("AC & Appliances")),
                    ),

                    DropdownMenuItem(
                      value: "Native Water Purifier",
                      child: Center(child: Text("Native Water Purifier")),
                    ),

                    DropdownMenuItem(
                      value: "Electricians & Carpenters",
                      child: Center(
                        child: Text("Electricians & Carpenters"),
                      ),
                    ),

                    DropdownMenuItem(
                      value: "Native Smart Locks",
                      child: Center(child: Text("Native Smart Locks")),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedServiceType = value!;
                    });
                  },
                ),
              ),
            ),
              const SizedBox(height: 20),
                if (selectedServiceType != "Select Service")
                  Column(
                    children: [
                      for (int i = 0; i < menuCards.length; i++)
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 25),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: cardColor,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Column(
                            children: [

                              if (menuCards.length > 1)
                                Align(
                                  alignment: Alignment.topRight,
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                         color: Color(0xFFA32E34),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        menuCards.removeAt(i);
                                      });
                                    },
                                  ),
                                ),

                              buildField(
                                  "Name",
                                  menuCards[i]["name"] ?? TextEditingController(),
                                ),

                                buildField(
                                  "Price",
                                  menuCards[i]["price"] ?? TextEditingController(),
                                ),

                                buildField(
                                  "Description",
                                  menuCards[i]["description"] ?? TextEditingController(),
                                  maxLines: 3,
                                ),

                              const SizedBox(height: 15),

                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                decoration: BoxDecoration(
                                  color: Color(0xFFA32E34),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    isExpanded: true,
                                    dropdownColor: Color(0xFFA32E34),
                                    value: menuCards[i]["availability"],
                                    hint: const Text(
                                      "Availability",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down,
                                      color: Colors.white,
                                    ),
                                    style: const TextStyle(color: Colors.white),
                                    items: const [
                                      DropdownMenuItem(
                                        value: "Yes",
                                        child: Text("Yes"),
                                      ),
                                      DropdownMenuItem(
                                        value: "No",
                                        child: Text("No"),
                                      ),
                                    ],
                                    onChanged: (value) {
                                      setState(() {
                                        menuCards[i]["availability"] = value;
                                      });
                                    },
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                            if (i == menuCards.length - 1)
                              SizedBox(
                                width: double.infinity,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [

                                    Align(
                                      alignment: Alignment.center,
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFA32E34),
                                          shape: BoxShape.circle,
                                        ),
                                        child: IconButton(
                                          onPressed: () {
                                            setState(() {
                                              menuCards.add({
                                                "name": TextEditingController(),
                                                "price": TextEditingController(),
                                                "description": TextEditingController(),
                                                "category": "Category",
                                                "availability": null,
                                              });
                                            });
                                          },
                                          icon: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),

                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: isFormValid()
                                            ? const Color(0xFFA32E34)
                                            : Colors.grey,
                                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                        ),
                                     onPressed: isFormValid()
                                      ? () {
                                          for (var item in menuCards) {
                                            print("Name: ${item["name"].text}");
                                            print("Price: ${item["price"].text}");
                                            print("Description: ${item["description"].text}");
                                            print("Availability: ${item["availability"]}");
                                          }

                                          setState(() {
                                            menuCards = [
                                              {
                                                "name": TextEditingController(),
                                                "price": TextEditingController(),
                                                "description": TextEditingController(),
                                                "category": "Category",
                                                "availability": null,
                                              }
                                            ];
                                          });

                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(content: Text("Submitted successfully")),
                                          );
                                        }
                                      : null,
                                    
                                        child: const Text(
                                          "Submit",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                 ],
                 ),
                ),
               );
             }

                Widget buildField(
                  String label,
                  TextEditingController controller, {
                  int maxLines = 1,
                }) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: Color(0xFFA32E34),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: TextFormField(
                      controller: controller,
                      maxLines: maxLines,
                      style: const TextStyle(color: Colors.white),
                        onChanged: (_) {
                          setState(() {});
                        },

                      decoration: InputDecoration(
                        labelText: label,
                        labelStyle:
                            const TextStyle(color: Colors.white70),
                        border: InputBorder.none,
                        contentPadding:
                            const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 16),
                      ),
                    ),
                  );
                }
              }
              