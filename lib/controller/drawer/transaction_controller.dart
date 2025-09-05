import '../../backend/model/common/common_success_model.dart';
import '../../backend/model/transaction_log/transaction_log_model.dart';
import '../../backend/services/api_services.dart';
import '../../backend/utils/logger.dart';
import '../../routes/routes.dart';
import '../../utils/basic_screen_imports.dart';
import '../../widgets/others/congratulation_widget.dart';

final log = logger(TransactionController);

class TransactionController extends GetxController {
  RxList<TextEditingController> inputFieldControllers =
      <TextEditingController>[].obs;
  final isLoading = true.obs;

  final transactioData = TransactionLogModel().obs;

  // NEW: Add these properties for search functionality
  var searchQuery = ''.obs;

  // Filtered lists for each transaction type
  var filteredAddMoney = <AddMoney>[].obs;
  var filteredCheckOut = <Checkout>[].obs;
  var filteredWithdraw = <MoneyOut>[].obs;
  var filteredSendMoney = <SendMoney>[].obs;
  var filteredExchangeMoney = <ExchangeMoney>[].obs;
  var filteredVirtualAccount = <CreateVirtualAccount>[].obs;
  var filteredMoneyIn = <MoneyIn>[].obs;
  var filteredBankTransfer = <BankTransfer>[].obs;
  var filteredBillPay = <BillPay>[].obs;
  var filteredMobileTopUp = <MobileTopUp>[].obs;
  var filteredMobileData = <MobileData>[].obs;
  var filteredVirtualCard = <VirtualCard>[].obs;
  var filteredRemittance = <Remittance>[].obs;
  var filteredMerchantPayment = <MerchantPayment>[].obs;
  var filteredMakePayment = <MakePayment>[].obs;
  var filteredAgentMoneyOut = <AgentMoneyOut>[].obs;
  var filteredPayLink = <PayPayLink>[].obs;
  var filteredPayUserPayLink = <PayUserPayLink>[].obs;
  var filteredAddSubBalance = <AddSubBalance>[].obs;

  @override
  void onInit() {
    super.onInit();
    getTransactionData();
    // Listen to search query changes to trigger filtering
    searchQuery.listen((_) => _filterAllTransactions());
  }

  // Method to be called by the search bar's listener
  void onSearch(String query) {
    searchQuery.value = query;
  }

  // --------------------------- Api function ----------------------------------
  Future<void> getTransactionData() async {
    inputFieldControllers.clear(); // This is used in tatumConfirmProcess, but it's not clear where it's populated.
    isLoading.value = true;

    try {
      final value = await ApiServices.getTransactionLogAPi();
      if (value != null) {
        transactioData.value = value;
        // Initialize and filter lists after fetching data
        _filterAllTransactions();
      }
    } catch (onError, stackTrace) {
      log.e("Error in getTransactionData: $onError\n$stackTrace");
    } finally {
      isLoading.value = false;
    }
  }

