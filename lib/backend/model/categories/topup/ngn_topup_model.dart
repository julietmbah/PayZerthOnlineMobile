// class TopupNgnInfoModel {
//   Message? message;
//   Data? data;

//   TopupNgnInfoModel({this.message, this.data});

//   TopupNgnInfoModel.fromJson(Map<String, dynamic> json) {
//     message =
//         json['message'] != null ? Message.fromJson(json['message']) : null;
//     data = json['data'] != null ? Data.fromJson(json['data']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     if (message != null) {
//       data['message'] = message?.toJson();
//     }
//     if (this.data != null) {
//       data['data'] = this.data?.toJson();
//     }
//     return data;
//   }
// }

// class Message {
//   List<String>? success;

//   Message({this.success});

//   Message.fromJson(Map<String, dynamic> json) {
//     success = json['success'].cast<String>();
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['success'] = success;
//     return data;
//   }
// }

// class Data {
//   String? pageTitle;
//   List<BillType>? billType;
//   BillPayCharge? billPayCharge;

//   Data({this.pageTitle, this.billType, this.billPayCharge});

//   Data.fromJson(Map<String, dynamic> json) {
//     pageTitle = json['page_title'];
//     if (json['billType'] != null) {
//       billType = <BillType>[];
//       json['billType'].forEach((v) {
//         billType?.add(BillType.fromJson(v));
//       });
//     }
//     billPayCharge = json['billPayCharge'] != null
//         ? BillPayCharge.fromJson(json['billPayCharge'])
//         : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['page_title'] = pageTitle;
//     if (billType != null) {
//       data['billType'] = billType?.map((v) => v.toJson()).toList();
//     }
//     if (billPayCharge != null) {
//       data['billPayCharge'] = billPayCharge?.toJson();
//     }
//     return data;
//   }
// }

// class BillType {
//   String? sId;
//   String? name;
//   String? identifier;
//   String? service;
//   String? vendor;
//   bool? isFixedAmount;
//   String? description;
//   String? logoUrl;
//   String? createdAt;
//   String? updatedAt;
//   int? iV;

//   BillType(
//       {this.sId,
//       this.name,
//       this.identifier,
//       this.service,
//       this.vendor,
//       this.isFixedAmount,
//       this.description,
//       this.logoUrl,
//       this.createdAt,
//       this.updatedAt,
//       this.iV});

//   BillType.fromJson(Map<String, dynamic> json) {
//     sId = json['_id'];
//     name = json['name'];
//     identifier = json['identifier'];
//     service = json['service'];
//     vendor = json['vendor'];
//     isFixedAmount = json['isFixedAmount'];
//     description = json['description'];
//     logoUrl = json['logoUrl'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     iV = json['__v'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['_id'] = sId;
//     data['name'] = name;
//     data['identifier'] = identifier;
//     data['service'] = service;
//     data['vendor'] = vendor;
//     data['isFixedAmount'] = isFixedAmount;
//     data['description'] = description;
//     data['logoUrl'] = logoUrl;
//     data['createdAt'] = createdAt;
//     data['updatedAt'] = updatedAt;
//     data['__v'] = iV;
//     return data;
//   }
// }

// class BillPayCharge {
//   int? id;
//   int? adminId;
//   String? slug;
//   String? title;
//   String? fixedCharge;
//   String? percentCharge;
//   String? minLimit;
//   String? maxLimit;
//   String? monthlyLimit;
//   String? dailyLimit;
//   int? status;
//   String? createdAt;
//   String? updatedAt;
//   String? agentFixedCommissions;
//   String? agentPercentCommissions;
//   bool? agentProfit;

//   BillPayCharge({
//     this.id,
//     this.adminId,
//     this.slug,
//     this.title,
//     this.fixedCharge,
//     this.percentCharge,
//     this.minLimit,
//     this.maxLimit,
//     this.monthlyLimit,
//     this.dailyLimit,
//     this.status,
//     this.createdAt,
//     this.updatedAt,
//     this.agentFixedCommissions,
//     this.agentPercentCommissions,
//     this.agentProfit,
//   });

