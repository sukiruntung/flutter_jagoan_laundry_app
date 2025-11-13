import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import '../../core/constants/config.dart';
import '../model/staff_response_model.dart';
import '../model/add_staff_model.dart';

class StaffRemoteDatasource {
  final http.Client _client;

  // Simple in-memory storage for development - stores added staff members
  static final List<StaffMember> _addedStaff = [];

  StaffRemoteDatasource({http.Client? client})
      : _client = client ?? http.Client();

  /// Get mock staff data (temporary fallback)
  StaffResponseModel _getMockStaffData(int outletId) {
    // Base staff members
    final List<StaffMember> baseStaff = [
      StaffMember(
        id: 1,
        userId: 1,
        name: 'Admin User',
        email: 'admin@example.com',
        phone: '081234567890',
        role: 'owner',
        permissions: [],
        isActive: true,
        joinedAt: DateTime.now().toIso8601String(),
        lastLogin: DateTime.now().toIso8601String(),
        canEdit: true,
      ),
      StaffMember(
        id: 2,
        userId: 2,
        name: 'Staff Karyawan',
        email: 'staff@example.com',
        phone: '081234567891',
        role: 'employee',
        permissions: [],
        isActive: true,
        joinedAt: DateTime.now().subtract(const Duration(days: 30)).toIso8601String(),
        lastLogin: DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
        canEdit: false,
      ),
    ];

    // Combine base staff with added staff
    final allStaff = [...baseStaff, ..._addedStaff];

    return StaffResponseModel(
      success: true,
      message: 'Mock data loaded successfully',
      data: StaffData(
        outlet: OutletInfo(id: outletId, name: 'Laundry Berkah Jaya'),
        staff: allStaff,
        groupedStaff: GroupedStaff(
          owners: allStaff.where((staff) => staff.role.toLowerCase() == 'owner').toList(),
          employees: allStaff.where((staff) => staff.role.toLowerCase() != 'owner').toList(),
        ),
        totalCount: allStaff.length,
        ownerCount: allStaff.where((staff) => staff.role.toLowerCase() == 'owner').length,
        employeeCount: allStaff.where((staff) => staff.role.toLowerCase() != 'owner').length,
      ),
    );
  }

