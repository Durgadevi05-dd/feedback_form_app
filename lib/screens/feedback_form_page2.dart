import 'package:flutter/material.dart';
import 'feedback_form_page3.dart';

class FeedbackFormPage2 extends StatefulWidget {

  final String employeeName;
  final String employeeId;
  final String department;
  final String designation;
  final String experience;

  const FeedbackFormPage2({
    super.key,
    required this.employeeName,
    required this.employeeId,
    required this.department,
    required this.designation,
    required this.experience,
  });

  @override
  State<FeedbackFormPage2> createState() =>
      _FeedbackFormPage2State();
}

class _FeedbackFormPage2State
    extends State<FeedbackFormPage2> {

  String? projectPlanning;
  String? communicationFrequency;
  String? managerSupport;
  String? requirementCommunication;
  String? productivityFactor;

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
                        "Project & Team Feedback",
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
                        "Step 2 of 3",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    LinearProgressIndicator(
                      value: 0.66,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "6. How would you rate the effectiveness of project planning and execution?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    RadioListTile(
                      title: const Text("Poor"),
                      value: "Poor",
                      groupValue:
                          projectPlanning,
                      onChanged: (value) {
                        setState(() {
                          projectPlanning =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title: const Text("Fair"),
                      value: "Fair",
                      groupValue:
                          projectPlanning,
                      onChanged: (value) {
                        setState(() {
                          projectPlanning =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title: const Text("Good"),
                      value: "Good",
                      groupValue:
                          projectPlanning,
                      onChanged: (value) {
                        setState(() {
                          projectPlanning =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title:
                          const Text("Very Good"),
                      value: "Very Good",
                      groupValue:
                          projectPlanning,
                      onChanged: (value) {
                        setState(() {
                          projectPlanning =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title:
                          const Text("Excellent"),
                      value: "Excellent",
                      groupValue:
                          projectPlanning,
                      onChanged: (value) {
                        setState(() {
                          projectPlanning =
                              value.toString();
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "7. How frequently are project progress updates communicated within the team?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      value:
                          communicationFrequency,
                      decoration:
                          InputDecoration(
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(15),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: "Daily",
                          child:
                              Text("Daily"),
                        ),
                        DropdownMenuItem(
                          value: "Weekly",
                          child:
                              Text("Weekly"),
                        ),
                        DropdownMenuItem(
                          value: "Monthly",
                          child:
                              Text("Monthly"),
                        ),
                        DropdownMenuItem(
                          value: "Rarely",
                          child:
                              Text("Rarely"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          communicationFrequency =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 25),
                                        const Text(
                      "8. How effective is managerial support in resolving project-related challenges?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    RadioListTile(
                      title: const Text("Poor"),
                      value: "Poor",
                      groupValue: managerSupport,
                      onChanged: (value) {
                        setState(() {
                          managerSupport =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title: const Text("Fair"),
                      value: "Fair",
                      groupValue: managerSupport,
                      onChanged: (value) {
                        setState(() {
                          managerSupport =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title: const Text("Good"),
                      value: "Good",
                      groupValue: managerSupport,
                      onChanged: (value) {
                        setState(() {
                          managerSupport =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title:
                          const Text("Very Good"),
                      value: "Very Good",
                      groupValue: managerSupport,
                      onChanged: (value) {
                        setState(() {
                          managerSupport =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title:
                          const Text("Excellent"),
                      value: "Excellent",
                      groupValue: managerSupport,
                      onChanged: (value) {
                        setState(() {
                          managerSupport =
                              value.toString();
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "9. Are project requirements clearly communicated and documented?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    RadioListTile(
                      title: const Text("Yes"),
                      value: "Yes",
                      groupValue:
                          requirementCommunication,
                      onChanged: (value) {
                        setState(() {
                          requirementCommunication =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title:
                          const Text("Partially"),
                      value: "Partially",
                      groupValue:
                          requirementCommunication,
                      onChanged: (value) {
                        setState(() {
                          requirementCommunication =
                              value.toString();
                        });
                      },
                    ),

                    RadioListTile(
                      title: const Text("No"),
                      value: "No",
                      groupValue:
                          requirementCommunication,
                      onChanged: (value) {
                        setState(() {
                          requirementCommunication =
                              value.toString();
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "10. Which factor has the greatest impact on project productivity?",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    DropdownButtonFormField<String>(
                      value: productivityFactor,
                      decoration:
                          InputDecoration(
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(15),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value:
                              "Requirement Changes",
                          child: Text(
                              "Requirement Changes"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Resource Constraints",
                          child: Text(
                              "Resource Constraints"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Technical Complexity",
                          child: Text(
                              "Technical Complexity"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Communication Gaps",
                          child: Text(
                              "Communication Gaps"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Schedule Pressure",
                          child: Text(
                              "Schedule Pressure"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          productivityFactor =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 35),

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
                            onPressed: () {

                              if (projectPlanning == null ||
                                  communicationFrequency == null ||
                                  managerSupport == null ||
                                  requirementCommunication == null ||
                                  productivityFactor == null) {

                                ScaffoldMessenger.of(
                                        context)
                                    .showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Please answer all questions",
                                    ),
                                    backgroundColor:
                                        Colors.red,
                                  ),
                                );
                                return;
                              }

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      FeedbackFormPage3(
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
                                        projectPlanning!,
                                    communicationFrequency:
                                        communicationFrequency!,
                                    managerSupport:
                                        managerSupport!,
                                    requirementCommunication:
                                        requirementCommunication!,
                                    productivityFactor:
                                        productivityFactor!,
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              "Next",
                              style: TextStyle(
                                color:
                                    Colors.white,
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