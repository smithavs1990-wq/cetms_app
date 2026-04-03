class TicketData {
  final int? grandTotalAmount;
  final String? ticketNumber;
  final String? currentDate;
  final String? ticketIssuedOn;
  final String? displaySign;
  final String? qrCodeData;
  final List<int>? ticketQuantity;
  final List<int>? ticketRates;
  final String? governmentNameEnglish;
  final String? governmentNameMalayalam;
  final String? departmentNameEnglish;
  final String? departmentNameMalayalam;
  final String? museumNameEnglish;
  final String? museumNameMalayalam;
  final List<String>? ticketTypes;
  final List<String>? ticketTypesMalayalam;
  final List<int>? ticketTotals;

  TicketData({
    this.grandTotalAmount,
    this.ticketNumber,
    this.currentDate,
    this.ticketIssuedOn,
    this.displaySign,
    this.qrCodeData,
    this.ticketQuantity,
    this.ticketRates,
    this.governmentNameEnglish,
    this.governmentNameMalayalam,
    this.departmentNameEnglish,
    this.departmentNameMalayalam,
    this.museumNameEnglish,
    this.museumNameMalayalam,
    this.ticketTypes,
    this.ticketTypesMalayalam,
    this.ticketTotals,
  });

  factory TicketData.fromJson(Map<String, dynamic> json) {
    return TicketData(
      grandTotalAmount: json['grand_total_amount'] as int?,
      ticketNumber: json['ticket_number'] as String?,
      currentDate: json['current_date'] as String?,
      ticketIssuedOn: json['TicketIssuedOn'] as String?,
      displaySign: json['DisplaySign'] as String?,
      qrCodeData: json['qr_code_data'] as String?,
      ticketQuantity: (json['ticketQuantity'] as List?)?.map((e) => e as int).toList(),
      ticketRates: (json['ticketRates'] as List?)?.map((e) => e as int).toList(),
      governmentNameEnglish: json['GovernmentNameEnglish'] as String?,
      governmentNameMalayalam: json['GovernmentNameMalayalam'] as String?,
      departmentNameEnglish: json['DepartmentNameEnglish'] as String?,
      departmentNameMalayalam: json['DepartmentNameMalayalam'] as String?,
      museumNameEnglish: json['MuseumNameEnglish'] as String?,
      museumNameMalayalam: json['MuseumNameMalayalam'] as String?,
      ticketTypes: (json['ticketTypes'] as List?)?.map((e) => e as String).toList(),
      ticketTypesMalayalam: (json['ticketTypesMalayalam'] as List?)?.map((e) => e as String).toList(),
      ticketTotals: (json['ticketTotals'] as List?)?.map((e) => e as int).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'grand_total_amount': grandTotalAmount,
      'ticket_number': ticketNumber,
      'current_date': currentDate,
      'TicketIssuedOn': ticketIssuedOn,
      'DisplaySign': displaySign,
      'qr_code_data': qrCodeData,
      'ticketQuantity': ticketQuantity,
      'ticketRates': ticketRates,
      'GovernmentNameEnglish': governmentNameEnglish,
      'GovernmentNameMalayalam': governmentNameMalayalam,
      'DepartmentNameEnglish': departmentNameEnglish,
      'DepartmentNameMalayalam': departmentNameMalayalam,
      'MuseumNameEnglish': museumNameEnglish,
      'MuseumNameMalayalam': museumNameMalayalam,
      'ticketTypes': ticketTypes,
      'ticketTypesMalayalam': ticketTypesMalayalam,
      'ticketTotals': ticketTotals,
    };
  }
}
// class TicketData {
//   final String? governmentNameEnglish;
//   final String? departmentNameEnglish;
//   final String? museumNameEnglish;
//   final String? governmentNameMalayalam;
//   final String? departmentNameMalayalam;
//   final String? museumNameMalayalam;
//   final String? currentDate;
//   final String? ticketNumber;
//   final String? ticketIssuedOn;
//   final List<String>? ticketTypes;
//   final List<int>? ticketRates;
//   final List<int>? ticketQuantity;
//   final List<int>? ticketTotals;
//   final int? grandTotalAmount;
//   final String? qrCodeData;
//   final String? displaySign;
//
//   TicketData({
//     this.governmentNameEnglish,
//     this.departmentNameEnglish,
//     this.museumNameEnglish,
//     this.governmentNameMalayalam,
//     this.departmentNameMalayalam,
//     this.museumNameMalayalam,
//     this.currentDate,
//     this.ticketNumber,
//     this.ticketIssuedOn,
//     this.ticketTypes,
//     this.ticketRates,
//     this.ticketQuantity,
//     this.ticketTotals,
//     this.grandTotalAmount,
//     this.qrCodeData,
//     this.displaySign,
//   });
//
//   factory TicketData.fromJson(Map<String, dynamic> json) {
//     return TicketData(
//       governmentNameEnglish: json['governmentNameEnglish'],
//       departmentNameEnglish: json['departmentNameEnglish'],
//       museumNameEnglish: json['museumNameEnglish'],
//       governmentNameMalayalam: json['governmentNameMalayalam'],
//       departmentNameMalayalam: json['departmentNameMalayalam'],
//       museumNameMalayalam: json['museumNameMalayalam'],
//       currentDate: json['currentDate'],
//       ticketNumber: json['ticketNumber'],
//       ticketIssuedOn: json['ticketIssuedOn'],
//       ticketTypes: (json['ticketTypes'] as List?)?.map((e) => e.toString()).toList(),
//       ticketRates: (json['ticketRates'] as List?)?.map((e) => int.tryParse(e.toString()) ?? 0).toList(),
//       ticketQuantity: (json['ticketQuantity'] as List?)?.map((e) => int.tryParse(e.toString()) ?? 0).toList(),
//       ticketTotals: (json['ticketTotals'] as List?)?.map((e) => int.tryParse(e.toString()) ?? 0).toList(),
//       grandTotalAmount: json['grandTotalAmount'] is int
//           ? json['grandTotalAmount']
//           : int.tryParse(json['grandTotalAmount']?.toString() ?? "0"),
//       qrCodeData: json['qr_code_data'] ?? json['qrCodeData'],
//       displaySign: json['displaySign'],
//     );
//   }
// }
