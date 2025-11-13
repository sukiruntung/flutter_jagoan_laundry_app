class AddOutletRequestModel {
  final String name;
  final String address;
  final String? phone;
  final String? logoPath;

  const AddOutletRequestModel({
    required this.name,
    required this.address,
    this.phone,
    this.logoPath,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'address': address,
      if (phone != null && phone!.isNotEmpty) 'phone': phone,
      if (logoPath != null && logoPath!.isNotEmpty) 'logo_path': logoPath,
    };
  }
}
