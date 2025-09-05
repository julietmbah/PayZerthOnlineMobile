import 'dart:convert';

class TransactionLogModel {
  Message? message;
  Data? data;

  TransactionLogModel({this.message, this.data});

  TransactionLogModel.fromJson(Map<String, dynamic> json) {
    message =
    json['message'] != null ? Message.fromJson(json['message']) : null;
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (message != null) {
      data['message'] = message!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Message {
  List<String>? success;

  Message({this.success});

  Message.fromJson(Map<String, dynamic> json) {
    success = json['success'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    return data;
  }
}

class Data {
  TransactionTypes? transactionTypes;
  Transactions? transactions;

  Data({this.transactionTypes, this.transactions});

  Data.fromJson(Map<String, dynamic> json) {
    transactionTypes = json['transaction_types'] != null
        ? TransactionTypes.fromJson(json['transaction_types'])
        : null;
    transactions = json['transactions'] != null
        ? Transactions.fromJson(json['transactions'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (transactionTypes != null) {
      data['transaction_types'] = transactionTypes!.toJson();
    }
    if (transactions != null) {
      data['transactions'] = transactions!.toJson();
    }
    return data;
  }
}

class TransactionTypes {
  String? addMoney;
  String? moneyOut;
  String? transferMoney;
  String? exchangeMoney;
  String? moneyIn;
  String? agentMoneyOut;
  String? requestMoney;
  String? payLink;
  String? payUserPayLink;
  String? billPay;
  String? mobileTopUp;
  String? virtualCard;
  String? remittance;
  String? merchantPayment;
  String? makePayment;
  String? giftCards;
  String? addSubBalance;
  String? createVirtualAccount;
  String? bankTransfer;
  String? tvBundle;
  String? mobileData;
  String? checkout;
  String? subAccountTopUp;
  String? subAccountTransfer;
  String? subAccountWithdraw;

  TransactionTypes(
      {this.addMoney,
        this.moneyOut,
        this.transferMoney,
        this.exchangeMoney,
        this.moneyIn,
        this.agentMoneyOut,
        this.requestMoney,
        this.payLink,
        this.payUserPayLink,
        this.billPay,
        this.mobileTopUp,
        this.virtualCard,
        this.remittance,
        this.merchantPayment,
        this.makePayment,
        this.giftCards,
        this.addSubBalance,
        this.createVirtualAccount,
        this.bankTransfer,
        this.tvBundle,
        this.mobileData,
        this.checkout,
        this.subAccountTopUp,
        this.subAccountTransfer,
        this.subAccountWithdraw});

  TransactionTypes.fromJson(Map<String, dynamic> json) {
    addMoney = json['add_money'];
    moneyOut = json['money_out'];
    transferMoney = json['transfer_money'];
    exchangeMoney = json['exchange_money'];
    moneyIn = json['money_in'];
    agentMoneyOut = json['agent_money_out'];
    requestMoney = json['request_money'];
    payLink = json['pay_link'];
    payUserPayLink = json['pay_user_pay_link'];
    billPay = json['bill_pay'];
    mobileTopUp = json['mobile_top_up'];
    virtualCard = json['virtual_card'];
    remittance = json['remittance'];
    merchantPayment = json['merchant-payment'];
    makePayment = json['make_payment'];
    giftCards = json['gift_cards'];
    addSubBalance = json['add_sub_balance'];
    createVirtualAccount = json['create_virtual_account'];
    bankTransfer = json['bank_transfer'];
    tvBundle = json['tv_bundle'];
    mobileData = json['mobile_data'];
    checkout = json['checkout'];
    subAccountTopUp = json['subAccountTopUp'];
    subAccountTransfer = json['subAccountTransfer'];
    subAccountWithdraw = json['subAccountWithdraw'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['add_money'] = addMoney;
    data['money_out'] = moneyOut;
    data['transfer_money'] = transferMoney;
    data['exchange_money'] = exchangeMoney;
    data['money_in'] = moneyIn;
    data['agent_money_out'] = agentMoneyOut;
    data['request_money'] = requestMoney;
    data['pay_link'] = payLink;
    data['pay_user_pay_link'] = payUserPayLink;
    data['bill_pay'] = billPay;
    data['mobile_top_up'] = mobileTopUp;
    data['virtual_card'] = virtualCard;
    data['remittance'] = remittance;
    data['merchant-payment'] = merchantPayment;
    data['make_payment'] = makePayment;
    data['gift_cards'] = giftCards;
    data['add_sub_balance'] = addSubBalance;
    data['create_virtual_account'] = createVirtualAccount;
    data['bank_transfer'] = bankTransfer;
    data['tv_bundle'] = tvBundle;
    data['mobile_data'] = mobileData;
    data['checkout'] = checkout;
    data['subAccountTopUp'] = subAccountTopUp;
    data['subAccountTransfer'] = subAccountTransfer;
    data['subAccountWithdraw'] = subAccountWithdraw;
    return data;
  }
}

class Transactions {
  List<MobileData>? mobileData;
  List<BillPay>? billPay;
  List<MobileTopUp>? mobileTopUp;
  List<AddMoney>? addMoney;
  List<MoneyOut>? moneyOut;
  List<AgentMoneyOut>? agentMoneyOut;
  List<SendMoney>? sendMoney;
  List<VirtualCard>? virtualCard;
  List<Remittance>? remittance;
  List<MerchantPayment>? merchantPayment;
  List<MakePayment>? makePayment;
  List<AddSubBalance>? addSubBalance;
  List<PayPayLink>? payLink;
  List<PayUserPayLink>? payUserPayLink;
  List<ExchangeMoney>? exchangeMoney;
  List<CreateVirtualAccount>? createVirtualAccount;
  List<BankTransfer>? bankTransfer;
  List<TVBundle>? tvBundle;
  List<MoneyIn>? moneyIn;
  List<RequestMoney>? requestMoney;
  List<GiftCards>? giftCards;
  List<Checkout>? checkout;
  List<SubAccountTopUp>? subAccountTopUp;
  List<SubAccountTransfer>? subAccountTransfer;
  List<SubAccountWithdraw>? subAccountWithdraw;

  Transactions(
      {this.mobileData,
        this.billPay,
        this.mobileTopUp,
        this.addMoney,
        this.moneyOut,
        this.sendMoney,
        this.exchangeMoney,
        this.moneyIn,
        this.agentMoneyOut,
        this.requestMoney,
        this.virtualCard,
        this.payLink,
        this.payUserPayLink,
        this.remittance,
        this.merchantPayment,
        this.makePayment,
        this.giftCards,
        this.addSubBalance,
        this.createVirtualAccount,
        this.bankTransfer,
        this.tvBundle,
        this.checkout,
        this.subAccountTopUp,
        this.subAccountTransfer,
        this.subAccountWithdraw});

  Transactions.fromJson(Map<String, dynamic> json) {
    if (json['mobile_data'] != null) {
      mobileData = <MobileData>[];
      json['mobile_data'].forEach((v) {
        mobileData!.add(MobileData.fromJson(v));
      });
    }
    if (json['bill_pay'] != null) {
      billPay = <BillPay>[];
      json['bill_pay'].forEach((v) {
        billPay!.add(BillPay.fromJson(v));
      });
    }
    if (json['mobile_top_up'] != null) {
      mobileTopUp = <MobileTopUp>[];
      json['mobile_top_up'].forEach((v) {
        mobileTopUp!.add(MobileTopUp.fromJson(v));
      });
    }
    if (json['add_money'] != null) {
      addMoney = <AddMoney>[];
      json['add_money'].forEach((v) {
        addMoney!.add(AddMoney.fromJson(v));
      });
    }
    if (json['money_out'] != null) {
      moneyOut = <MoneyOut>[];
      json['money_out'].forEach((v) {
        moneyOut!.add(MoneyOut.fromJson(v));
      });
    }
    if (json['send_money'] != null) {
      sendMoney = <SendMoney>[];
      json['send_money'].forEach((v) {
        sendMoney!.add(SendMoney.fromJson(v));
      });
    }
    if (json['exchange_money'] != null) {
      exchangeMoney = <ExchangeMoney>[];
      json['exchange_money'].forEach((v) {
        exchangeMoney!.add(ExchangeMoney.fromJson(v));
      });
    }
    if (json['money_in'] != null) {
      moneyIn = <MoneyIn>[];
      json['money_in'].forEach((v) {
        moneyIn!.add(MoneyIn.fromJson(v));
      });
    }
    if (json['agent_money_out'] != null) {
      agentMoneyOut = <AgentMoneyOut>[];
      json['agent_money_out'].forEach((v) {
        agentMoneyOut!.add(AgentMoneyOut.fromJson(v));
      });
    }
    if (json['request_money'] != null) {
      requestMoney = <RequestMoney>[];
      json['request_money'].forEach((v) {
        requestMoney!.add(RequestMoney.fromJson(v));
      });
    }
    if (json['virtual_card'] != null) {
      virtualCard = <VirtualCard>[];
      json['virtual_card'].forEach((v) {
        virtualCard!.add(VirtualCard.fromJson(v));
      });
    }
    if (json['pay_link'] != null) {
      payLink = <PayPayLink>[];
      json['pay_link'].forEach((v) {
        payLink!.add(PayPayLink.fromJson(v));
      });
    }
    if (json['pay_user_pay_link'] != null) {
      payUserPayLink = <PayUserPayLink>[];
      json['pay_user_pay_link'].forEach((v) {
        payUserPayLink!.add(PayUserPayLink.fromJson(v));
      });
    }
    if (json['remittance'] != null) {
      remittance = <Remittance>[];
      json['remittance'].forEach((v) {
        remittance!.add(Remittance.fromJson(v));
      });
    }
    if (json['merchant_payment'] != null) {
      merchantPayment = <MerchantPayment>[];
      json['merchant_payment'].forEach((v) {
        merchantPayment!.add(MerchantPayment.fromJson(v));
      });
    }
    if (json['make_payment'] != null) {
      makePayment = <MakePayment>[];
      json['make_payment'].forEach((v) {
        makePayment!.add(MakePayment.fromJson(v));
      });
    }
    if (json['gift_cards'] != null) {
      giftCards = <GiftCards>[];
      json['gift_cards'].forEach((v) {
        giftCards!.add(GiftCards.fromJson(v));
      });
    }
    if (json['add_sub_balance'] != null) {
      addSubBalance = <AddSubBalance>[];
      json['add_sub_balance'].forEach((v) {
        addSubBalance!.add(AddSubBalance.fromJson(v));
      });
    }
    if (json['create_virtual_account'] != null) {
      createVirtualAccount = <CreateVirtualAccount>[];
      json['create_virtual_account'].forEach((v) {
        createVirtualAccount!.add(CreateVirtualAccount.fromJson(v));
      });
    }
    if (json['bank_transfer'] != null) {
      bankTransfer = <BankTransfer>[];
      json['bank_transfer'].forEach((v) {
        bankTransfer!.add(BankTransfer.fromJson(v));
      });
    }
    if (json['tv_bundle'] != null) {
      tvBundle = <TVBundle>[];
      json['tv_bundle'].forEach((v) {
        tvBundle!.add(TVBundle.fromJson(v));
      });
    }
    if (json['checkout'] != null) {
      checkout = <Checkout>[];
      json['checkout'].forEach((v) {
        checkout!.add(Checkout.fromJson(v));
      });
    }
    if (json['sub_account_top_up'] != null) {
      subAccountTopUp = <SubAccountTopUp>[];
      json['sub_account_top_up'].forEach((v) {
        subAccountTopUp!.add(SubAccountTopUp.fromJson(v));
      });
    }
    if (json['sub_account_transfer'] != null) {
      subAccountTransfer = <SubAccountTransfer>[];
      json['sub_account_transfer'].forEach((v) {
        subAccountTransfer!.add(SubAccountTransfer.fromJson(v));
      });
    }
    if (json['sub_account_withdraw'] != null) {
      subAccountWithdraw = <SubAccountWithdraw>[];
      json['sub_account_withdraw'].forEach((v) {
        subAccountWithdraw!.add(SubAccountWithdraw.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (mobileData != null) {
      data['mobile_data'] = mobileData!.map((v) => v.toJson()).toList();
    }
    if (billPay != null) {
      data['bill_pay'] = billPay!.map((v) => v.toJson()).toList();
    }
    if (mobileTopUp != null) {
      data['mobile_top_up'] = mobileTopUp!.map((v) => v.toJson()).toList();
    }
    if (addMoney != null) {
      data['add_money'] = addMoney!.map((v) => v.toJson()).toList();
    }
    if (moneyOut != null) {
      data['money_out'] = moneyOut!.map((v) => v.toJson()).toList();
    }
    if (sendMoney != null) {
      data['send_money'] = sendMoney!.map((v) => v.toJson()).toList();
    }
    if (exchangeMoney != null) {
      data['exchange_money'] =
          exchangeMoney!.map((v) => v.toJson()).toList();
    }
    if (moneyIn != null) {
      data['money_in'] = moneyIn!.map((v) => v.toJson()).toList();
    }
    if (agentMoneyOut != null) {
      data['agent_money_out'] =
          agentMoneyOut!.map((v) => v.toJson()).toList();
    }
    if (requestMoney != null) {
      data['request_money'] =
          requestMoney!.map((v) => v.toJson()).toList();
    }
    if (virtualCard != null) {
      data['virtual_card'] = virtualCard!.map((v) => v.toJson()).toList();
    }
    if (payLink != null) {
      data['pay_link'] = payLink!.map((v) => v.toJson()).toList();
    }
    if (payUserPayLink != null) {
      data['pay_user_pay_link'] =
          payUserPayLink!.map((v) => v.toJson()).toList();
    }
    if (remittance != null) {
      data['remittance'] = remittance!.map((v) => v.toJson()).toList();
    }
    if (merchantPayment != null) {
      data['merchant_payment'] =
          merchantPayment!.map((v) => v.toJson()).toList();
    }
    if (makePayment != null) {
      data['make_payment'] = makePayment!.map((v) => v.toJson()).toList();
    }
    if (giftCards != null) {
      data['gift_cards'] = giftCards!.map((v) => v.toJson()).toList();
    }
    if (addSubBalance != null) {
      data['add_sub_balance'] =
          addSubBalance!.map((v) => v.toJson()).toList();
    }
    if (createVirtualAccount != null) {
      data['create_virtual_account'] =
          createVirtualAccount!.map((v) => v.toJson()).toList();
    }
    if (bankTransfer != null) {
      data['bank_transfer'] =
          bankTransfer!.map((v) => v.toJson()).toList();
    }
    if (tvBundle != null) {
      data['tv_bundle'] = tvBundle!.map((v) => v.toJson()).toList();
    }
    if (checkout != null) {
      data['checkout'] = checkout!.map((v) => v.toJson()).toList();
    }
    if (subAccountTopUp != null) {
      data['sub_account_top_up'] = subAccountTopUp!.map((v) => v.toJson()).toList();
    }
    if (subAccountTransfer != null) {
      data['sub_account_transfer'] = subAccountTransfer!.map((v) => v.toJson()).toList();
    }
    if (subAccountWithdraw != null) {
      data['sub_account_withdraw'] = subAccountWithdraw!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MoneyIn {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? transactionHeading;
  String? requestAmount;
  String? payable;
  String? exchangeRate;
  String? totalCharge;
  String? recipientReceived;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;

  MoneyIn(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.transactionHeading,
        this.requestAmount,
        this.payable,
        this.exchangeRate,
        this.totalCharge,
        this.recipientReceived,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo});

  MoneyIn.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    transactionHeading = json['transaction_heading'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    exchangeRate = json['exchange_rate'];
    totalCharge = json['total_charge'];
    recipientReceived = json['recipient_received'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['transaction_heading'] = transactionHeading;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['exchange_rate'] = exchangeRate;
    data['total_charge'] = totalCharge;
    data['recipient_received'] = recipientReceived;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class RequestMoney {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? transactionHeading;
  String? requestAmount;
  String? payable;
  String? exchangeRate;
  String? totalCharge;
  String? recipientReceived;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;

  RequestMoney(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.transactionHeading,
        this.requestAmount,
        this.payable,
        this.exchangeRate,
        this.totalCharge,
        this.recipientReceived,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo});

  RequestMoney.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    transactionHeading = json['transaction_heading'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    exchangeRate = json['exchange_rate'];
    totalCharge = json['total_charge'];
    recipientReceived = json['recipient_received'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['transaction_heading'] = transactionHeading;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['exchange_rate'] = exchangeRate;
    data['total_charge'] = totalCharge;
    data['recipient_received'] = recipientReceived;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class GiftCards {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? transactionHeading;
  String? requestAmount;
  String? payable;
  String? exchangeRate;
  String? totalCharge;
  String? recipientReceived;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;

  GiftCards(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.transactionHeading,
        this.requestAmount,
        this.payable,
        this.exchangeRate,
        this.totalCharge,
        this.recipientReceived,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo});

  GiftCards.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    transactionHeading = json['transaction_heading'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    exchangeRate = json['exchange_rate'];
    totalCharge = json['total_charge'];
    recipientReceived = json['recipient_received'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['transaction_heading'] = transactionHeading;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['exchange_rate'] = exchangeRate;
    data['total_charge'] = totalCharge;
    data['recipient_received'] = recipientReceived;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class MobileData {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? dataNetwork;
  String? receiverPhone;
  String? requestAmount;
  String? payable;
  String? totalCharge;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;

  MobileData(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.dataNetwork,
        this.receiverPhone,
        this.requestAmount,
        this.payable,
        this.totalCharge,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo});

  MobileData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    dataNetwork = json['data_network'];
    receiverPhone = json['receiver_phone'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['data_network'] = dataNetwork;
    data['receiver_phone'] = receiverPhone;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class TVBundle {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? dataNetwork;
  String? receiverPhone;
  String? requestAmount;
  String? payable;
  String? totalCharge;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;

  TVBundle(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.dataNetwork,
        this.receiverPhone,
        this.requestAmount,
        this.payable,
        this.totalCharge,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo});

  TVBundle.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    dataNetwork = json['data_network'];
    receiverPhone = json['receiver_phone'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['data_network'] = dataNetwork;
    data['receiver_phone'] = receiverPhone;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class StatusInfo {
  int? success;
  int? pending;
  int? rejected;

  StatusInfo({this.success, this.pending, this.rejected});

  StatusInfo.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    pending = json['pending'];
    rejected = json['rejected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['pending'] = pending;
    data['rejected'] = rejected;
    return data;
  }
}

class BillPay {
  int? id;
  String? trx;
  String? transactionType;
  String? requestAmount;
  String? payable;
  String? exchangeRate;
  String? billProvider;
  String? meterNumber;
  String? buyerName;
  String? buyerAddress;
  String? electricityToken;
  String? billAmount;
  String? totalCharge;
  String? currentBalance;
  String? status;
  String? dateTime;
  StatusInfo? statusInfo;
  int? statusValue;
  String? rejectionReason;

  BillPay(
      {this.id,
        this.trx,
        this.transactionType,
        this.requestAmount,
        this.payable,
        this.exchangeRate,
        this.billProvider,
        this.meterNumber,
        this.buyerName,
        this.buyerAddress,
        this.electricityToken,
        this.billAmount,
        this.totalCharge,
        this.currentBalance,
        this.status,
        this.dateTime,
        this.statusInfo,
        this.statusValue,
        this.rejectionReason});

  BillPay.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    exchangeRate = json['exchange_rate'];
    billProvider = json['bill_provider'];
    meterNumber = json['meter_number'];
    buyerName = json['buyer_name'];
    buyerAddress = json['buyer_address'];
    electricityToken = json['electricity_token'];
    billAmount = json['bill_amount'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    status = json['status'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
    statusValue = json['status_value'];
    rejectionReason = json['rejection_reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['exchange_rate'] = exchangeRate;
    data['bill_provider'] = billProvider;
    data['meter_number'] = meterNumber;
    data['buyer_name'] = buyerName;
    data['buyer_address'] = buyerAddress;
    data['electricity_token'] = electricityToken;
    data['bill_amount'] = billAmount;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    data['status_value'] = statusValue;
    data['rejection_reason'] = rejectionReason;
    return data;
  }
}

class MobileTopUp {
  int? id;
  String? trx;
  String? transactionType;
  String? requestAmount;
  String? exchangeRate;
  String? payable;
  String? willGet;
  String? topupType;
  String? mobileNumber;
  String? totalCharge;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;
  String? rejectionReason;

  MobileTopUp(
      {this.id,
        this.trx,
        this.transactionType,
        this.requestAmount,
        this.exchangeRate,
        this.payable,
        this.willGet,
        this.topupType,
        this.mobileNumber,
        this.totalCharge,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo,
        this.rejectionReason});

  MobileTopUp.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    requestAmount = json['request_amount'];
    exchangeRate = json['exchange_rate'];
    payable = json['payable'];
    willGet = json['will_get'];
    topupType = json['topup_type'];
    mobileNumber = json['mobile_number'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
    rejectionReason = json['rejection_reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['request_amount'] = requestAmount;
    data['exchange_rate'] = exchangeRate;
    data['payable'] = payable;
    data['will_get'] = willGet;
    data['topup_type'] = topupType;
    data['mobile_number'] = mobileNumber;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    data['rejection_reason'] = rejectionReason;
    return data;
  }
}

class AddMoney {
  int? id;
  String? trx;
  String? gatewayName;
  String? transactionType;
  String? requestAmount;
  String? payable;
  String? exchangeRate;
  String? totalCharge;
  String? currentBalance;
  bool? confirm;
  List<DynamicInput>? dynamicInputs;
  String? confirmUrl;
  String? status;
  String? dateTime;
  StatusInfo? statusInfo;
  String? rejectionReason;

  AddMoney(
      {this.id,
        this.trx,
        this.gatewayName,
        this.transactionType,
        this.requestAmount,
        this.payable,
        this.exchangeRate,
        this.totalCharge,
        this.currentBalance,
        this.confirm,
        this.dynamicInputs,
        this.confirmUrl,
        this.status,
        this.dateTime,
        this.statusInfo,
        this.rejectionReason});

  AddMoney.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    trx = json['trx'];
    gatewayName = json['gateway_name'];
    transactionType = json['transaction_type'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    exchangeRate = json['exchange_rate'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    confirm = json['confirm'];
    if (json['dynamic_inputs'] != null) {
      dynamicInputs = <DynamicInput>[];
      json['dynamic_inputs'].forEach((v) {
        dynamicInputs!.add(DynamicInput.fromJson(v));
      });
    }
    // The confirm_url from API can be a boolean (false) or a string (URL).
    // This safely handles both cases.
    if (json['confirm_url'] is String) {
      confirmUrl = json['confirm_url'];
    }
    status = json['status'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
    rejectionReason = json['rejection_reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['trx'] = trx;
    data['gateway_name'] = gatewayName;
    data['transaction_type'] = transactionType;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['exchange_rate'] = exchangeRate;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['confirm'] = confirm;
    if (dynamicInputs != null) {
      data['dynamic_inputs'] =
          dynamicInputs!.map((v) => v.toJson()).toList();
    }
    data['confirm_url'] = confirmUrl;
    data['status'] = status;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    data['rejection_reason'] = rejectionReason;
    return data;
  }
}

class SendMoney {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? transactionHeading;
  String? requestAmount;
  String? payable;
  String? exchangeRate;
  String? totalCharge;
  String? recipientReceived;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;

  SendMoney(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.transactionHeading,
        this.requestAmount,
        this.payable,
        this.exchangeRate,
        this.totalCharge,
        this.recipientReceived,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo});

  SendMoney.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    transactionHeading = json['transaction_heading'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    exchangeRate = json['exchange_rate'];
    totalCharge = json['total_charge'];
    recipientReceived = json['recipient_received'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['transaction_heading'] = transactionHeading;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['exchange_rate'] = exchangeRate;
    data['total_charge'] = totalCharge;
    data['recipient_received'] = recipientReceived;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class CreateVirtualAccount {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? transactionRemark;
  String? verificationType;
  bool? verified;
  String? requestAmount;
  String? payable;
  String? totalCharge;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;

  CreateVirtualAccount(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.transactionRemark,
        this.verificationType,
        this.verified,
        this.requestAmount,
        this.payable,
        this.totalCharge,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo});

  CreateVirtualAccount.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    transactionRemark = json['transaction_remark'];
    verificationType = json['verification_type'];
    verified = json['verified'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['transaction_remark'] = transactionRemark;
    data['verification_type'] = verificationType;
    data['verified'] = verified;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class BankTransfer {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? transactionRemark;
  String? receiver;
  String? receivingAccount;
  String? requestAmount;
  String? payable;
  String? totalCharge;
  String? currentBalance;
  String? status;
  int? statusValue;
  String? dateTime;
  StatusInfo? statusInfo;

  BankTransfer(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.transactionRemark,
        this.receiver,
        this.receivingAccount,
        this.requestAmount,
        this.payable,
        this.totalCharge,
        this.currentBalance,
        this.status,
        this.statusValue,
        this.dateTime,
        this.statusInfo});

  BankTransfer.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    transactionRemark = json['transaction_remark'];
    receiver = json['receiver'];
    receivingAccount = json['receiving_account'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    status = json['status'];
    statusValue = json['status_value'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['transaction_remark'] = transactionRemark;
    data['receiver'] = receiver;
    data['receiving_account'] = receivingAccount;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['status'] = status;
    data['status_value'] = statusValue;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class Checkout {
  int? id;
  String? type;
  String? trx;
  String? transactionType;
  String? transactionRemark;
  String? receivingAccount;
  String? sendingAccount;
  String? requestAmount;
  String? payable;
  String? remark;
  String? status;
  String? dateTime;
  int? statusValue;
  StatusInfo? statusInfo;

  Checkout(
      {this.id,
        this.type,
        this.trx,
        this.transactionType,
        this.transactionRemark,
        this.receivingAccount,
        this.sendingAccount,
        this.requestAmount,
        this.payable,
        this.remark,
        this.status,
        this.dateTime,
        this.statusValue,
        this.statusInfo});

  Checkout.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    type = json['type'];
    trx = json['trx'];
    transactionType = json['transaction_type'];
    transactionRemark = json['transaction_remark'];
    receivingAccount = json['receiving_account'];
    sendingAccount = json['sending_account'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    remark = json['remark'];
    status = json['status'];
    dateTime = json['date_time'];
    statusValue = json['status_value'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['type'] = type;
    data['trx'] = trx;
    data['transaction_type'] = transactionType;
    data['transaction_remark'] = transactionRemark;
    data['receiving_account'] = receivingAccount;
    data['sending_account'] = sendingAccount;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['remark'] = remark;
    data['status'] = status;
    data['date_time'] = dateTime;
    data['status_value'] = statusValue;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    return data;
  }
}

class MoneyOut {
  int id;
  String trx;
  String gatewayName;
  String gatewayCurrencyName;
  String transactionType;
  String requestAmount;
  String payable;
  String exchangeRate;
  String totalCharge;
  String currentBalance;
  String status;
  DateTime dateTime;
  StatusInfo statusInfo;
  String rejectionReason;

  MoneyOut({
    required this.id,
    required this.trx,
    required this.gatewayName,
    required this.gatewayCurrencyName,
    required this.transactionType,
    required this.requestAmount,
    required this.payable,
    required this.exchangeRate,
    required this.totalCharge,
    required this.currentBalance,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
    required this.rejectionReason,
  });

  factory MoneyOut.fromRawJson(String str) =>
      MoneyOut.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MoneyOut.fromJson(Map<String, dynamic> json) => MoneyOut(
        id: json["id"] ?? '',
        trx: json["trx"] ?? '',
        gatewayName: json["gateway_name"] ?? '',
        gatewayCurrencyName: json["gateway_currency_name"] ?? '',
        transactionType: json["transaction_type"] ?? '',
        requestAmount: json["request_amount"] ?? '',
        payable: json["payable"] ?? '',
        exchangeRate: json["exchange_rate"] ?? '',
        totalCharge: json["total_charge"] ?? '',
        currentBalance: json["current_balance"] ?? '',
        status: json["status"] ?? '',
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
        rejectionReason: json["rejection_reason"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "trx": trx,
        "gateway_name": gatewayName,
        "gateway_currency_name": gatewayCurrencyName,
        "transaction_type": transactionType,
        "request_amount": requestAmount,
        "payable": payable,
        "exchange_rate": exchangeRate,
        "total_charge": totalCharge,
        "current_balance": currentBalance,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
        "rejection_reason": rejectionReason,
      };
}

class AgentMoneyOut {
  int id;
  String type;
  String trx;
  String transactionType;
  String transactionHeading;
  String requestAmount;
  String totalCharge;
  String payable;
  String recipientReceived;
  String currentBalance;
  String status;
  DateTime dateTime;
  StatusInfo statusInfo;

  AgentMoneyOut({
    required this.id,
    required this.type,
    required this.trx,
    required this.transactionType,
    required this.transactionHeading,
    required this.requestAmount,
    required this.totalCharge,
    required this.payable,
    required this.recipientReceived,
    required this.currentBalance,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
  });

  factory AgentMoneyOut.fromRawJson(String str) =>
      AgentMoneyOut.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AgentMoneyOut.fromJson(Map<String, dynamic> json) => AgentMoneyOut(
        id: json["id"] ?? '',
        type: json["type"] ?? '',
        trx: json["trx"] ?? '',
        transactionType: json["transaction_type"] ?? '',
        transactionHeading: json["transaction_heading"] ?? '',
        requestAmount: json["request_amount"] ?? '',
        totalCharge: json["total_charge"] ?? '',
        payable: json["payable"] ?? '',
        recipientReceived: json["recipient_received"] ?? '',
        currentBalance: json["current_balance"] ?? '',
        status: json["status"] ?? '',
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "trx": trx,
        "transaction_type": transactionType,
        "transaction_heading": transactionHeading,
        "request_amount": requestAmount,
        "total_charge": totalCharge,
        "payable": payable,
        "recipient_received": recipientReceived,
        "current_balance": currentBalance,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
      };
}

class VirtualCard {
  int id;
  String trx;
  String transactionType;
  String requestAmount;
  String payable;
  String totalCharge;
  String cardAmount;
  String cardNumber;
  String currentBalance;
  String status;
  DateTime dateTime;
  StatusInfo statusInfo;

  VirtualCard({
    required this.id,
    required this.trx,
    required this.transactionType,
    required this.requestAmount,
    required this.payable,
    required this.totalCharge,
    required this.cardAmount,
    required this.cardNumber,
    required this.currentBalance,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
  });

  factory VirtualCard.fromRawJson(String str) =>
      VirtualCard.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory VirtualCard.fromJson(Map<String, dynamic> json) => VirtualCard(
        id: json["id"] ?? '',
        trx: json["trx"] ?? '',
        transactionType: json["transaction_type"] ?? '',
        requestAmount: json["request_amount"] ?? '',
        payable: json["payable"] ?? '',
        totalCharge: json["total_charge"] ?? '',
        cardAmount: json["card_amount"] ?? '',
        cardNumber: json["card_number"] ?? '',
        currentBalance: json["current_balance"] ?? '',
        status: json["status"] ?? '',
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "trx": trx,
        "transaction_type": transactionType,
        "request_amount": requestAmount,
        "payable": payable,
        "total_charge": totalCharge,
        "card_amount": cardAmount,
        "card_number": cardNumber,
        "current_balance": currentBalance,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
      };
}

class Remittance {
  int id;
  String type;
  String trx;
  String transactionType;
  String transactionHeading;
  String requestAmount;
  String totalCharge;
  String exchangeRate;
  String payable;
  String sendingCountry;
  String receivingCountry;
  String receipientName;
  String remittanceType;
  String remittanceTypeName;
  String receipientGet;
  String bankName;
  String currentBalance;
  String status;
  DateTime dateTime;
  StatusInfo statusInfo;
  String rejectionReason;

  Remittance({
    required this.id,
    required this.type,
    required this.trx,
    required this.transactionType,
    required this.transactionHeading,
    required this.requestAmount,
    required this.totalCharge,
    required this.exchangeRate,
    required this.payable,
    required this.sendingCountry,
    required this.receivingCountry,
    required this.receipientName,
    required this.remittanceType,
    required this.remittanceTypeName,
    required this.receipientGet,
    required this.bankName,
    required this.currentBalance,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
    required this.rejectionReason,
  });

  factory Remittance.fromRawJson(String str) =>
      Remittance.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Remittance.fromJson(Map<String, dynamic> json) => Remittance(
        id: json["id"] ?? '',
        type: json["type"] ?? '',
        trx: json["trx"] ?? '',
        transactionType: json["transaction_type"] ?? '',
        transactionHeading: json["transaction_heading"] ?? '',
        requestAmount: json["request_amount"] ?? '',
        totalCharge: json["total_charge"] ?? '',
        exchangeRate: json["exchange_rate"] ?? '',
        payable: json["payable"] ?? '',
        sendingCountry: json["sending_country"] ?? '',
        receivingCountry: json["receiving_country"] ?? '',
        receipientName: json["receipient_name"] ?? '',
        remittanceType: json["remittance_type"] ?? '',
        remittanceTypeName: json["remittance_type_name"] ?? '',
        receipientGet: json["receipient_get"] ?? '',
        bankName: json["bank_name"] ?? '',
        currentBalance: json["current_balance"] ?? '',
        status: json["status"] ?? '',
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
        rejectionReason: json["rejection_reason"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "trx": trx,
        "transaction_type": transactionType,
        "transaction_heading": transactionHeading,
        "request_amount": requestAmount,
        "total_charge": totalCharge,
        "exchange_rate": exchangeRate,
        "payable": payable,
        "sending_country": sendingCountry,
        "receiving_country": receivingCountry,
        "receipient_name": receipientName,
        "remittance_type": remittanceType,
        "remittance_type_name": remittanceTypeName,
        "receipient_get": receipientGet,
        "bank_name": bankName,
        "current_balance": currentBalance,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
        "rejection_reason": rejectionReason,
      };
}

class MakePayment {
  int id;
  String type;
  String trx;
  String transactionType;
  String transactionHeading;
  String requestAmount;
  String totalCharge;
  String payable;
  String recipientReceived;
  String currentBalance;
  String status;
  DateTime dateTime;
  StatusInfo statusInfo;

  MakePayment({
    required this.id,
    required this.type,
    required this.trx,
    required this.transactionType,
    required this.transactionHeading,
    required this.requestAmount,
    required this.totalCharge,
    required this.payable,
    required this.recipientReceived,
    required this.currentBalance,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
  });

  factory MakePayment.fromRawJson(String str) =>
      MakePayment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MakePayment.fromJson(Map<String, dynamic> json) => MakePayment(
        id: json["id"] ?? '',
        type: json["type"] ?? '',
        trx: json["trx"] ?? '',
        transactionType: json["transaction_type"] ?? '',
        transactionHeading: json["transaction_heading"] ?? '',
        requestAmount: json["request_amount"] ?? '',
        totalCharge: json["total_charge"] ?? '',
        payable: json["payable"] ?? '',
        recipientReceived: json["recipient_received"] ?? '',
        currentBalance: json["current_balance"] ?? '',
        status: json["status"] ?? '',
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "trx": trx,
        "transaction_type": transactionType,
        "transaction_heading": transactionHeading,
        "request_amount": requestAmount,
        "total_charge": totalCharge,
        "payable": payable,
        "recipient_received": recipientReceived,
        "current_balance": currentBalance,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
      };
}

class AddSubBalance {
  int id;
  String trx;
  String transactionType;
  String transactionHeading;
  String requestAmount;
  String currentBalance;
  String receiveAmount;
  dynamic deductedAmount;
  dynamic operationType;
  String exchangeRate;
  String totalCharge;
  String remark;
  String status;
  DateTime dateTime;
  StatusInfo statusInfo;

  AddSubBalance({
    required this.id,
    required this.trx,
    required this.transactionType,
    required this.transactionHeading,
    required this.requestAmount,
    required this.currentBalance,
    required this.receiveAmount,
    this.deductedAmount,
    this.operationType,
    required this.exchangeRate,
    required this.totalCharge,
    required this.remark,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
  });

  factory AddSubBalance.fromRawJson(String str) =>
      AddSubBalance.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddSubBalance.fromJson(Map<String, dynamic> json) => AddSubBalance(
        id: json["id"] ?? '',
        trx: json["trx"] ?? '',
        transactionType: json["transaction_type"] ?? '',
        transactionHeading: json["transaction_heading"] ?? '',
        requestAmount: json["request_amount"] ?? '',
        currentBalance: json["current_balance"] ?? '',
        deductedAmount: json["deducted_amount"] ?? '',
        operationType: json["operation_type"] ?? '',
        receiveAmount: json["receive_amount"] ?? '',
        exchangeRate: json["exchange_rate"] ?? '',
        totalCharge: json["total_charge"] ?? '',
        remark: json["remark"] ?? '',
        status: json["status"] ?? '',
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "trx": trx,
        "transaction_type": transactionType,
        "transaction_heading": transactionHeading,
        "request_amount": requestAmount,
        "deducted_amount": deductedAmount,
        "operation_type": operationType,
        "current_balance": currentBalance,
        "receive_amount": receiveAmount,
        "exchange_rate": exchangeRate,
        "total_charge": totalCharge,
        "remark": remark,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
      };
}

class MerchantPayment {
  int id;
  String trx;
  String transactionType;
  String transactionHeading;
  String requestAmount;
  String payable;
  String envType;
  String senderAmount;
  String recipient;
  String recipientAmount;
  String status;
  DateTime dateTime;
  StatusInfo statusInfo;
  String rejectionReason;

  MerchantPayment({
    required this.id,
    required this.trx,
    required this.transactionType,
    required this.transactionHeading,
    required this.requestAmount,
    required this.payable,
    required this.envType,
    required this.senderAmount,
    required this.recipient,
    required this.recipientAmount,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
    required this.rejectionReason,
  });

  factory MerchantPayment.fromRawJson(String str) =>
      MerchantPayment.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MerchantPayment.fromJson(Map<String, dynamic> json) =>
      MerchantPayment(
        id: json["id"] ?? '',
        trx: json["trx"] ?? '',
        transactionType: json["transaction_type"] ?? '',
        transactionHeading: json["transaction_heading"] ?? '',
        requestAmount: json["request_amount"] ?? '',
        payable: json["payable"] ?? '',
        envType: json["env_type"] ?? '',
        senderAmount: json["sender_amount"] ?? '',
        recipient: json["recipient"] ?? '',
        recipientAmount: json["recipient_amount"] ?? '',
        status: json["status"] ?? '',
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
        rejectionReason: json["rejection_reason"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "trx": trx,
        "transaction_type": transactionType,
        "transaction_heading": transactionHeading,
        "request_amount": requestAmount,
        "payable": payable,
        "env_type": envType,
        "sender_amount": senderAmount,
        "recipient": recipient,
        "recipient_amount": recipientAmount,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
        "rejection_reason": rejectionReason,
      };
}

class DynamicInput {
  String type;
  String label;
  String placeholder;
  String name;
  bool required;
  Validation validation;

  DynamicInput({
    required this.type,
    required this.label,
    required this.placeholder,
    required this.name,
    required this.required,
    required this.validation,
  });

  factory DynamicInput.fromJson(Map<String, dynamic> json) => DynamicInput(
        type: json["type"],
        label: json["label"],
        placeholder: json["placeholder"],
        name: json["name"],
        required: json["required"],
        validation: Validation.fromJson(json["validation"]),
      );

  Map<String, dynamic> toJson() => {
        "type": type,
        "label": label,
        "placeholder": placeholder,
        "name": name,
        "required": required,
        "validation": validation.toJson(),
      };
}

class Validation {
  String min;
  String max;
  bool required;

  Validation({
    required this.min,
    required this.max,
    required this.required,
  });

  factory Validation.fromJson(Map<String, dynamic> json) => Validation(
        min: json["min"],
        max: json["max"],
        required: json["required"],
      );

  Map<String, dynamic> toJson() => {
        "min": min,
        "max": max,
        "required": required,
      };
}

class PayPayLink {
  final int id;
  final String trx;
  final String title;
  final String transactionType;
  final String requestAmount;
  final String payable;
  final String exchangeRate;
  final String totalCharge;
  final String currentBalance;
  final String paymentType;
  final PaymentTypeGatewayData paymentTypeGatewayData;
  final PaymentTypeCardData paymentTypeCardData;
  final PaymentTypeWalletData paymentTypeWalletData;
  final int statusValue;
  final String status;
  final DateTime dateTime;
  final StatusInfo statusInfo;

  PayPayLink({
    required this.id,
    required this.trx,
    required this.title,
    required this.transactionType,
    required this.requestAmount,
    required this.payable,
    required this.exchangeRate,
    required this.totalCharge,
    required this.currentBalance,
    required this.paymentType,
    required this.paymentTypeGatewayData,
    required this.paymentTypeCardData,
    required this.paymentTypeWalletData,
    required this.statusValue,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
  });

  factory PayPayLink.fromJson(Map<String, dynamic> json) => PayPayLink(
        id: json["id"],
        trx: json["trx"],
        title: json["title"],
        transactionType: json["transaction_type"],
        requestAmount: json["request_amount"],
        payable: json["payable"],
        exchangeRate: json["exchange_rate"],
        totalCharge: json["total_charge"],
        currentBalance: json["current_balance"],
        paymentType: json["payment_type"],
        paymentTypeGatewayData:
            PaymentTypeGatewayData.fromJson(json["payment_type_gateway_data"]),
        paymentTypeCardData:
            PaymentTypeCardData.fromJson(json["payment_type_card_data"]),
        paymentTypeWalletData:
            PaymentTypeWalletData.fromJson(json["payment_type_wallet_data"]),
        statusValue: json["status_value"],
        status: json["status"],
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "trx": trx,
        "title": title,
        "transaction_type": transactionType,
        "request_amount": requestAmount,
        "payable": payable,
        "exchange_rate": exchangeRate,
        "total_charge": totalCharge,
        "current_balance": currentBalance,
        "payment_type": paymentType,
        "payment_type_gateway_data": paymentTypeGatewayData.toJson(),
        "payment_type_card_data": paymentTypeCardData.toJson(),
        "payment_type_wallet_data": paymentTypeWalletData.toJson(),
        "status_value": statusValue,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
      };
}

class PaymentTypeCardData {
  final String senderEmail;
  final String cardHolderName;
  final String senderCardLast4;

  PaymentTypeCardData({
    required this.senderEmail,
    required this.cardHolderName,
    required this.senderCardLast4,
  });

  factory PaymentTypeCardData.fromJson(Map<String, dynamic> json) =>
      PaymentTypeCardData(
        senderEmail: json["sender_email"],
        cardHolderName: json["card_holder_name"],
        senderCardLast4: json["sender_card_last4"],
      );

  Map<String, dynamic> toJson() => {
        "sender_email": senderEmail,
        "card_holder_name": cardHolderName,
        "sender_card_last4": senderCardLast4,
      };
}

class PaymentTypeGatewayData {
  final String paymentGateway;

  PaymentTypeGatewayData({
    required this.paymentGateway,
  });

  factory PaymentTypeGatewayData.fromJson(Map<String, dynamic> json) =>
      PaymentTypeGatewayData(
        paymentGateway: json["payment_gateway"],
      );

  Map<String, dynamic> toJson() => {
        "payment_gateway": paymentGateway,
      };
}

class PaymentTypeWalletData {
  final String senderEmail;

  PaymentTypeWalletData({
    required this.senderEmail,
  });

  factory PaymentTypeWalletData.fromJson(Map<String, dynamic> json) =>
      PaymentTypeWalletData(
        senderEmail: json["sender_email"],
      );

  Map<String, dynamic> toJson() => {
        "sender_email": senderEmail,
      };
}

class PayUserPayLink {
  final int id;
  final String trx;
  final String title;
  final String transactionType;
  final String requestAmount;
  final String payable;
  final String exchangeRate;
  final String totalCharge;
  final String currentBalance;
  final String paymentType;
  final int statusValue;
  final String status;
  final DateTime dateTime;
  final StatusInfo statusInfo;

  PayUserPayLink({
    required this.id,
    required this.trx,
    required this.title,
    required this.transactionType,
    required this.requestAmount,
    required this.payable,
    required this.exchangeRate,
    required this.totalCharge,
    required this.currentBalance,
    required this.paymentType,
    required this.statusValue,
    required this.status,
    required this.dateTime,
    required this.statusInfo,
  });

  factory PayUserPayLink.fromJson(Map<String, dynamic> json) => PayUserPayLink(
        id: json["id"],
        trx: json["trx"],
        title: json["title"],
        transactionType: json["transaction_type"],
        requestAmount: json["request_amount"],
        payable: json["payable"],
        exchangeRate: json["exchange_rate"],
        totalCharge: json["total_charge"],
        currentBalance: json["current_balance"],
        paymentType: json["payment_type"],
        statusValue: json["status_value"],
        status: json["status"],
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "trx": trx,
        "title": title,
        "transaction_type": transactionType,
        "request_amount": requestAmount,
        "payable": payable,
        "exchange_rate": exchangeRate,
        "total_charge": totalCharge,
        "current_balance": currentBalance,
        "payment_type": paymentType,
        "status_value": statusValue,
        "status": status,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
      };
}

class ExchangeMoney {
  int id;
  String type;
  String trx;
  String transactionType;
  String transactionHeading;
  String requestAmount;
  String payable;
  String exchangeRate;
  String totalCharge;
  String exchangeableAmount;
  String currentBalance;
  String status;
  int statusValue;
  DateTime dateTime;
  StatusInfo statusInfo;

  ExchangeMoney({
    required this.id,
    required this.type,
    required this.trx,
    required this.transactionType,
    required this.transactionHeading,
    required this.requestAmount,
    required this.payable,
    required this.exchangeRate,
    required this.totalCharge,
    required this.exchangeableAmount,
    required this.currentBalance,
    required this.status,
    required this.statusValue,
    required this.dateTime,
    required this.statusInfo,
  });

  factory ExchangeMoney.fromJson(Map<String, dynamic> json) => ExchangeMoney(
        id: json["id"],
        type: json["type"],
        trx: json["trx"],
        transactionType: json["transaction_type"],
        transactionHeading: json["transaction_heading"],
        requestAmount: json["request_amount"],
        payable: json["payable"],
        exchangeRate: json["exchange_rate"],
        totalCharge: json["total_charge"],
        exchangeableAmount: json["exchangeable_amount"],
        currentBalance: json["current_balance"],
        status: json["status"],
        statusValue: json["status_value"],
        dateTime: DateTime.parse(json["date_time"]),
        statusInfo: StatusInfo.fromJson(json["status_info"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "type": type,
        "trx": trx,
        "transaction_type": transactionType,
        "transaction_heading": transactionHeading,
        "request_amount": requestAmount,
        "payable": payable,
        "exchange_rate": exchangeRate,
        "total_charge": totalCharge,
        "exchangeable_amount": exchangeableAmount,
        "current_balance": currentBalance,
        "status": status,
        "status_value": statusValue,
        "date_time": dateTime.toIso8601String(),
        "status_info": statusInfo.toJson(),
      };
}

class SubAccountTopUp {
  int? id;
  String? trx;
  String? ref;
  String? gatewayName;
  String? transactionType;
  dynamic requestAmount;
  dynamic payable;
  String? totalCharge;
  dynamic currentBalance;
  bool? confirm;
  String? status;
  String? dateTime;
  StatusInfo? statusInfo;
  String? rejectionReason;

  SubAccountTopUp({
    this.id,
    this.trx,
    this.ref,
    this.gatewayName,
    this.transactionType,
    this.requestAmount,
    this.payable,
    this.totalCharge,
    this.currentBalance,
    this.confirm,
    this.status,
    this.dateTime,
    this.statusInfo,
    this.rejectionReason,
  });

  SubAccountTopUp.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    trx = json['trx'];
    ref = json['ref'];
    gatewayName = json['gateway_name'];
    transactionType = json['transaction_type'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    confirm = json['confirm'];
    status = json['status'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
    rejectionReason = json['rejection_reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['trx'] = trx;
    data['ref'] = ref;
    data['gateway_name'] = gatewayName;
    data['transaction_type'] = transactionType;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['confirm'] = confirm;
    data['status'] = status;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    data['rejection_reason'] = rejectionReason;
    return data;
  }
}

class SubAccountWithdraw {
  int? id;
  String? trx;
  String? ref;
  String? gatewayName;
  String? transactionType;
  dynamic requestAmount;
  dynamic payable;
  String? totalCharge;
  dynamic currentBalance;
  bool? confirm;
  String? status;
  String? dateTime;
  StatusInfo? statusInfo;
  String? rejectionReason;

  SubAccountWithdraw({
    this.id,
    this.trx,
    this.ref,
    this.gatewayName,
    this.transactionType,
    this.requestAmount,
    this.payable,
    this.totalCharge,
    this.currentBalance,
    this.confirm,
    this.status,
    this.dateTime,
    this.statusInfo,
    this.rejectionReason,
  });

  SubAccountWithdraw.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    trx = json['trx'];
    ref = json['ref'];
    gatewayName = json['gateway_name'];
    transactionType = json['transaction_type'];
    requestAmount = json['request_amount'];
    payable = json['payable'];
    totalCharge = json['total_charge'];
    currentBalance = json['current_balance'];
    confirm = json['confirm'];
    status = json['status'];
    dateTime = json['date_time'];
    statusInfo = json['status_info'] != null
        ? StatusInfo.fromJson(json['status_info'])
        : null;
    rejectionReason = json['rejection_reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['trx'] = trx;
    data['ref'] = ref;
    data['gateway_name'] = gatewayName;
    data['transaction_type'] = transactionType;
    data['request_amount'] = requestAmount;
    data['payable'] = payable;
    data['total_charge'] = totalCharge;
    data['current_balance'] = currentBalance;
    data['confirm'] = confirm;
    data['status'] = status;
    data['date_time'] = dateTime;
    if (statusInfo != null) {
      data['status_info'] = statusInfo!.toJson();
    }
    data['rejection_reason'] = rejectionReason;
    return data;
  }
}

class SubAccountTransfer {
  // Add fields as per your API if needed
  SubAccountTransfer();
  SubAccountTransfer.fromJson(Map<String, dynamic> json);
  Map<String, dynamic> toJson() => {};
}