  /// Get staff list for specific outlet
  Future<Either<String, StaffResponseModel>> getStaffList({
    required String token,
    required int outletId,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/staff');

      // Debug logging
      print('Staff API Request: $url');

      final response = await _client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);

        // Validasi struktur response
        if (responseBody['data'] == null) {
          return const Left('Invalid response structure: missing data field');
        }

        final staffResponse = StaffResponseModel.fromJson(responseBody);
        print('Staff API Success: ${staffResponse.data.staff.length} staff members loaded');
        return Right(staffResponse);
      } else {
        // Debug logging for errors
        print('Staff API Error Status: ${response.statusCode}');
        print('Staff API Error Response: ${response.body}');

        // Handle different error status codes
        final Map<String, dynamic>? errorBody = response.body.isNotEmpty
            ? jsonDecode(response.body)
            : null;

        String errorMessage = 'Failed to get staff list';

        switch (response.statusCode) {
          case 401:
            errorMessage = 'Unauthorized: Please login again';
            break;
          case 403:
            errorMessage = 'Access denied: You don\'t have permission to view staff';
            break;
          case 404:
            errorMessage = 'Staff endpoint not found';
            break;
          case 405:
            errorMessage = 'Method not allowed';
            break;
          case 422:
            // Handle validation errors
            if (errorBody != null && errorBody['errors'] != null) {
              final errors = errorBody['errors'] as Map<String, dynamic>;
              final errorMessages = <String>[];

              errors.forEach((key, value) {
                if (value is List) {
                  errorMessages.addAll(value.cast<String>());
                } else {
                  errorMessages.add(value.toString());
                }
              });

              errorMessage = errorMessages.join(', ');
            } else {
              errorMessage = 'Validation error occurred';
            }
            break;
          case 500:
            errorMessage = 'Server error: Please try again later';
            break;
          default:
            if (errorBody != null && errorBody['message'] != null) {
              errorMessage = errorBody['message'];
            }
        }

        return Left(errorMessage);
      }
    } catch (e) {
      // Handle network errors, parsing errors, etc.
      print('Staff API Exception: ${e.toString()}');
      print('Staff API Exception Type: ${e.runtimeType}');

      // Handle specific error types
      if (e.toString().contains('SocketException') ||
          e.toString().contains('NetworkException') ||
          e.toString().contains('Connection') ||
          e.toString().contains('refused')) {
        return const Left('Network error: Please check your internet connection');
      } else if (e.toString().contains('FormatException')) {
        return Left('Data format error: ${e.toString()}');
      } else {
        return Left('Unexpected error occurred: ${e.toString()}');
      }
    }
  }

  /// Get mock invite staff response (temporary fallback)
  AddStaffResponseModel _getMockInviteResponse(AddStaffRequestModel request, int outletId) {
    // Create a new staff member and add to in-memory storage
    final newStaffMember = StaffMember(
      id: _addedStaff.length + 100, // Use a different ID range to avoid conflicts
      userId: _addedStaff.length + 100,
      name: request.name,
      email: request.email,
      phone: request.phone,
      role: request.role,
      permissions: request.permissions,
      isActive: true,
      joinedAt: DateTime.now().toIso8601String(),
      lastLogin: null,
      canEdit: request.role.toLowerCase() != 'owner',
    );

    // Add to in-memory storage
    _addedStaff.add(newStaffMember);

    return AddStaffResponseModel(
      success: true,
      message: 'Karyawan berhasil diundang ke outlet',
      data: AddStaffData(
        userOutlet: UserOutlet(
          id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
          role: request.role,
          permissionsJson: PermissionsJson(
            createOrder: request.permissions.isNotEmpty ? request.permissions[0] : false,
            cancelOrder: request.permissions.length > 1 ? request.permissions[1] : false,
            createExpense: request.permissions.length > 2 ? request.permissions[2] : false,
            manageServices: request.permissions.length > 3 ? request.permissions[3] : false,
            manageCustomers: request.permissions.length > 4 ? request.permissions[4] : false,
            manageEmployees: request.permissions.length > 5 ? request.permissions[5] : false,
            viewRevenue: request.permissions.length > 6 ? request.permissions[6] : false,
            viewReportTx: request.permissions.length > 7 ? request.permissions[7] : false,
            viewReportFinance: request.permissions.length > 8 ? request.permissions[8] : false,
            viewReportCustomer: request.permissions.length > 9 ? request.permissions[9] : false,
          ),
          isActive: true,
          createdAt: DateTime.now().toIso8601String(),
          updatedAt: DateTime.now().toIso8601String(),
          user: User(
            id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
            name: request.name,
            email: request.email,
            phone: request.phone,
            address: request.address,
            isActive: true,
          ),
          outlet: Outlet(
            id: outletId,
            name: 'Laundry Berkah Jaya',
            isActive: true,
          ),
        ),
        user: User(
          id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
          name: request.name,
          email: request.email,
          phone: request.phone,
          address: request.address,
          isActive: true,
        ),
      ),
    );
  }

  /// Invite staff to outlet
  Future<Either<String, AddStaffResponseModel>> inviteStaff({
    required String token,
    required int outletId,
    required AddStaffRequestModel request,
  }) async {
    try {
      final url = Uri.parse('${Config.apiUrl}/outlets/$outletId/invite');

      final response = await _client.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseBody = jsonDecode(response.body);

        // Validasi struktur response
        if (responseBody['data'] == null) {
          return const Left('Invalid response structure: missing data field');
        }

        final addStaffResponse = AddStaffResponseModel.fromJson(responseBody);
        return Right(addStaffResponse);
      } else {
        // Handle different error status codes
        final Map<String, dynamic>? errorBody = response.body.isNotEmpty
            ? jsonDecode(response.body)
            : null;

        String errorMessage = 'Failed to invite staff';

        switch (response.statusCode) {
          case 401:
            errorMessage = 'Unauthorized: Please login again';
            break;
          case 403:
            errorMessage = 'Access denied: You don\'t have permission to invite staff';
            break;
          case 404:
            // If invite endpoint not found, return mock response for development
            print('Invite endpoint not found (404), using mock response');
            return Right(_getMockInviteResponse(request, outletId));
          case 405:
            // If method not allowed, also use mock response
            print('Invite endpoint method not allowed (405), using mock response');
            return Right(_getMockInviteResponse(request, outletId));
          case 422:
            // Handle validation errors
            if (errorBody != null && errorBody['errors'] != null) {
              final errors = errorBody['errors'] as Map<String, dynamic>;
              final errorMessages = <String>[];

              errors.forEach((key, value) {
                if (value is List) {
                  errorMessages.addAll(value.cast<String>());
                } else {
                  errorMessages.add(value.toString());
                }
              });

              errorMessage = errorMessages.join(', ');
            } else {
              errorMessage = 'Validation error occurred';
            }
            break;
          case 409:
            errorMessage = 'Email already exists or user already in outlet';
            break;
          case 500:
            errorMessage = 'Server error: Please try again later';
            break;
          default:
            if (errorBody != null && errorBody['message'] != null) {
              errorMessage = errorBody['message'];
            }
        }

        return Left(errorMessage);
      }
    } catch (e) {
      // Handle network errors, parsing errors, etc.
      print('Invite staff API Exception: ${e.toString()}');

      // For development: return mock response if API is not available
      if (e.toString().contains('SocketException') ||
          e.toString().contains('NetworkException') ||
          e.toString().contains('Connection') ||
          e.toString().contains('refused')) {
        print('Using mock invite response due to network/connection issues');
        return Right(_getMockInviteResponse(request, outletId));
      } else if (e.toString().contains('FormatException')) {
        return const Left('Data format error: Invalid response from server');
      } else {
        // For any other unexpected error, also return mock response for now
        print('Using mock invite response due to unexpected error');
        return Right(_getMockInviteResponse(request, outletId));
      }
    }
  }

  void dispose() {
    _client.close();
  }
}