  void _filterAllTransactions() {
    final query = searchQuery.value.toLowerCase();
    final original = transactioData.value.data?.transactions;

    if (original == null) return;

    // Helper to filter a list or return the original if the query is empty
    List<T> filter<T>(List<T>? originalList, bool Function(T) test) {
      if (query.isEmpty) return originalList ?? [];
      return originalList?.where(test).toList() ?? [];
    }

    // A generic test function for common fields like trx and requestAmount
    bool defaultTest(String? trx, String? amount) {
      return (trx ?? '').toLowerCase().contains(query) ||
          (amount ?? '').toLowerCase().contains(query);
    }

    // Apply filters to all transaction types
    filteredAddMoney.value =
        filter(original.addMoney, (t) => defaultTest(t.trx, t.requestAmount));
    filteredCheckOut.value = filter(
        original.checkout, (t) => defaultTest(t.trx, t.requestAmount));
    filteredWithdraw.value =
        filter(original.moneyOut, (t) => defaultTest(t.trx, t.requestAmount));
    filteredSendMoney.value = filter(
        original.sendMoney, (t) => defaultTest(t.trx, t.requestAmount));
    filteredExchangeMoney.value = filter(
        original.exchangeMoney, (t) => defaultTest(t.trx, t.requestAmount));
    filteredVirtualAccount.value = filter(original.createVirtualAccount,
        (t) => defaultTest(t.trx, t.requestAmount));
    filteredMoneyIn.value =
        filter(original.moneyIn, (t) => defaultTest(t.trx, t.requestAmount));
    filteredBankTransfer.value = filter(
        original.bankTransfer, (t) => defaultTest(t.trx, t.requestAmount));
    filteredBillPay.value =
        filter(original.billPay, (t) => defaultTest(t.trx, t.requestAmount));
    filteredMobileTopUp.value = filter(
        original.mobileTopUp, (t) => defaultTest(t.trx, t.requestAmount));
    filteredMobileData.value = filter(
        original.mobileData, (t) => defaultTest(t.trx, t.requestAmount));
    filteredVirtualCard.value = filter(
        original.virtualCard, (t) => defaultTest(t.trx, t.requestAmount));
    filteredRemittance.value = filter(
        original.remittance, (t) => defaultTest(t.trx, t.requestAmount));
    filteredMerchantPayment.value = filter(original.merchantPayment,
        (t) => defaultTest(t.trx, t.requestAmount));
    filteredMakePayment.value = filter(
        original.makePayment, (t) => defaultTest(t.trx, t.requestAmount));
    filteredAgentMoneyOut.value = filter(
        original.agentMoneyOut, (t) => defaultTest(t.trx, t.requestAmount));
    filteredPayLink.value =
        filter(original.payLink, (t) => defaultTest(t.trx, t.requestAmount));
    filteredPayUserPayLink.value = filter(
        original.payUserPayLink, (t) => defaultTest(t.trx, t.requestAmount));
    filteredAddSubBalance.value = filter(
        original.addSubBalance, (t) => defaultTest(t.trx, t.requestAmount));
  }

  final _isTatumConfirmLoading = false.obs;
  bool get isTatumConfirmLoading => _isTatumConfirmLoading.value;

  // Made nullable to avoid LateInitializationError
  CommonSuccessModel? _addMoneyConfirm;
  CommonSuccessModel? get addMoneyConfirm => _addMoneyConfirm;

  // Profile TatumConfirm process with image
  Future<CommonSuccessModel?> tatumConfirmProcess(
      BuildContext context, AddMoney transaction) async {
    _isTatumConfirmLoading.value = true;
    _addMoneyConfirm = null; // Reset on new attempt

    try {
      Map<String, String> inputBody = {};

      final data = transaction.dynamicInputs;

      if (data != null) {
        if (inputFieldControllers.length < data.length) {
          log.e("Mismatch between dynamic inputs and input controllers.");
          return null;
        }
        for (int i = 0; i < data.length; i += 1) {
          if (data[i].type != 'file' && inputFieldControllers.length > i) {
            inputBody[data[i].name] = inputFieldControllers[i].text;
          }
        }
      }

      final value = await ApiServices.tatumConfirmApiProcess(
        body: inputBody,
        url: transaction.confirmUrl ?? '',
        // url: url,
      );

      if (value != null) {
        _addMoneyConfirm = value;
        StatusScreen.show(
          context: context,
          subTitle: Strings.yourMoneyAddedSucces.tr,
          onPressed: () {
            Get.offAllNamed(Routes.bottomNavBarScreen);
          },
        );
        return _addMoneyConfirm;
      }
      return null;
    } catch (onError, stackTrace) {
      log.e("Error in tatumConfirmProcess: $onError\n$stackTrace");
      return null; // Explicitly return null on error
    } finally {
      _isTatumConfirmLoading.value = false;
    }
  }


}
