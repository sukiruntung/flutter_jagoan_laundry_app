class AddCustomerRequestModel {
  final String name;
  final String phone;
  final String? email;
  final String? address;
  final bool isActive;

  const AddCustomerRequestModel({
    required this.name,
    required this.phone,
    this.email,
    this.address,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      if (email != null && email!.isNotEmpty) 'email': email,
      if (address != null && address!.isNotEmpty) 'address': address,
      'is_active': isActive,
    };
  }
}
