import 'package:flutter/material.dart';
import 'feedback_form_page2.dart';

class FeedbackFormPage1 extends StatefulWidget {
  const FeedbackFormPage1({super.key});

  @override
  State<FeedbackFormPage1> createState() =>
      _FeedbackFormPage1State();
}

class _FeedbackFormPage1State
    extends State<FeedbackFormPage1> {

  final employeeNameController =
      TextEditingController();

  final employeeIdController =
      TextEditingController();

  String? selectedDepartment;
  String? selectedDesignation;
  String? selectedExperience;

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
                width: 500,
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
                        "Employee Information",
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
                        "Step 1 of 3",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    LinearProgressIndicator(
                      value: 0.33,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "1. Employee Name",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller:
                          employeeNameController,
                      decoration: InputDecoration(
                        hintText:
                            "Enter Employee Name",
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "2. Employee ID",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller:
                          employeeIdController,
                      decoration: InputDecoration(
                        hintText:
                            "Enter Employee ID",
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(15),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "3. Department",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      value:
                          selectedDepartment,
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
                              "Software Development",
                          child: Text(
                              "Software Development"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Quality Assurance",
                          child: Text(
                              "Quality Assurance"),
                        ),
                        DropdownMenuItem(
                          value: "DevOps",
                          child: Text("DevOps"),
                        ),
                        DropdownMenuItem(
                          value: "UI/UX",
                          child: Text("UI/UX"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedDepartment =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "4. Designation",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      value:
                          selectedDesignation,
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
                          value: "Intern",
                          child: Text("Intern"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Software Engineer",
                          child: Text(
                              "Software Engineer"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Senior Software Engineer",
                          child: Text(
                              "Senior Software Engineer"),
                        ),
                        DropdownMenuItem(
                          value: "Team Lead",
                          child: Text("Team Lead"),
                        ),
                        DropdownMenuItem(
                          value:
                              "Project Manager",
                          child: Text(
                              "Project Manager"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedDesignation =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "5. Years of Experience",
                      style: TextStyle(
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      value:
                          selectedExperience,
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
                          value: "0-1 Years",
                          child: Text("0-1 Years"),
                        ),
                        DropdownMenuItem(
                          value: "1-3 Years",
                          child: Text("1-3 Years"),
                        ),
                        DropdownMenuItem(
                          value: "3-5 Years",
                          child: Text("3-5 Years"),
                        ),
                        DropdownMenuItem(
                          value: "5+ Years",
                          child: Text("5+ Years"),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          selectedExperience =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 35),
                    SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor:
          const Color(0xFF4338CA),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(15),
      ),
    ),
    onPressed: () {

      if (employeeNameController.text
              .trim()
              .isEmpty ||
          employeeIdController.text
              .trim()
              .isEmpty ||
          selectedDepartment == null ||
          selectedDesignation == null ||
          selectedExperience == null) {

        ScaffoldMessenger.of(context)
            .showSnackBar(
          const SnackBar(
            content: Text(
              "Please fill all fields",
            ),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => FeedbackFormPage2(
            employeeName:
                employeeNameController.text
                    .trim(),
            employeeId:
                employeeIdController.text
                    .trim(),
            department:
                selectedDepartment!,
            designation:
                selectedDesignation!,
            experience:
                selectedExperience!,
          ),
        ),
      );
    },
    child: const Text(
      "Next",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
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