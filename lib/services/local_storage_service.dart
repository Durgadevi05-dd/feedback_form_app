import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/feedback_model.dart';

class LocalStorageService {

  static const String feedbackKey =
      "feedback_list";

  static Future<void> saveFeedback(
      FeedbackModel feedback) async {

    final prefs =
        await SharedPreferences.getInstance();

    List<String> feedbackList =
        prefs.getStringList(feedbackKey) ?? [];

    feedbackList.add(
      jsonEncode(feedback.toJson()),
    );

    await prefs.setStringList(
      feedbackKey,
      feedbackList,
    );
  }

  static Future<List<FeedbackModel>>
      getAllFeedbacks() async {

    final prefs =
        await SharedPreferences.getInstance();

    List<String> feedbackList =
        prefs.getStringList(feedbackKey) ?? [];

    return feedbackList.map((item) {
      return FeedbackModel.fromJson(
        jsonDecode(item),
      );
    }).toList();
  }
    static Future<void> clearAllFeedbacks() async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove(feedbackKey);
  }

  static Future<int> getTotalFeedbacks() async {
    final feedbacks =
        await getAllFeedbacks();

    return feedbacks.length;
  }

  static Future<double> getAverageRating() async {
    final feedbacks =
        await getAllFeedbacks();

    if (feedbacks.isEmpty) {
      return 0;
    }

    double total = 0;

    for (var feedback in feedbacks) {
      total += feedback.overallRating;
    }

    return total / feedbacks.length;
  }
}