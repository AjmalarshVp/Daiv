class MyDonationModel {
  List<Donations>? content;
  Pageable? pageable;
  bool? last;
  int? totalElements;
  int? totalPages;
  bool? first;
  int? size;
  int? number;
  Sort? sort;
  int? numberOfElements;
  bool? empty;

  MyDonationModel(
      {this.content,
        this.pageable,
        this.last,
        this.totalElements,
        this.totalPages,
        this.first,
        this.size,
        this.number,
        this.sort,
        this.numberOfElements,
        this.empty});

  MyDonationModel.fromJson(Map<String, dynamic> json) {
    if (json['content'] != null) {
      content = <Donations>[];
      json['content'].forEach((v) {
        content!.add(new Donations.fromJson(v));
      });
    }
    pageable = json['pageable'] != null
        ? new Pageable.fromJson(json['pageable'])
        : null;
    last = json['last'];
    totalElements = json['totalElements'];
    totalPages = json['totalPages'];
    first = json['first'];
    size = json['size'];
    number = json['number'];
    sort = json['sort'] != null ? new Sort.fromJson(json['sort']) : null;
    numberOfElements = json['numberOfElements'];
    empty = json['empty'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.content != null) {
      data['content'] = this.content!.map((v) => v.toJson()).toList();
    }
    if (this.pageable != null) {
      data['pageable'] = this.pageable!.toJson();
    }
    data['last'] = this.last;
    data['totalElements'] = this.totalElements;
    data['totalPages'] = this.totalPages;
    data['first'] = this.first;
    data['size'] = this.size;
    data['number'] = this.number;
    if (this.sort != null) {
      data['sort'] = this.sort!.toJson();
    }
    data['numberOfElements'] = this.numberOfElements;
    data['empty'] = this.empty;
    return data;
  }
}

class Donations {
  int? userDonationId;
  int? donationId;
  int? templeId;
  String? templeName;
  String? donationName;
  String? templePhoto;
  String? donationDate;
  int? amount;
  DonationCertificateData? donationCertificateData;

  Donations(
      {this.userDonationId,
        this.donationId,
        this.templeId,
        this.templeName,
        this.donationName,
        this.templePhoto,
        this.donationDate,
        this.amount,
        this.donationCertificateData});

  Donations.fromJson(Map<String, dynamic> json) {
    userDonationId = json['userDonationId'];
    donationId = json['donationId'];
    templeId = json['templeId'];
    templeName = json['templeName'];
    donationName = json['donationName'];
    templePhoto = json['templePhoto'];
    donationDate = json['donationDate'];
    amount = json['amount'];
    donationCertificateData = json['donationCertificateData'] != null
        ? new DonationCertificateData.fromJson(json['donationCertificateData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userDonationId'] = this.userDonationId;
    data['donationId'] = this.donationId;
    data['templeId'] = this.templeId;
    data['templeName'] = this.templeName;
    data['donationName'] = this.donationName;
    data['templePhoto'] = this.templePhoto;
    data['donationDate'] = this.donationDate;
    data['amount'] = this.amount;
    if (this.donationCertificateData != null) {
      data['donationCertificateData'] = this.donationCertificateData!.toJson();
    }
    return data;
  }
}

class DonationCertificateData {
  int? donationId;
  int? userDonationId;
  String? donationCampaignName;
  int? amount;
  int? templeId;
  String? templeName;
  String? templeAddress;
  String? templeCity;
  String? templeState;
  String? templeCountry;
  String? templePincode;
  int? userId;
  String? donorName;
  String? donorPhoneNumber;
  String? donorEmail;

  DonationCertificateData(
      {this.donationId,
        this.userDonationId,
        this.donationCampaignName,
        this.amount,
        this.templeId,
        this.templeName,
        this.templeAddress,
        this.templeCity,
        this.templeState,
        this.templeCountry,
        this.templePincode,
        this.userId,
        this.donorName,
        this.donorPhoneNumber,
        this.donorEmail});

  DonationCertificateData.fromJson(Map<String, dynamic> json) {
    donationId = json['donationId'];
    userDonationId = json['userDonationId'];
    donationCampaignName = json['donationCampaignName'];
    amount = json['amount'];
    templeId = json['templeId'];
    templeName = json['templeName'];
    templeAddress = json['templeAddress'];
    templeCity = json['templeCity'];
    templeState = json['templeState'];
    templeCountry = json['templeCountry'];
    templePincode = json['templePincode'];
    userId = json['userId'];
    donorName = json['donorName'];
    donorPhoneNumber = json['donorPhoneNumber'];
    donorEmail = json['donorEmail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['donationId'] = this.donationId;
    data['userDonationId'] = this.userDonationId;
    data['donationCampaignName'] = this.donationCampaignName;
    data['amount'] = this.amount;
    data['templeId'] = this.templeId;
    data['templeName'] = this.templeName;
    data['templeAddress'] = this.templeAddress;
    data['templeCity'] = this.templeCity;
    data['templeState'] = this.templeState;
    data['templeCountry'] = this.templeCountry;
    data['templePincode'] = this.templePincode;
    data['userId'] = this.userId;
    data['donorName'] = this.donorName;
    data['donorPhoneNumber'] = this.donorPhoneNumber;
    data['donorEmail'] = this.donorEmail;
    return data;
  }
}

class Pageable {
  int? pageNumber;
  int? pageSize;
  Sort? sort;
  int? offset;
  bool? paged;
  bool? unpaged;

  Pageable(
      {this.pageNumber,
        this.pageSize,
        this.sort,
        this.offset,
        this.paged,
        this.unpaged});

  Pageable.fromJson(Map<String, dynamic> json) {
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
    sort = json['sort'] != null ? new Sort.fromJson(json['sort']) : null;
    offset = json['offset'];
    paged = json['paged'];
    unpaged = json['unpaged'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['pageNumber'] = this.pageNumber;
    data['pageSize'] = this.pageSize;
    if (this.sort != null) {
      data['sort'] = this.sort!.toJson();
    }
    data['offset'] = this.offset;
    data['paged'] = this.paged;
    data['unpaged'] = this.unpaged;
    return data;
  }
}

class Sort {
  bool? empty;
  bool? sorted;
  bool? unsorted;

  Sort({this.empty, this.sorted, this.unsorted});

  Sort.fromJson(Map<String, dynamic> json) {
    empty = json['empty'];
    sorted = json['sorted'];
    unsorted = json['unsorted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['empty'] = this.empty;
    data['sorted'] = this.sorted;
    data['unsorted'] = this.unsorted;
    return data;
  }
}
