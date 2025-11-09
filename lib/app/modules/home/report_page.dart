import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:todo_apps/app/core/utils/extensions.dart';
import 'package:todo_apps/app/core/values/colors.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final List<String> months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  late String selectedMonth;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    selectedMonth = months[now.month - 1];
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final formattedDate = DateFormat('MMMM dd, yyyy').format(now);

    int totalTasks = 195;
    int completedTasks = 123;
    int activeTasks = 72;
    double efficiency = (completedTasks / totalTasks) * 100;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(4.0.wp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Report',
                  style: TextStyle(
                    fontSize: 24.0.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                DropdownButton<String>(
                  value: selectedMonth,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  elevation: 3,
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 12.0.sp,
                  ),
                  underline: const SizedBox(),
                  items: months.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedMonth = newValue!;
                    });
                  },
                ),
              ],
            ),

            Padding(
              padding: EdgeInsets.only(top: 0.5.wp, bottom: 5.0.wp),
              child: Text(
                formattedDate,
                style: TextStyle(
                  fontSize: 12.0.sp,
                  color: Colors.grey[600],
                ),
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard('Active', '$activeTasks', Colors.blueAccent),
                _buildStatCard('Completed', '$completedTasks', Colors.green),
                _buildStatCard('Created', '$totalTasks', Colors.orange),
              ],
            ),

            SizedBox(height: 6.0.wp),

            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 140,
                    width: 140,
                    child: CircularProgressIndicator(
                      value: efficiency / 100,
                      strokeWidth: 10,
                      backgroundColor: Colors.grey[200],
                      color: darkGreen,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${efficiency.toStringAsFixed(0)}%',
                        style: TextStyle(
                          fontSize: 24.0.sp,
                          fontWeight: FontWeight.bold,
                          color: darkGreen,
                        ),
                      ),
                      Text(
                        'Efficiency',
                        style: TextStyle(
                          fontSize: 12.0.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 4.0.wp),

          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 1.5.wp),
        padding: EdgeInsets.symmetric(vertical: 4.0.wp),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 18.0.sp,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            SizedBox(height: 0.5.wp),
            Text(
              title,
              style: TextStyle(
                fontSize: 10.0.sp,
                color: Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
