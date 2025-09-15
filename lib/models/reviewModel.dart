import 'package:cloud_firestore/cloud_firestore.dart';

class Review {
  final String reviewText;
  final Timestamp timestamp;

  Review({required this.reviewText, required this.timestamp});
}

class ReviewWithUserInfo {
  final Review review;
  final String userName;
  final String userImage;

  ReviewWithUserInfo({
    required this.review,
    required this.userName,
    required this.userImage,
  });
}