import 'package:abc_mobile/service/api.dart';

class AuthResponse {
  String? accessToken;
  // String? refreshToken;
  bool isSubscribed = false;
  final User? user;
  UserSubscription? subscription;

  AuthResponse({
    this.accessToken,
    this.isSubscribed = false,
    this.user,
    this.subscription,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      accessToken: json['accessToken'],
      isSubscribed: json['isSubscribed'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      subscription: json['subscription'] != null
          ? UserSubscription.fromJson(json['subscription'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'isSubscribed': isSubscribed,
      'user': user?.toJson(),
      'subscription': subscription?.toJson(),
    };
  }
}

class User {
  final int? id;
  String? username;
  final String? email;
  final String? googleId;
  final String? password;
  final String? passwordHash;
  String? role;
  final String avatar;

  User({
    this.id,
    this.username,
    this.email,
    this.googleId,
    this.password,
    this.passwordHash,
    this.role,
    this.avatar = "",
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      googleId: json['googleId'],
      password: json['password'],
      passwordHash: json['passwordHash'],
      role: json['role'],
      avatar: json['avatar'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'googleId': googleId,
      'password': password,
      'passwordHash': passwordHash,
      'role': role,
      'avatar': avatar,
    };
  }

  String getAvatarUrl() {
    if (avatar.isNotEmpty) {
      return "$baseUrl/api/users/avatar/user/$id";
    } else {
      return "";
    }
  }
}

class SubscriptionPlan {
  final int id;
  final String name;
  final int durationInDays;
  final double price;
  final String? description;
  final String? exam;
  final double? discount;

  SubscriptionPlan({
    required this.id,
    required this.name,
    required this.durationInDays,
    required this.price,
    this.description,
    this.exam,
    this.discount,
  });

  // Factory constructor for creating a SubscriptionPlan from JSON
  factory SubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlan(
      id: json['id'] as int,
      name: json['name'] as String,
      durationInDays: json['durationInDays'] as int,
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String?,
      exam: json['exam'] as String?,
      discount: (json['discount'] as num).toDouble(),
    );
  }

  // Method for converting a SubscriptionPlan to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'durationInDays': durationInDays,
      'price': price,
      'description': description,
      'exam': exam,
      'discount': discount,
    };
  }

  // Override toString for better debugging
  @override
  String toString() {
    return 'SubscriptionPlan{id: $id, name: $name, durationInDays: $durationInDays, price: $price, description: $description, exam: $exam, discount: $discount}';
  }
}

class UserSubscription {
  final int? id;
  final int? userId;
  final int? planId;
  final DateTime? startDate;
  final DateTime? endDate;
  bool? isActive;

  final SubscriptionPlan? plan;

  UserSubscription({
    this.id,
    this.userId,
    this.planId,
    this.startDate,
    this.endDate,
    this.isActive,
    this.plan,
  });

  factory UserSubscription.fromJson(Map<String, dynamic> json) {
    DateTime? end;
    if (json['endDate'] != null) {
      DateTime utcTime = DateTime.parse(json['endDate']);
      end = utcTime.toLocal();
    }
    DateTime? start;
    if (json['startDate'] != null) {
      DateTime utcTime = DateTime.parse(json['startDate']);
      start = utcTime.toLocal();
    }
    print("end:${end}, jsonDate:${json['endDate']}");

    return UserSubscription(
      id: json['id'],
      userId: json['userId'],
      planId: json['planId'],
      startDate: start,
      endDate: end,
      isActive: json['isActive'],
      plan: json['plan'] != null
          ? SubscriptionPlan.fromJson(json['plan'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'planId': planId,
      'startDate': startDate,
      'endDate': endDate,
      'isActive': isActive,
      'plan': plan?.toJson(),
    };
  }
}

class Payment {
  final int? id;
  final int? userId;
  final double? amount;
  final DateTime? paymentDate;
  final String? paymentMethod;
  final String? transactionId;
  final String? status;

  Payment({
    this.id,
    this.userId,
    this.amount,
    this.paymentDate,
    this.paymentMethod,
    this.transactionId,
    this.status,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      userId: json['userId'],
      amount: (json['amount'] as num?)?.toDouble(),
      paymentDate: json['paymentDate'] != null
          ? DateTime.parse(json['paymentDate'])
          : null,
      paymentMethod: json['paymentMethod'],
      transactionId: json['transactionId'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'amount': amount,
      'paymentDate': paymentDate?.toIso8601String(),
      'paymentMethod': paymentMethod,
      'transactionId': transactionId,
      'status': status,
    };
  }
}

// models/subscription_detail.dart
class SubscriptionDetail {
  final int subscriptionId;
  final int userId;
  final int planId;
  final String planName;
  final DateTime startDate;
  final DateTime createdDate;
  final DateTime? endDate;
  final bool isActive;
  final String? sessionId;
  final String? exam;
  final num? price;
  final num? discount;
  final int? durationInDays;

  SubscriptionDetail({
    required this.subscriptionId,
    required this.userId,
    required this.planId,
    required this.planName,
    required this.startDate,
    required this.createdDate,
    required this.endDate,
    required this.isActive,
    required this.sessionId,
    this.exam,
    this.price,
    this.discount,
    this.durationInDays,
  });

  factory SubscriptionDetail.fromJson(Map<String, dynamic> json) {
    DateTime? parseDate(dynamic v) =>
        (v == null) ? null : DateTime.parse(v as String);

    return SubscriptionDetail(
      subscriptionId: json['subscriptionId'],
      userId: json['userId'],
      planId: json['planId'],
      planName: json['planName'],
      startDate: DateTime.parse(json['startDate']),
      createdDate: DateTime.parse(json['createdDate']),
      endDate: parseDate(json['endDate']),
      isActive: json['isActive'],
      sessionId: json['sessionId'],
      exam: json['exam'],
      price: json['price'],
      discount: json['discount'],
      durationInDays: json['durationInDays'],
    );
  }
}

class StripeInvoice {
  final String hostedInvoiceUrl;
  final String invoicePdf;
  final DateTime periodStart;
  final DateTime periodEnd;
  final String status;
  final int subtotal;
  final int total;
  final DateTime created;
  final int amountPaid;

  StripeInvoice({
    required this.hostedInvoiceUrl,
    required this.invoicePdf,
    required this.periodStart,
    required this.periodEnd,
    required this.status,
    required this.subtotal,
    required this.total,
    required this.created,
    required this.amountPaid,
  });

  factory StripeInvoice.fromJson(Map<String, dynamic> json) {
    return StripeInvoice(
      hostedInvoiceUrl: json['hostedInvoiceUrl'] ?? '',
      invoicePdf: json['invoicePdf'] ?? '',
      periodStart: DateTime.parse(json['periodStart']).toUtc().toLocal(),
      periodEnd: DateTime.parse(json['periodEnd']).toUtc().toLocal(),
      status: json['status'] ?? '',
      subtotal: json['subtotal'] ?? 0,
      total: json['total'] ?? 0,
      created: DateTime.parse(json['created']).toUtc().toLocal(),
      amountPaid: json['amountPaid'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
    'hostedInvoiceUrl': hostedInvoiceUrl,
    'invoicePdf': invoicePdf,
    'periodStart': periodStart.toIso8601String(),
    'periodEnd': periodEnd.toIso8601String(),
    'status': status,
    'subtotal': subtotal,
    'total': total,
    'created': created.toIso8601String(),
    'amountPaid': amountPaid,
  };
}
