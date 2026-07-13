class Customer {
  Customer({
    required this.id,
    required this.name,
    required this.mobile,
    required this.address,
    required this.area,
    required this.paymentMode,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
    id: json['id'] as int,
    name: json['name'] as String,
    mobile: json['mobile'] as String,
    address: json['address'] as String,
    area: json['area'] as String?,
    paymentMode: json['paymentMode'] as String,
  );

  final int id;
  final String name;
  final String mobile;
  final String address;
  final String? area;
  final String paymentMode;
}

class CustomerBalance {
  CustomerBalance({
    required this.filledDelivered,
    required this.emptyCollected,
    required this.emptyOwedByCustomer,
    required this.totalCharged,
    required this.totalPaid,
    required this.balanceDue,
  });

  factory CustomerBalance.fromJson(Map<String, dynamic> json) {
    final jars = json['jars'] as Map<String, dynamic>;
    final money = json['money'] as Map<String, dynamic>;
    return CustomerBalance(
      filledDelivered: jars['filledDelivered'] as int,
      emptyCollected: jars['emptyCollected'] as int,
      emptyOwedByCustomer: jars['emptyOwedByCustomer'] as int,
      totalCharged: (money['totalCharged'] as num).toDouble(),
      totalPaid: (money['totalPaid'] as num).toDouble(),
      balanceDue: (money['balanceDue'] as num).toDouble(),
    );
  }

  final int filledDelivered;
  final int emptyCollected;
  final int emptyOwedByCustomer;
  final double totalCharged;
  final double totalPaid;
  final double balanceDue;
}

class CustomerLedgerDay {
  CustomerLedgerDay({
    required this.date,
    required this.jarsDelivered,
    required this.jarsCollected,
    required this.amountCharged,
    required this.amountPaid,
    required this.runningBalance,
  });

  factory CustomerLedgerDay.fromJson(Map<String, dynamic> json) => CustomerLedgerDay(
    date: json['date'] as String,
    jarsDelivered: json['jarsDelivered'] as int,
    jarsCollected: json['jarsCollected'] as int,
    amountCharged: (json['amountCharged'] as num).toDouble(),
    amountPaid: (json['amountPaid'] as num).toDouble(),
    runningBalance: (json['runningBalance'] as num).toDouble(),
  );

  final String date;
  final int jarsDelivered;
  final int jarsCollected;
  final double amountCharged;
  final double amountPaid;
  final double runningBalance;
}
