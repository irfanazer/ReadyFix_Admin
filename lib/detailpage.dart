import 'package:flutter/material.dart';

class DetailPage extends StatefulWidget {
  final String id;
  final String name;
  final String status;
  final String image;

  final String customerName;
  final String customerContact;
  final String customerEmail;

  final String serviceName;
  final String serviceLocation;


  final Function(String) onCancel;
  final Function(String) onConfirm;
  final String sourceTab;

  const DetailPage({
    super.key,
    required this.id,
    required this.name,
    required this.status,
    required this.image,

    required this.customerName,
    required this.customerContact,
    required this.customerEmail,

    required this.serviceName,
    required this.serviceLocation,

    required this.onCancel,
    required this.onConfirm,
    required this.sourceTab, 
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late String currentStatus;

  @override
  void initState() {
    super.initState();
    currentStatus = widget.status;
  }

  void confirmBooking() {
    setState(() {
      currentStatus = "Confirmed";
    });
    widget.onConfirm(widget.id);
  }

  void cancelBooking() {
    widget.onCancel(widget.id);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color(0xFFA32E34),
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(0, 211, 207, 207),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color.fromARGB(255, 0, 0, 0)),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
              child: Hero(
                tag: widget.id,
                child: Image.asset(
                  widget.image,
                  width: double.infinity,
                  height: 320,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.high,
                  gaplessPlayback: true,
                ),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Order ID: ${widget.id}",
                          style: const TextStyle(
                            color: Color.fromARGB(255, 0, 0, 0),
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Status: $currentStatus",
                          style: const TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                 
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Customer Details",
                          style: TextStyle(
                            color: Color.fromARGB(255, 0, 0, 0),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text("Name: ${widget.customerName}",
                            style: const TextStyle(color: Color.fromARGB(179, 0, 0, 0))),

                        Text("Contact: ${widget.customerContact}",
                            style: const TextStyle(color: Color.fromARGB(179, 0, 0, 0))),

                        Text("Email: ${widget.customerEmail}",
                            style: const TextStyle(color: Color.fromARGB(179, 0, 0, 0))),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "Booking Details",
                          style: TextStyle(
                            color: Color.fromARGB(255, 0, 0, 0),
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text("Service: ${widget.serviceName}",
                            style: const TextStyle(color: Color.fromARGB(179, 0, 0, 0))),

                        Text("Location: ${widget.serviceLocation}",
                            style: const TextStyle(color: Color.fromARGB(179, 0, 0, 0))),

                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                 
                Row(
                  children: [

                 
                    if (widget.sourceTab == "pending" ||
                        widget.sourceTab == "overview" ||
                        widget.sourceTab == "cancel")
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => widget.onConfirm(widget.id),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                          ),
                          child: const Text("Confirm"),
                        ),
                      ),

                    if (widget.sourceTab == "pending" ||
                        widget.sourceTab == "overview")
                      const SizedBox(width: 10),

           
                    if (widget.sourceTab == "pending" ||
                        widget.sourceTab == "overview" ||
                        widget.sourceTab == "confirm")
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => widget.onCancel(widget.id),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),
                          child: const Text("Cancel"),
                        ),
                      ),
                  ],
                )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}