import 'package:flutter/material.dart';
import 'bookingdata.dart';
import 'detailpage.dart';
import 'authpage.dart';  
import 'addservicepage.dart';
import 'servicelist.dart';
import 'orderpage.dart';
import 'categorybookingspage.dart';

class Booking {
  String id;
  String name;
  String details;
  String status;
  String image;

  String customerName;
  String customerContact;
  String customerEmail;

  String serviceLocation;
  String selectedServices;
  String category;

  Booking({
    required this.id,
    required this.name,
    required this.details,
    required this.status,
    required this.image,
    required this.customerName,
    required this.customerContact,
    required this.customerEmail,
    required this.serviceLocation,
    required this.selectedServices, 
    required this.category,
  });
}
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Widget buildCategorySection() {
  final List<Map<String, String>> categories = [
    {"title": "Salon for women", "image": "assets/salon.png"},
    {"title": "Bathroom & Kitchen Cleaning", "image": "assets/cleaning.png"},
    {"title": "AC & Appliance", "image": "assets/ac.png"},
    {"title": "Native Water Purifier", "image": "assets/purifier.png"},
    {"title": "Electricians & Carpenters", "image": "assets/carpenter.png"},
    {"title": "Native Smart Locks", "image": "assets/lock.png"},
  ];

  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(16),
    ),
    child: GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 10,
        childAspectRatio: 0.55,
      ),
      itemBuilder: (context, index) {
        final item = categories[index];

        return GestureDetector(
       onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CategoryBookingsPage(
                category: item["title"]!,
                bookings: bookings,
                onCancel: cancelBooking,
                onConfirm: confirmBooking,
              ),
            ),
          );
        },
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Image.asset(
                item["image"]!,
                height: 75,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              item["title"]!,
              textAlign: TextAlign.center,
              style: const TextStyle(
              fontSize: 13,    
              fontWeight: FontWeight.w500,
            ),
            ),
          ],
          ),
          );
      },
    ),
  );
}


void cancelBooking(String id) {
  setState(() {
    bookings.removeWhere((b) => b.id == id);
  });
}

