class Certificate {
  final String id;
  final String learnerDid;
  final String learnerName;
  final String issuerName;
  final String courseName;
  final DateTime issuedOn;
  final String transactionId; // for QR code
  final String fileHash;
  final bool isClaimed;

  const Certificate({
    required this.id,
    required this.learnerDid,
    required this.learnerName,
    required this.issuerName,
    required this.courseName,
    required this.issuedOn,
    required this.transactionId,
    required this.fileHash,
    required this.isClaimed,
  });

  Certificate copyWith({
    bool? isClaimed,
  }) {
    return Certificate(
      id: id,
      learnerDid: learnerDid,
      learnerName: learnerName,
      issuerName: issuerName,
      courseName: courseName,
      issuedOn: issuedOn,
      transactionId: transactionId,
      fileHash: fileHash,
      isClaimed: isClaimed ?? this.isClaimed,
    );
  }

  factory Certificate.fromJson(Map<String, dynamic> json) {
    return Certificate(
      id: json['id'] as String,
      learnerDid: json['learnerDid'] as String,
      learnerName: json['learnerName'] as String,
      issuerName: json['issuerName'] as String,
      courseName: json['courseName'] as String,
      issuedOn: DateTime.parse(json['issuedOn'] as String),
      transactionId: json['transactionId'] as String,
      fileHash: json['fileHash'] as String,
      isClaimed: json['isClaimed'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'learnerDid': learnerDid,
        'learnerName': learnerName,
        'issuerName': issuerName,
        'courseName': courseName,
        'issuedOn': issuedOn.toIso8601String(),
        'transactionId': transactionId,
        'fileHash': fileHash,
        'isClaimed': isClaimed,
      };
}


