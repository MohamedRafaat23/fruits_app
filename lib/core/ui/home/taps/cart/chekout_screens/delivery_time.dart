import 'package:flutter/material.dart';

class DeliveryTime extends StatefulWidget {
  const DeliveryTime({super.key});

  @override
  State<DeliveryTime> createState() => _DeliveryTimeState();
}

class _DeliveryTimeState extends State<DeliveryTime> {
  String? selectedOption = 'now'; // 'now' or 'scheduled'
  String? selectedDate;
  String? selectedTime;

  final List<String> availableDates = [
    "9 - 12 - 2024",
    "10 - 12 - 2024",
    "11 - 12 - 2024",
  ];

  final List<String> availableTimes = [
    "9:00 AM - 12:00 PM",
    "12:00 PM - 3:00 PM",
    "3:00 PM - 6:00 PM",
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Select Delivery Time",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: height*0.01),
          
          // Option 1: Now
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.grey,
                width: selectedOption == 'now' ? 2 : 1,
              ),
            ),
            child: RadioListTile<String>(
              value: 'now',
              groupValue: selectedOption,
              onChanged: (value) {
                setState(() {
                  selectedOption = value!;
                 
                });
              },
              title: Text(
                "Now",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          
       SizedBox(height: height*0.01),
          
          // Option 2: Schedule for later
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color:  Colors.grey,
                width: selectedOption == 'scheduled' ? 2 : 1,
              ),
            ),
            child: Column(
              children: [
                RadioListTile<String>(
                  value: 'scheduled',
                  groupValue: selectedOption,
                  onChanged: (value) {
                    setState(() {
                      selectedOption = value;
                    });
                  },
                  title: Text(
                    "Schedule for later",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                
                // Show date and time pickers only when scheduled is selected
                if (selectedOption == 'scheduled') ...[
                  Row(children:[ Divider(height: 1)]),
                  
                  // Date Selection
                  ExpansionTile(
                    title: Text(
                      selectedDate ?? "Select Date",
                      style: TextStyle(
                        color: selectedDate == null ? Colors.grey : Colors.black,
                        fontSize: 14,
                      ),
                    ),
                    children: availableDates.map((date) {
                      return RadioListTile<String>(
                        value: date,
                        groupValue: selectedDate,
                        onChanged: (value) {
                          setState(() {
                            selectedDate = value;
                          });
                        },
                        title: Text(date),
                      );
                    }).toList(),
                  ),
                  
                  // Time Selection
                  ExpansionTile(
                    title: Text(
                      selectedTime ?? "Select Time",
                      style: TextStyle(
                        color: selectedTime == null ? Colors.grey : Colors.black,
                        fontSize: 14,
                      ),
                    ),
                    children: availableTimes.map((time) {
                      return RadioListTile<String>(
                        value: time,
                        groupValue: selectedTime,
                        onChanged: (value) {
                          setState(() {
                            selectedTime = value;
                          });
                        },
                        title: Text(time),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}