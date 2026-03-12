class CriminalPerson {
  final int? id;
  final String fileNumber;
  final String fullName;
  final String alias;
  final String nationalId;
  final String passportNumber;
  final String nationality;
  final String birthDate;
  final String phone;
  final String address;
  final String latitude;
  final String longitude;
  final String lastKnownLocation;
  final String crimeType;
  final String modusOperandi;
  final String riskLevel;
  final String status;
  final String marks;
  final String tattoo;
  final String scars;
  final String disability;
  final String height;
  final String weight;
  final String eyeColor;
  final String hairColor;
  final String vehicle;
  final String vehiclePlate;
  final String associates;
  final String priorRecords;
  final String lastCaseDate;
  final String notes;
  final String imagePath;

  const CriminalPerson({
    this.id,
    required this.fileNumber,
    required this.fullName,
    required this.alias,
    required this.nationalId,
    required this.passportNumber,
    required this.nationality,
    required this.birthDate,
    required this.phone,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.lastKnownLocation,
    required this.crimeType,
    required this.modusOperandi,
    required this.riskLevel,
    required this.status,
    required this.marks,
    required this.tattoo,
    required this.scars,
    required this.disability,
    required this.height,
    required this.weight,
    required this.eyeColor,
    required this.hairColor,
    required this.vehicle,
    required this.vehiclePlate,
    required this.associates,
    required this.priorRecords,
    required this.lastCaseDate,
    required this.notes,
    required this.imagePath,
  });

  factory CriminalPerson.empty() => const CriminalPerson(
        fileNumber: '',
        fullName: '',
        alias: '',
        nationalId: '',
        passportNumber: '',
        nationality: '',
        birthDate: '',
        phone: '',
        address: '',
        latitude: '',
        longitude: '',
        lastKnownLocation: '',
        crimeType: '',
        modusOperandi: '',
        riskLevel: 'متوسط',
        status: 'مراقبة',
        marks: '',
        tattoo: '',
        scars: '',
        disability: '',
        height: '',
        weight: '',
        eyeColor: '',
        hairColor: '',
        vehicle: '',
        vehiclePlate: '',
        associates: '',
        priorRecords: '',
        lastCaseDate: '',
        notes: '',
        imagePath: '',
      );

  CriminalPerson copyWith({
    int? id,
    String? fileNumber,
    String? fullName,
    String? alias,
    String? nationalId,
    String? passportNumber,
    String? nationality,
    String? birthDate,
    String? phone,
    String? address,
    String? latitude,
    String? longitude,
    String? lastKnownLocation,
    String? crimeType,
    String? modusOperandi,
    String? riskLevel,
    String? status,
    String? marks,
    String? tattoo,
    String? scars,
    String? disability,
    String? height,
    String? weight,
    String? eyeColor,
    String? hairColor,
    String? vehicle,
    String? vehiclePlate,
    String? associates,
    String? priorRecords,
    String? lastCaseDate,
    String? notes,
    String? imagePath,
  }) {
    return CriminalPerson(
      id: id ?? this.id,
      fileNumber: fileNumber ?? this.fileNumber,
      fullName: fullName ?? this.fullName,
      alias: alias ?? this.alias,
      nationalId: nationalId ?? this.nationalId,
      passportNumber: passportNumber ?? this.passportNumber,
      nationality: nationality ?? this.nationality,
      birthDate: birthDate ?? this.birthDate,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      lastKnownLocation: lastKnownLocation ?? this.lastKnownLocation,
      crimeType: crimeType ?? this.crimeType,
      modusOperandi: modusOperandi ?? this.modusOperandi,
      riskLevel: riskLevel ?? this.riskLevel,
      status: status ?? this.status,
      marks: marks ?? this.marks,
      tattoo: tattoo ?? this.tattoo,
      scars: scars ?? this.scars,
      disability: disability ?? this.disability,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      eyeColor: eyeColor ?? this.eyeColor,
      hairColor: hairColor ?? this.hairColor,
      vehicle: vehicle ?? this.vehicle,
      vehiclePlate: vehiclePlate ?? this.vehiclePlate,
      associates: associates ?? this.associates,
      priorRecords: priorRecords ?? this.priorRecords,
      lastCaseDate: lastCaseDate ?? this.lastCaseDate,
      notes: notes ?? this.notes,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'fileNumber': fileNumber,
        'fullName': fullName,
        'alias': alias,
        'nationalId': nationalId,
        'passportNumber': passportNumber,
        'nationality': nationality,
        'birthDate': birthDate,
        'phone': phone,
        'address': address,
        'latitude': latitude,
        'longitude': longitude,
        'lastKnownLocation': lastKnownLocation,
        'crimeType': crimeType,
        'modusOperandi': modusOperandi,
        'riskLevel': riskLevel,
        'status': status,
        'marks': marks,
        'tattoo': tattoo,
        'scars': scars,
        'disability': disability,
        'height': height,
        'weight': weight,
        'eyeColor': eyeColor,
        'hairColor': hairColor,
        'vehicle': vehicle,
        'vehiclePlate': vehiclePlate,
        'associates': associates,
        'priorRecords': priorRecords,
        'lastCaseDate': lastCaseDate,
        'notes': notes,
        'imagePath': imagePath,
      };

  factory CriminalPerson.fromMap(Map<String, dynamic> map) => CriminalPerson(
        id: map['id'] as int?,
        fileNumber: map['fileNumber'] ?? '',
        fullName: map['fullName'] ?? '',
        alias: map['alias'] ?? '',
        nationalId: map['nationalId'] ?? '',
        passportNumber: map['passportNumber'] ?? '',
        nationality: map['nationality'] ?? '',
        birthDate: map['birthDate'] ?? '',
        phone: map['phone'] ?? '',
        address: map['address'] ?? '',
        latitude: map['latitude'] ?? '',
        longitude: map['longitude'] ?? '',
        lastKnownLocation: map['lastKnownLocation'] ?? '',
        crimeType: map['crimeType'] ?? '',
        modusOperandi: map['modusOperandi'] ?? '',
        riskLevel: map['riskLevel'] ?? 'متوسط',
        status: map['status'] ?? 'مراقبة',
        marks: map['marks'] ?? '',
        tattoo: map['tattoo'] ?? '',
        scars: map['scars'] ?? '',
        disability: map['disability'] ?? '',
        height: map['height'] ?? '',
        weight: map['weight'] ?? '',
        eyeColor: map['eyeColor'] ?? '',
        hairColor: map['hairColor'] ?? '',
        vehicle: map['vehicle'] ?? '',
        vehiclePlate: map['vehiclePlate'] ?? '',
        associates: map['associates'] ?? '',
        priorRecords: map['priorRecords'] ?? '',
        lastCaseDate: map['lastCaseDate'] ?? '',
        notes: map['notes'] ?? '',
        imagePath: map['imagePath'] ?? '',
      );
}