//   BillPayCharge.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     adminId = json['admin_id'];
//     slug = json['slug'];
//     title = json['title'];
//     fixedCharge = json['fixed_charge'];
//     percentCharge = json['percent_charge'];
//     minLimit = json['min_limit'];
//     maxLimit = json['max_limit'];
//     monthlyLimit = json['monthly_limit'];
//     dailyLimit = json['daily_limit'];
//     status = json['status'];
//     createdAt = json['created_at'];
//     updatedAt = json['updated_at'];
//     agentFixedCommissions = json['agent_fixed_commissions'];
//     agentPercentCommissions = json['agent_percent_commissions'];
//     agentProfit = json['agent_profit'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['admin_id'] = adminId;
//     data['slug'] = slug;
//     data['title'] = title;
//     data['fixed_charge'] = fixedCharge;
//     data['percent_charge'] = percentCharge;
//     data['min_limit'] = minLimit;
//     data['max_limit'] = maxLimit;
//     data['monthly_limit'] = monthlyLimit;
//     data['daily_limit'] = dailyLimit;
//     data['status'] = status;
//     data['created_at'] = createdAt;
//     data['updated_at'] = updatedAt;
//     data['agent_fixed_commissions'] = agentFixedCommissions;
//     data['agent_percent_commissions'] = agentPercentCommissions;
//     data['agent_profit'] = agentProfit;
//     return data;
//   }
// }




class TopupNgnInfoModel {
  Message? message;
  Data? data;

  TopupNgnInfoModel({this.message, this.data});

  TopupNgnInfoModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] != null ? Message.fromJson(json['message']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Message {
  List<String>? success;

  Message({this.success});

  Message.fromJson(Map<String, dynamic> json) {
    success = json['success']?.cast<String>();
  }
}

class Data {
  String? pageTitle;
  Map<String, dynamic>? billType; // Changed from List<BillType> to Map
  List<SenderWallet>? senderWallets;
  List<dynamic>? transactions;
  BillPayCharge? billPayCharge;

  Data({
    this.pageTitle,
    this.billType,
    this.senderWallets,
    this.transactions,
    this.billPayCharge,
  });

  Data.fromJson(Map<String, dynamic> json) {
    pageTitle = json['page_title'];
    billType = json['billType'] is Map ? json['billType'] : null;
    
    if (json['sender_wallets'] != null) {
      senderWallets = <SenderWallet>[];
      json['sender_wallets'].forEach((v) {
        senderWallets!.add(SenderWallet.fromJson(v));
      });
    }
    
    transactions = json['transactions'];
    
    billPayCharge = json['billPayCharge'] != null 
        ? BillPayCharge.fromJson(json['billPayCharge'])
        : null;
  }
}

class SenderWallet {
  int? id;
  String? name;
  String? code;
  String? symbol;
  String? type;
  String? flag;
  String? country;

  SenderWallet({
    this.id,
    this.name,
    this.code,
    this.symbol,
    this.type,
    this.flag,
    this.country,
  });

  factory SenderWallet.fromJson(Map<String, dynamic> json) {
    return SenderWallet(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      symbol: json['symbol'],
      type: json['type'],
      flag: json['flag'],
      country: json['country'],
    );
  }
}

class BillPayCharge {
  int? id;
  String? slug;
  String? title;
  String? fixedCharge;
  String? percentCharge;
  String? minLimit;
  String? maxLimit;

  BillPayCharge({
    this.id,
    this.slug,
    this.title,
    this.fixedCharge,
    this.percentCharge,
    this.minLimit,
    this.maxLimit,
  });

  factory BillPayCharge.fromJson(Map<String, dynamic> json) {
    return BillPayCharge(
      id: json['id'],
      slug: json['slug'],
      title: json['title'],
      fixedCharge: json['fixed_charge'],
      percentCharge: json['percent_charge'],
      minLimit: json['min_limit'],
      maxLimit: json['max_limit'],
    );
  }
}