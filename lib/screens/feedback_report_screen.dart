import 'package:flutter/material.dart';

import '../models/feedback_model.dart';
import '../services/local_storage_service.dart';
import 'login_screen.dart';

class FeedbackReportScreen extends StatefulWidget {
  const FeedbackReportScreen({super.key});

  @override
  State<FeedbackReportScreen> createState() =>
      _FeedbackReportScreenState();
}

class _FeedbackReportScreenState
    extends State<FeedbackReportScreen> {

  List<FeedbackModel> feedbacks = [];
  List<FeedbackModel> filteredFeedbacks = [];

  double averageRating = 0;

  final searchController =
      TextEditingController();

  String selectedFilter = "All";

  int positiveReviews = 0;
  int negativeReviews = 0;

  @override
  void initState() {
    super.initState();
    loadFeedbacks();
  }

  Future<void> loadFeedbacks() async {

    final data =
        await LocalStorageService.getAllFeedbacks();

    final avg =
        await LocalStorageService.getAverageRating();

    int positive = 0;
    int negative = 0;

    for (var item in data) {
      if (item.overallRating >= 4) {
        positive++;
      } else {
        negative++;
      }
    }

    setState(() {
      feedbacks = data;
      filteredFeedbacks = data;
      averageRating = avg;
      positiveReviews = positive;
      negativeReviews = negative;
    });
  }

  void searchFeedback(String value) {

    setState(() {
      filteredFeedbacks = feedbacks.where((item) {

        final name =
            item.employeeName.toLowerCase();

        final id =
            item.employeeId.toLowerCase();

        return name.contains(
                   value.toLowerCase(),
               ) ||
               id.contains(
                   value.toLowerCase(),
               );
      }).toList();
    });
  }

  void filterRating(String value) {

    setState(() {

      selectedFilter = value;

      if (value == "All") {
        filteredFeedbacks = feedbacks;
      } else {

        int rating =
            int.parse(value[0]);

        filteredFeedbacks =
            feedbacks.where((item) {
          return item.overallRating ==
              rating;
        }).toList();
      }
    });
  }

  Future<void> deleteFeedback(
      int index) async {

    feedbacks.removeAt(index);

    setState(() {
      filteredFeedbacks = feedbacks;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor:
            const Color(0xFF4338CA),
        foregroundColor: Colors.white,

        title: const Text(
          "Feedback Reports",
        ),

        actions: [

          IconButton(
            icon: const Icon(
              Icons.refresh,
            ),
            onPressed: loadFeedbacks,
          ),

          IconButton(
            icon: const Icon(
              Icons.logout,
            ),
            onPressed: () {

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      const LoginScreen(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Row(
              children: [

                _buildCard(
                  "Total Feedbacks",
                  feedbacks.length.toString(),
                  Icons.feedback,
                  Colors.blue,
                ),

                const SizedBox(width: 12),

                _buildCard(
                  "Average Rating",
                  averageRating
                      .toStringAsFixed(1),
                  Icons.star,
                  Colors.amber,
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [

                _buildCard(
                  "Positive Reviews",
                  positiveReviews.toString(),
                  Icons.thumb_up,
                  Colors.green,
                ),

                const SizedBox(width: 12),

                _buildCard(
                  "Negative Reviews",
                  negativeReviews.toString(),
                  Icons.thumb_down,
                  Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller:
                        searchController,
                    onChanged:
                        searchFeedback,

                    decoration:
                        InputDecoration(
                      hintText:
                          "Search Employee Name / ID",

                      prefixIcon:
                          const Icon(
                        Icons.search,
                      ),

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                SizedBox(
                  width: 180,

                  child:
                      DropdownButtonFormField<
                          String>(
                    value:
                        selectedFilter,

                    decoration:
                        InputDecoration(
                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                                    12),
                      ),
                    ),

                    items: const [

                      DropdownMenuItem(
                        value: "All",
                        child: Text("All"),
                      ),

                      DropdownMenuItem(
                        value: "5 Star",
                        child: Text(
                            "5 Star"),
                      ),

                      DropdownMenuItem(
                        value: "4 Star",
                        child: Text(
                            "4 Star"),
                      ),

                      DropdownMenuItem(
                        value: "3 Star",
                        child: Text(
                            "3 Star"),
                      ),

                      DropdownMenuItem(
                        value: "2 Star",
                        child: Text(
                            "2 Star"),
                      ),

                      DropdownMenuItem(
                        value: "1 Star",
                        child: Text(
                            "1 Star"),
                      ),
                    ],

                    onChanged: (value) {
                      filterRating(
                          value!);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Align(
              alignment:
                  Alignment.centerLeft,
              child: Text(
                "Employee Feedbacks",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),
            Expanded(
  child: ListView.builder(
    itemCount: filteredFeedbacks.length,

    itemBuilder: (context, index) {

      final feedback =
          filteredFeedbacks[index];

      return Card(
        elevation: 2,
        margin: const EdgeInsets.only(
          bottom: 12,
        ),

        child: ListTile(

          leading: CircleAvatar(
            backgroundColor:
                const Color(0xFF4338CA),

            child: Text(
              feedback.employeeName[0]
                  .toUpperCase(),

              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ),

          title: Text(
            feedback.employeeName,

            style: const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          subtitle: Text(
            "${feedback.department} • Rating ${feedback.overallRating}/5",
          ),

          trailing: Row(
            mainAxisSize:
                MainAxisSize.min,

            children: [

              IconButton(
                icon: const Icon(
                  Icons.delete,
                  color: Colors.red,
                ),

                onPressed: () {
                  deleteFeedback(index);
                },
              ),

              const Icon(
                Icons.arrow_forward_ios,
                size: 18,
              ),
            ],
          ),

          onTap: () {

            showDialog(
              context: context,

              builder: (_) =>
                  AlertDialog(

                title: Text(
                  feedback.employeeName,
                ),

                content: SizedBox(
                  width: 500,

                  child:
                      SingleChildScrollView(

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Text(
                          "Employee ID: ${feedback.employeeId}",
                        ),

                        Text(
                          "Department: ${feedback.department}",
                        ),

                        Text(
                          "Designation: ${feedback.designation}",
                        ),

                        Text(
                          "Experience: ${feedback.experience}",
                        ),

                        const Divider(),

                        Text(
                          "Q6: ${feedback.projectPlanning}",
                        ),

                        Text(
                          "Q7: ${feedback.communicationFrequency}",
                        ),

                        Text(
                          "Q8: ${feedback.managerSupport}",
                        ),

                        Text(
                          "Q9: ${feedback.requirementCommunication}",
                        ),

                        Text(
                          "Q10: ${feedback.productivityFactor}",
                        ),

                        Text(
                          "Q11: ${feedback.feedbackFrequency}",
                        ),

                        Text(
                          "Q12: ${feedback.resourceNeeded}",
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Text(
                          "Q13:",
                          style:
                              const TextStyle(
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        Text(
                          feedback.blocker,
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Text(
                          "Q14:",
                          style:
                              const TextStyle(
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        Text(
                          feedback
                              .suggestion,
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Text(
                          "Q15 Rating: ${feedback.overallRating}/5",
                          style:
                              const TextStyle(
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                actions: [

                  TextButton(
                    onPressed: () {
                      Navigator.pop(
                          context);
                    },

                    child:
                        const Text(
                      "Close",
                    ),
                  ),
                ],
              ),
            );
          },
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

Widget _buildCard(
  String title,
  String value,
  IconData icon,
  Color color,
) {
  return Expanded(
    child: Container(
      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(16),

        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        children: [

          Icon(
            icon,
            color: color,
            size: 35,
          ),

          const SizedBox(
            height: 10,
          ),

          Text(
            title,

            style:
                const TextStyle(
              fontWeight:
                  FontWeight.w600,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Text(
            value,

            style:
                const TextStyle(
              fontSize: 28,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
}