import 'package:flutter/material.dart';
import '../models/feedback_model.dart';
import '../services/local_storage_service.dart';
import 'success_screen.dart';

class FeedbackFormPage3 extends StatefulWidget {

  final String employeeName;
  final String employeeId;
  final String department;
  final String designation;
  final String experience;

  final String projectPlanning;
  final String communicationFrequency;
  final String managerSupport;
  final String requirementCommunication;
  final String productivityFactor;

  const FeedbackFormPage3({
    super.key,
    required this.employeeName,
    required this.employeeId,
    required this.department,
    required this.designation,
    required this.experience,
    required this.projectPlanning,
    required this.communicationFrequency,
    required this.managerSupport,
    required this.requirementCommunication,
    required this.productivityFactor,
  });

  @override
  State<FeedbackFormPage3> createState() =>
      _FeedbackFormPage3State();
}

class _FeedbackFormPage3State
    extends State<FeedbackFormPage3> {

  String? feedbackFrequency;
  String? resourceNeeded;

  final blockerController =
      TextEditingController();

  final suggestionController =
      TextEditingController();

  int overallRating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF4338CA),
                  Color(0xFF6366F1),
                  Color(0xFF06B6D4),
                ],
              ),
            ),
          ),

          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                width: 550,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(28),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 25,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    const Center(
                      child: Text(
                        "Organization Feedback",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Center(
                      child: Text(
                        "Step 3 of 3",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    LinearProgressIndicator(
                      value: 1.0,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "11. How frequently do you receive constructive feedback regarding your performance?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      value: feedbackFrequency,
                      decoration: InputDecoration(
                        hintText:
                            "Select an option",
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: "Weekly",
                          child: Text("Weekly"),
                        ),
                        DropdownMenuItem(
                          value: "Monthly",
                          child: Text("Monthly"),
                        ),
                        DropdownMenuItem(
                          value: "Occasionally",
                          child: Text("Occasionally"),
                        ),
                        DropdownMenuItem(
                          value: "Rarely",
                          child: Text("Rarely"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          feedbackFrequency =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 25),
                                        const Text(
                      "12. Which additional resource would most improve your work efficiency?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      value: resourceNeeded,
                      decoration: InputDecoration(
                        hintText:
                            "Select an option",
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value:
                              "Advanced Technical Training",
                          child: Text(
                              "Advanced Technical Training"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Better Development Tools",
                          child: Text(
                              "Better Development Tools"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Mentorship Programs",
                          child: Text(
                              "Mentorship Programs"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Improved Documentation",
                          child: Text(
                              "Improved Documentation"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Infrastructure Support",
                          child: Text(
                              "Infrastructure Support"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          resourceNeeded =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      "13. What is the major challenge or blocker affecting your productivity?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller:
                          blockerController,
                      maxLines: 4,
                      maxLength: 100,
                      decoration: InputDecoration(
                        hintText:
                            "Enter your response...",
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                                        const Text(
                      "14. What suggestions would you recommend to improve organizational productivity and project outcomes?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller:
                          suggestionController,
                      maxLines: 5,
                      maxLength: 150,
                      decoration: InputDecoration(
                        hintText:
                            "Enter your suggestions...",
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Center(
                      child: Text(
                        "15. Overall Employee Experience Rating",
                        style: TextStyle(
                          fontWeight:
                              FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Center(
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: List.generate(
                          5,
                          (index) => IconButton(
                            onPressed: () {
                              setState(() {
                                overallRating =
                                    index + 1;
                              });
                            },
                            icon: Icon(
                              index < overallRating
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.amber,
                              size: 35,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                                        Row(
                      children: [

                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pop(
                                  context);
                            },
                            style:
                                OutlinedButton.styleFrom(
                              minimumSize:
                                  const Size(
                                      double.infinity,
                                      55),
                            ),
                            child: const Text(
                              "Previous",
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),

                        Expanded(
                          child: ElevatedButton(
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(
                                      0xFF4338CA),
                              minimumSize:
                                  const Size(
                                      double.infinity,
                                      55),
                            ),
                            onPressed: () async {

                              if (feedbackFrequency == null ||
                                  resourceNeeded == null ||
                                  blockerController.text
                                      .trim()
                                      .isEmpty ||
                                  suggestionController.text
                                      .trim()
                                      .isEmpty ||
                                  overallRating == 0) {

                                ScaffoldMessenger.of(
                                        context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please complete all fields",
                                    ),
                                    backgroundColor:
                                        Colors.red,
                                  ),
                                );
                                return;
                              }

                              final feedback =
                                  FeedbackModel(
                                employeeName:
                                    widget.employeeName,
                                employeeId:
                                    widget.employeeId,
                                department:
                                    widget.department,
                                designation:
                                    widget.designation,
                                experience:
                                    widget.experience,

                                projectPlanning:
                                    widget.projectPlanning,
                                communicationFrequency:
                                    widget.communicationFrequency,
                                managerSupport:
                                    widget.managerSupport,
                                requirementCommunication:
                                    widget.requirementCommunication,
                                productivityFactor:
                                    widget.productivityFactor,

                                feedbackFrequency:
                                    feedbackFrequency!,
                                resourceNeeded:
                                    resourceNeeded!,
                                blocker:
                                    blockerController.text
                                        .trim(),
                                suggestion:
                                    suggestionController.text
                                        .trim(),

                                overallRating:
                                    overallRating,
                              );

                              await LocalStorageService
                                  .saveFeedback(
                                      feedback);

                              if (!context.mounted) {
                                return;
                              }

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const SuccessScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              "Submit Feedback",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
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