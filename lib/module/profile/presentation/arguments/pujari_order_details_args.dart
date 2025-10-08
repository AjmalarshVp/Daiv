class PujariOrderDetailsArgs {
  final String bannerImage;
  final String bannerDate;
  final String templeName;
  final String sevaName;
  final String endOfAdharshan;
  final SevaStatus sevaStatus;
  final List<YajamanaDetail> yajamanaDetails;
  final String contact;
  final BillingDetails billingDetails;

  PujariOrderDetailsArgs({
    required this.bannerImage,
    required this.bannerDate,
    required this.templeName,
    required this.sevaName,
    required this.endOfAdharshan,
    required this.sevaStatus,
    required this.yajamanaDetails,
    required this.contact,
    required this.billingDetails,
  });
}

// Status timeline model
class SevaStatus {
  final StatusItem sevaBooked;
  final StatusItem preparationDone;
  final StatusItem performed;

  SevaStatus({
    required this.sevaBooked,
    required this.preparationDone,
    required this.performed,
  });
}

class StatusItem {
  final String title;
  final String? date;
  final bool isCompleted;
  final bool hasVideo; // For "Watch Video" option

  StatusItem({
    required this.title,
    this.date,
    required this.isCompleted,
    this.hasVideo = false,
  });
}

// Dynamic Yajamana details model
class YajamanaDetail {
  final String label;
  final String value;

  YajamanaDetail({
    required this.label,
    required this.value,
  });
}

// Billing details model
class BillingDetails {
  final int itemTotal;
  final int tax;
  final int couponDiscount;
  final int savingUsingMudra;
  final int platformFee;
  final int totalAmount;

  BillingDetails({
    required this.itemTotal,
    required this.tax,
    required this.couponDiscount,
    required this.savingUsingMudra,
    required this.platformFee,
    required this.totalAmount,
  });
}
