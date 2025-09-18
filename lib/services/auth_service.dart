import 'dart:math';
import 'dart:developer' as dev;

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  // Debug test users for development
  static const Map<String, Map<String, dynamic>> debugUsers = {
    'debug_rider': {
      'name': 'Test Rider',
      'phone': '9876543210',
      'userType': 'customer',
      'userId': 'debug_rider_001',
    },
    'debug_driver': {
      'name': 'Test Driver',
      'phone': '9876543211',
      'userType': 'driver',
      'userId': 'debug_driver_001',
    },
  };

  String? _currentUserId;
  String? _currentUserType; // 'driver' or 'customer'
  String? _currentUserName;
  String? _currentPhoneNumber;

  // For demo purposes - in real app, this would be handled by Firebase Auth
  final Map<String, String> _otpStorage = {};

  bool get isLoggedIn => _currentUserId != null;
  String? get currentUserId => _currentUserId;
  String? get currentUserType => _currentUserType;
  String? get currentUserName => _currentUserName;
  String? get currentPhoneNumber => _currentPhoneNumber;

  // Generate OTP for demo (in real app, SMS service would send this)
  String generateOTP(String phoneNumber) {
    final otp = (Random().nextInt(9000) + 1000).toString();
    _otpStorage[phoneNumber] = otp;
    dev.log('OTP for $phoneNumber: $otp'); // For demo - remove in production
    return otp;
  }

  // Verify OTP
  bool verifyOTP(String phoneNumber, String enteredOTP) {
    final storedOTP = _otpStorage[phoneNumber];
    if (storedOTP == enteredOTP) {
      _otpStorage.remove(phoneNumber);
      return true;
    }
    return false;
  }

  // Login user
  void loginUser({
    required String phoneNumber,
    required String userType,
    required String userName,
  }) {
    _currentUserId = 'user_${DateTime.now().millisecondsSinceEpoch}';
    _currentUserType = userType;
    _currentUserName = userName;
    _currentPhoneNumber = phoneNumber;
  }

  // Logout user
  void logout() {
    _currentUserId = null;
    _currentUserType = null;
    _currentUserName = null;
    _currentPhoneNumber = null;
  }

  // Check if user is driver
  bool get isDriver => _currentUserType == 'driver';

  // Check if user is customer
  bool get isCustomer => _currentUserType == 'customer';

  // Debug login method - instantly login as rider
  bool debugLoginAsRider() {
    try {
      final riderData = debugUsers['debug_rider']!;
      loginUser(
        phoneNumber: riderData['phone']!,
        userType: riderData['userType']!,
        userName: riderData['name']!,
      );
      dev.log('Debug: Logged in as ${riderData['name']}');
      return true;
    } catch (e) {
      dev.log('Debug login failed: $e');
      return false;
    }
  }

  // Debug login method - instantly login as driver
  bool debugLoginAsDriver() {
    try {
      final driverData = debugUsers['debug_driver']!;
      loginUser(
        phoneNumber: driverData['phone']!,
        userType: driverData['userType']!,
        userName: driverData['name']!,
      );
      dev.log('Debug: Logged in as ${driverData['name']}');
      return true;
    } catch (e) {
      dev.log('Debug login failed: $e');
      return false;
    }
  }
}