void confirmBooking(String id) {
  setState(() {
    final booking = bookings.firstWhere((b) => b.id == id);
    booking.status = "confirmed";
  });
}

  bool isSearching = false;
  String searchQuery = "";
  TextEditingController searchController = TextEditingController();
  bool showSearchHistory = false;
  List<String> searchHistory = [
        "Fan",
        "Purifier",
        "AC",
        "Lock",
        "Salon",
      ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA32E34),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 226, 224, 224),
        elevation: 0,
        titleSpacing: 0,
       title: isSearching
    ? 
            TextField(
              onSubmitted: (value) {
        if (value.isNotEmpty && !searchHistory.contains(value)) {
          setState(() {
            searchHistory.add(value);
            showSearchHistory = false;
          });
        }
      },
                    onTap: () {
          setState(() {
            showSearchHistory = true;
          });
        },
        controller: searchController,
        autofocus: true,
        style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
        decoration: const InputDecoration(
          hintText: "Search bookings...",
          hintStyle: TextStyle(color:   Color.fromARGB(255, 226, 224, 224)),
          border: InputBorder.none,
        ),
        onChanged: (value) {
          setState(() {
            searchQuery = value.toLowerCase();
          });
        },
      )
    :
     Row(
        children: [
          Expanded(
            child: Center(
              child: Text(
                "ReadyFix",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFFA32E34),
                ),
              ),
            ),
          ),
        ],
      ),
        actions: [
          IconButton(
            icon: Icon(
              isSearching ? Icons.close : Icons.search,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                showSearchHistory = isSearching;

                if (!isSearching) {
                  searchQuery = "";
                  searchController.clear();
                }
              });
            },
          ),

              PopupMenuButton<String>(
                tooltip: "Menu",
                icon: const Icon(
                  Icons.more_vert,
                  color: Color.fromARGB(255, 0, 0, 0),
                ),

                color: const Color.fromARGB(255, 255, 255, 255),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),

                  onSelected: (value) {
                    if (value == "add") {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddServicePage(),
                        ),
                      ).then((data) {
                        if (data != null) {
                          setState(() {
                            bookings.insert(
                              0,
                              Booking(
                                id: "#NEW${bookings.length + 1}",
                                name: data["name"],
                                details: data["details"],
                                status: "pending",
                                image: "image_1.jpg",
                                customerName: "New Customer",
                                customerContact: "",
                                customerEmail: "",
                                serviceLocation: "",
                                selectedServices: "Chicken Biryani",
                                category: "",
                              ),
                            );
                          });
                        }
                      });

                    } else if (value == "service_list_edit") {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => Servicelist(
                          
                               
                          ),
                        ),
                      );

                    } else if (value == "order_edit") {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OrderPage(
                            bookings: bookings,
                          ),
                        ),
                      );

                    } else if (value == "logout") {

                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AuthPage(),
                        ),
                        (route) => false,
                      );
                    }
                  },

                itemBuilder: (context) => [

                  const PopupMenuItem(
                    value: "add",
                    child: Text(
                      "Add new services",
                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                    ),
                  ),

                  const PopupMenuItem(
                    value: "service_list_edit",
                    child: Text(
                      "Service list edit",
                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                    ),
                  ),

                  const PopupMenuItem(
                    value: "order_edit",
                    child: Text(
                      "Order edit",
                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                    ),
                  ),

                  const PopupMenuItem(
                    value: "logout",
                    child: Text(
                      "Logout",
                      style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                    ),
                  ),
                ],
              ),

          const SizedBox(width: 8),
        ],
      ),
      
    

         body: Stack(
            children: [
              SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [   
                   buildCategorySection(),
                    const SizedBox(height: 24),
                    const Text(
                      "Recently Services",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 14),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: bookings.take(10).length,
                      itemBuilder: (context, index) {
                        final booking = bookings[index];

                        return RestaurantCard(
                          booking: booking,
                          onCancel: cancelBooking,
                          onConfirm: confirmBooking,
                          sourceTab: "recent_services",
                        );
                      },
                    ),

                    const SizedBox(height: 20),
                ],
              ),
            ),
          ),
               if (isSearching && showSearchHistory)
              Positioned(
                top: AppBar().preferredSize.height +
                    MediaQuery.of(context).padding.top,
                left: 16,
                right: 16,
                child: Material(
                  elevation: 12,
                  borderRadius: BorderRadius.circular(20),
                  color: const Color.fromARGB(255, 255, 255, 255),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Recent Searches",
                          style: TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        ...searchHistory.map((item) {
                          return ListTile(
                            leading: const Icon(
                              Icons.history,
                              color: Colors.white54,
                            ),
                            title: Text(
                              item,
                              style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                            ),
                            onTap: () {
                              setState(() {
                                searchController.text = item;
                                searchQuery = item.toLowerCase();
                                showSearchHistory = false;
                              });
                            },
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
              ),

          ],
        ),
              );
            }
          }          
            class RestaurantCard extends StatelessWidget {
              final Booking booking;
              final Function(String) onCancel;
              final Function(String) onConfirm;

              final String sourceTab;

      const RestaurantCard({
        super.key,
        required this.booking,
        required this.onCancel,
        required this.onConfirm,
        required this.sourceTab,  
      });

  @override
  Widget build(BuildContext context) {

    Color statusColor =
        booking.status == "confirmed" ? Colors.green : Colors.orange;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
          builder: (_) => DetailPage(
            id: booking.id,
            name: booking.name,
            status: booking.status,
            image: booking.image,
            customerName: booking.customerName,
            customerContact: booking.customerContact,
            customerEmail: booking.customerEmail,
            serviceName: booking.name,
            serviceLocation: booking.serviceLocation,
            onCancel: onCancel,
            onConfirm: onConfirm,
            sourceTab: sourceTab,   
          ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Image.asset(
              booking.image,
              width: 110,
              height: 110,
              fit: BoxFit.cover,
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(booking.id,
                      style: const TextStyle(color: Color.fromARGB(97, 0, 0, 0))),
                  Text(booking.name,
                      style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
                  Text(booking.details,
                      style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0))),
                  StatusChip(text: booking.status, color: statusColor),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

      
        class StatusChip extends StatelessWidget {
          final String text;
          final Color color;

          const StatusChip({
            super.key,
            required this.text,
            required this.color,
          });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}     