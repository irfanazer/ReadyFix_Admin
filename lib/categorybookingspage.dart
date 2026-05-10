import 'package:flutter/material.dart';
import 'detailpage.dart';
import 'homepage.dart';

class CategoryBookingsPage extends StatefulWidget {
  final String category;
  final List<Booking> bookings;
  final Function(String) onCancel;
  final Function(String) onConfirm;

  const CategoryBookingsPage({
    super.key,
    required this.category,
    required this.bookings,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  State<CategoryBookingsPage> createState() =>
      _CategoryBookingsPageState();
}

class _CategoryBookingsPageState
    extends State<CategoryBookingsPage> {

  int selectedTab = 0;

  final List<String> tabs = [
    "Overview",
    "Pending",
    "Cancel",
    "Confirm",
  ];

  @override
  Widget build(BuildContext context) {

    final filteredBookings = widget.bookings.where((booking) {

      bool matchesCategory =
          booking.category == widget.category;

      bool matchesTab = false;

      if (selectedTab == 0) {
        matchesTab = true;
      } else if (selectedTab == 1) {
        matchesTab = booking.status == "pending";
      } else if (selectedTab == 2) {
        matchesTab = booking.status == "canceled";
      } else if (selectedTab == 3) {
        matchesTab = booking.status == "confirmed";
      }

      return matchesCategory && matchesTab;

    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFA32E34),

      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),

        title: Text(
          widget.category,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Container(
              padding: const EdgeInsets.all(6),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Row(
                children: List.generate(
                  tabs.length,
                  (index) {

                    bool isSelected =
                        selectedTab == index;

                    return Expanded(
                      child: GestureDetector(

                        onTap: () {
                          setState(() {
                            selectedTab = index;
                          });
                        },

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),

                          alignment: Alignment.center,

                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color.fromARGB(
                                    255,
                                    190,
                                    115,
                                    119,
                                  )
                                : Colors.transparent,

                            borderRadius:
                                BorderRadius.circular(12),
                          ),

                          child: Text(
                            tabs[index],

                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: filteredBookings.length,

                itemBuilder: (context, index) {

                  final booking =
                      filteredBookings[index];

                  Color statusColor =
                      booking.status == "confirmed"
                          ? Colors.green
                          : Colors.orange;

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
                            customerName:
                                booking.customerName,
                            customerContact:
                                booking.customerContact,
                            customerEmail:
                                booking.customerEmail,
                            serviceName: booking.name,
                            serviceLocation:
                                booking.serviceLocation,
                            onCancel: widget.onCancel,
                            onConfirm: widget.onConfirm,
                            sourceTab:
                                tabs[selectedTab]
                                    .toLowerCase(),
                          ),
                        ),
                      );
                    },

                    child: Container(
                      margin:
                          const EdgeInsets.only(bottom: 14),

                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(16),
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
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [

                                Text(
                                  booking.id,

                                  style: const TextStyle(
                                    color: Color.fromARGB(
                                        97,
                                        0,
                                        0,
                                        0),
                                  ),
                                ),

                                Text(
                                  booking.name,

                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight:
                                        FontWeight.w600,
                                  ),
                                ),

                                Text(
                                  booking.details,

                                  style: const TextStyle(
                                    color: Colors.black,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),

                                  decoration: BoxDecoration(
                                    color: statusColor
                                        .withOpacity(0.2),

                                    borderRadius:
                                        BorderRadius.circular(
                                            8),
                                  ),

                                  child: Text(
                                    booking.status,

                                    style: TextStyle(
                                      color: statusColor,
                                      fontSize: 12,
                                      fontWeight:
                                          FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}