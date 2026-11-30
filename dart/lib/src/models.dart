/// Response models for the URL Lookup API.

/// API Response wrapper.
class UrllookupResponse {
  final String status;
  final dynamic error;
  final UrllookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UrllookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UrllookupResponse.fromJson(Map<String, dynamic> json) => UrllookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UrllookupData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the URL Lookup API.

class UrllookupData {
  String? range;
  String? country;
  String? region;
  String? city;
  String? timezone;
  String? state;
  String? zipcode;
  List<num>? coordinates;
  String? url;
  String? domain;
  String? ip;
  String? countryName;
  String? continent;
  String? continentName;
  num? accuracyRadius;
  bool? isEU;

  UrllookupData({
    this.range,
    this.country,
    this.region,
    this.city,
    this.timezone,
    this.state,
    this.zipcode,
    this.coordinates,
    this.url,
    this.domain,
    this.ip,
    this.countryName,
    this.continent,
    this.continentName,
    this.accuracyRadius,
    this.isEU,
  });

  factory UrllookupData.fromJson(Map<String, dynamic> json) => UrllookupData(
      range: json['range'],
      country: json['country'],
      region: json['region'],
      city: json['city'],
      timezone: json['timezone'],
      state: json['state'],
      zipcode: json['zipcode'],
      coordinates: (json['coordinates'] as List?)?.cast<num>(),
      url: json['url'],
      domain: json['domain'],
      ip: json['ip'],
      countryName: json['countryName'],
      continent: json['continent'],
      continentName: json['continentName'],
      accuracyRadius: json['accuracyRadius'],
      isEU: json['isEU'],
    );
}

class UrllookupRequest {
  String url;

  UrllookupRequest({
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
    };
}
