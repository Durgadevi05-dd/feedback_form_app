class FeedbackModel {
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

  final String feedbackFrequency;
  final String resourceNeeded;
  final String blocker;
  final String suggestion;

  final int overallRating;

  FeedbackModel({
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
    required this.feedbackFrequency,
    required this.resourceNeeded,
    required this.blocker,
    required this.suggestion,
    required this.overallRating,
  });

  Map<String, dynamic> toJson() {
    return {
      'employeeName': employeeName,
      'employeeId': employeeId,
      'department': department,
      'designation': designation,
      'experience': experience,
      'projectPlanning': projectPlanning,
      'communicationFrequency': communicationFrequency,
      'managerSupport': managerSupport,
      'requirementCommunication': requirementCommunication,
      'productivityFactor': productivityFactor,
      'feedbackFrequency': feedbackFrequency,
      'resourceNeeded': resourceNeeded,
      'blocker': blocker,
      'suggestion': suggestion,
      'overallRating': overallRating,
    };
  }

  factory FeedbackModel.fromJson(
      Map<String, dynamic> json) {
    return FeedbackModel(
      employeeName: json['employeeName'],
      employeeId: json['employeeId'],
      department: json['department'],
      designation: json['designation'],
      experience: json['experience'],
      projectPlanning: json['projectPlanning'],
      communicationFrequency:
          json['communicationFrequency'],
      managerSupport: json['managerSupport'],
      requirementCommunication:
          json['requirementCommunication'],
      productivityFactor:
          json['productivityFactor'],
      feedbackFrequency:
          json['feedbackFrequency'],
      resourceNeeded: json['resourceNeeded'],
      blocker: json['blocker'],
      suggestion: json['suggestion'],
      overallRating: json['overallRating'],
    );
  }
}