import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qride_app/core/services/supabase_service.dart';

class DriverApplicationModel {
  const DriverApplicationModel({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.phone,
    required this.vehicleType,
    required this.plateNumber,
    required this.licenseNumber,
    required this.additionalNotes,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String userId;
  final String fullName;
  final String phone;
  final String vehicleType;
  final String plateNumber;
  final String? licenseNumber;
  final String? additionalNotes;
  final String status;
  final DateTime createdAt;

  factory DriverApplicationModel.fromJson(Map<String, dynamic> json) {
    return DriverApplicationModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      fullName: (json['full_name'] ?? '') as String,
      phone: (json['phone'] ?? '') as String,
      vehicleType: (json['vehicle_type'] ?? '') as String,
      plateNumber: (json['plate_number'] ?? '') as String,
      licenseNumber: json['license_number'] as String?,
      additionalNotes: json['additional_notes'] as String?,
      status: (json['status'] ?? 'pending') as String,
      createdAt: DateTime.tryParse((json['created_at'] ?? '').toString()) ?? DateTime.now(),
    );
  }
}

final roleUpgradeControllerProvider = Provider<RoleUpgradeController>((ref) {
  return RoleUpgradeController();
});

final driverApplicationProvider = StreamProvider.autoDispose<DriverApplicationModel?>((ref) {
  if (!SupabaseService.isInitialized) {
    return Stream.value(null);
  }
  final user = SupabaseService.client.auth.currentUser;
  if (user == null) {
    return Stream.value(null);
  }

  return SupabaseService.client
      .from('driver_applications')
      .stream(primaryKey: ['id'])
      .eq('user_id', user.id)
      .order('created_at')
      .map((rows) {
    if (rows.isEmpty) {
      return null;
    }
    DateTime parseDate(dynamic raw) =>
        DateTime.tryParse((raw ?? '').toString()) ?? DateTime.fromMillisecondsSinceEpoch(0);
    final sorted = [...rows]..sort((a, b) => parseDate(b['created_at']).compareTo(parseDate(a['created_at'])));
    return DriverApplicationModel.fromJson(sorted.first);
  });
});

class RoleUpgradeController {
  Future<void> becomeBusinessOwner({
    required String businessName,
    required String businessType,
    required String address,
    required String description,
  }) async {
    if (!SupabaseService.isInitialized) {
      throw Exception('Supabase is not configured.');
    }
    final user = SupabaseService.client.auth.currentUser;
    if (user == null) {
      throw Exception('Please login first.');
    }

    await SupabaseService.client.from('businesses').insert({
      'owner_id': user.id,
      'business_name': businessName,
      'business_type': businessType,
      'address': address,
      'description': description,
    });

    await SupabaseService.client.from('profiles').update({
      'role': 'business_owner',
    }).eq('id', user.id);
  }

  Future<void> submitDriverApplication({
    required String fullName,
    required String phone,
    required String vehicleType,
    required String plateNumber,
    String? licenseNumber,
    String? additionalNotes,
  }) async {
    if (!SupabaseService.isInitialized) {
      throw Exception('Supabase is not configured.');
    }
    final user = SupabaseService.client.auth.currentUser;
    if (user == null) {
      throw Exception('Please login first.');
    }

    await SupabaseService.client.from('driver_applications').insert({
      'user_id': user.id,
      'full_name': fullName,
      'phone': phone,
      'vehicle_type': vehicleType,
      'plate_number': plateNumber,
      'license_number': (licenseNumber ?? '').trim().isEmpty ? null : licenseNumber!.trim(),
      'additional_notes': (additionalNotes ?? '').trim().isEmpty ? null : additionalNotes!.trim(),
      'status': 'pending',
    });
  }
}

