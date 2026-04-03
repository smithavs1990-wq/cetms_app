import 'dart:convert';

LoginDetails loginDetailsFromJson(String str) => LoginDetails.fromJson(json.decode(str));
String loginDetailsToJson(LoginDetails data) => json.encode(data.toJson());

class LoginDetails {
  int? status;
  String? message;
  Data? data;
  LoginDetails({
    this.status,
    this.message,
    this.data,
  });

  factory LoginDetails.fromJson(Map<String, dynamic> json) => LoginDetails(
    status: json["status"],
    message: json["message"],
    data: json["data"] != null ? Data.fromJson(json["data"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  String? name;
  String? officeName;
  String? roleName;
  int? officeId;
  List<MuseumTicket>? museumTickets;
  List<States>? states;
  List<District>? districts;
  String? token;

  /// 🆕 Added fields
  ChartData? chart;
  ChartData? chartData;

  Data({
    this.name,
    this.officeName,
    this.roleName,
    this.officeId,
    this.museumTickets,
    this.states,
    this.districts,
    this.token,
    this.chart,
    this.chartData,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    name: json["name"],
    officeName: json["office_name"],
    roleName: json["role_name"],
    officeId: json["office_id"],
    museumTickets: json["museum_tickets"] != null
        ? List<MuseumTicket>.from(
        json["museum_tickets"].map((x) => MuseumTicket.fromJson(x)))
        : null,
    states: json["states"] != null
        ? List<States>.from(json["states"].map((x) => States.fromJson(x)))
        : null,
    districts: json["districts"] != null
        ? List<District>.from(json["districts"].map((x) => District.fromJson(x)))
        : null,
    token: json["token"],
    chart: json["chart"] != null ? ChartData.fromJson(json["chart"]) : null,
    chartData: json["chart_data"] != null
        ? ChartData.fromJson(json["chart_data"])
        : null,
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "office_name": officeName,
    "role_name": roleName,
    "office_id": officeId,
    "museum_tickets": museumTickets != null
        ? List<dynamic>.from(museumTickets!.map((x) => x.toJson()))
        : null,
    "states": states != null
        ? List<dynamic>.from(states!.map((x) => x.toJson()))
        : null,
    "districts": districts != null
        ? List<dynamic>.from(districts!.map((x) => x.toJson()))
        : null,
    "token": token,
    "chart": chart?.toJson(),
    "chart_data": chartData?.toJson(),
  };
}

class ChartData {
  int? ticketsSoldToday;
  int? visitorsToday;
  int? revenueToday;
  String? lastUpdatedAt;

  ChartData({
    this.ticketsSoldToday,
    this.visitorsToday,
    this.revenueToday,
    this.lastUpdatedAt,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) => ChartData(
    ticketsSoldToday: json["tickets_sold_today"],
    visitorsToday: json["visitors_today"],
    revenueToday: json["revenue_today"],
    lastUpdatedAt: json["last_updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "tickets_sold_today": ticketsSoldToday,
    "visitors_today": visitorsToday,
    "revenue_today": revenueToday,
    "last_updated_at": lastUpdatedAt,
  };
}

class District {
  dynamic districtId;
  dynamic districtName;

  District({
    required this.districtId,
    required this.districtName,
  });

  factory District.fromJson(Map<String, dynamic> json) => District(
    districtId: json["district_id"],
    districtName: json["district_name"],
  );

  Map<String, dynamic> toJson() => {
    "district_id": districtId,
    "district_name": districtName,
  };
}

class MuseumTicket {
  String? ticketType;
  String? ticketTypeCategory;
  int? ticketRate;
  int? discount;

  MuseumTicket({
    this.ticketType,
    this.ticketTypeCategory,
    this.ticketRate,
    this.discount,
  });

  factory MuseumTicket.fromJson(Map<String, dynamic> json) => MuseumTicket(
    ticketType: json["ticket_type"],
    ticketTypeCategory: json["ticket_type_category"],
    ticketRate: json["ticket_rate"],
    discount: json["discount"],
  );

  Map<String, dynamic> toJson() => {
    "ticket_type": ticketType,
    "ticket_type_category": ticketTypeCategory,
    "ticket_rate": ticketRate,
    "discount": discount,
  };
}

class States {
  int? stateId;
  String? stateName;

  States({
    this.stateId,
    this.stateName,
  });

  factory States.fromJson(Map<String, dynamic> json) => States(
    stateId: json["state_id"],
    stateName: json["state_name"],
  );

  Map<String, dynamic> toJson() => {
    "state_id": stateId,
    "state_name": stateName,
  };

  @override
  String toString() {
    return 'States(stateId: $stateId, stateName: $stateName)';
  }
}
