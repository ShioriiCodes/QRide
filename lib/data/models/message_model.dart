class MessageModel {
  const MessageModel({
    required this.id,
    required this.bookingId,
    required this.senderId,
    required this.message,
    required this.createdAt,
  });

  final String id;
  final String bookingId;
  final String senderId;
  final String message;
  final DateTime createdAt;

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] as String,
      bookingId: json['booking_id'] as String,
      senderId: json['sender_id'] as String,
      message: json['message'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
