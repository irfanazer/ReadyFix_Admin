import 'package:flutter/material.dart';
import 'homepage.dart';

class OrderPage extends StatefulWidget {
  final List<Booking> bookings;

  const OrderPage({
    super.key,
    required this.bookings,
  });

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  static const Color bgColor =  Color(0xFFA32E34);
  static const Color cardColor = Color.fromARGB(255, 255, 255, 255);

  late List<Booking> displayBookings;

  @override
  void initState() {
    super.initState();

    displayBookings = widget.bookings.expand((booking) {
      if (booking.id == "#23771CGUY1") {
        return [booking, booking, booking];
      } else if (booking.id == "#873HGHY78") {
        return [booking, booking];
      }
      return [booking];
    }).toList();
  }

  void deleteBooking(int index) {
    setState(() {
      displayBookings.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 212, 208, 208),
        title: const Text(
          "Order edit",
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
        ),
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 0, 0, 0)),
      ),
      body: displayBookings.isEmpty
          ? const Center(
              child: Text(
                "No Orders Found",
                style: TextStyle(color: Colors.white70),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: displayBookings.length,
              itemBuilder: (context, index) {
                final booking = displayBookings[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              booking.name,
                              style: const TextStyle(
                                color: Color.fromARGB(255, 0, 0, 0),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => deleteBooking(index),
                            icon: const Icon(
                              Icons.delete,
                              color:  Color(0xFFA32E34),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Date & Time: ${booking.details}",
                        style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                      ),
                      const SizedBox(height: 6),

                      Text(
                        "Selected Services: ${booking.selectedServices}",
                        style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                      ),
                      const SizedBox(height: 6),

                      const Divider(color: Color.fromARGB(59, 0, 0, 0)),
                      const SizedBox(height: 12),

                      Text(
                        "Contact: ${booking.customerContact}",
                        style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                      ),
                      const SizedBox(height: 6),

                      Text(
                        "Email: ${booking.customerEmail}",
                        style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                      ),

                      const SizedBox(height: 14),

                     
                    ],
                  ),
                );
              },
            ),
    );
  }
}