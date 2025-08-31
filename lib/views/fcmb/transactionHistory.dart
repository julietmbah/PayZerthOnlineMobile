// Transaction History Screen
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:qrpay/agentlib/utils/basic_screen_imports.dart';
import 'package:qrpay/userProviders/fcmbProvider.dart';
import 'package:qrpay/views/fcmb/transactionDetails.dart';
class TransactionHistoryScreen extends StatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  _TransactionHistoryScreenState createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  DateTime? startDate;
  DateTime? endDate;
  TextEditingController minAmountController = TextEditingController();
  TextEditingController maxAmountController = TextEditingController();
  bool showFilters = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadTransactions();
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    minAmountController.dispose();
    maxAmountController.dispose();
    super.dispose();
  }

  // Theme colors based on brightness
  Color _getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1A1B23)
        : const Color(0xFFF5F7FA);
  }

  Color _getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF2A2D3A)
        : Colors.white;
  }

  Color _getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white
        : const Color(0xFF1A1B23);
  }

  Color _getSecondaryTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white.withOpacity(0.6)
        : const Color(0xFF6B7280);
  }

  Color _getInputBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1A1B23)
        : const Color(0xFFF9FAFB);
  }

  Color _getBorderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white.withOpacity(0.2)
        : const Color(0xFFE5E7EB);
  }

  void _loadTransactions() {
    final provider = context.read<AccountProvider>();
    if (provider.currentAccount != null) {
      final now = DateTime.now();
      final thirtyDaysAgo = now.subtract(const Duration(days: 30));

      provider.fetchTransactionHistory(
        provider.currentAccount!.account,
        DateFormat('yyyy-MM-dd').format(thirtyDaysAgo),
        DateFormat('yyyy-MM-dd').format(now),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _getBackgroundColor(context),
      appBar: AppBar(
        backgroundColor: _getBackgroundColor(context),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _getCardColor(context),
              borderRadius: BorderRadius.circular(12),
              boxShadow: Theme.of(context).brightness == Brightness.light
                  ? [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              Icons.arrow_back,
              color: _getTextColor(context),
            ),
          ),
        ),
        title: Text(
          'Transaction History',
          style: TextStyle(
            color: _getTextColor(context),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              setState(() {
                showFilters = !showFilters;
              });
            },
            child: Container(
              margin: const EdgeInsets.all(8),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: showFilters
                    ? const Color(0xFF00D4B4)
                    : _getCardColor(context),
                borderRadius: BorderRadius.circular(12),
                boxShadow: Theme.of(context).brightness == Brightness.light
                    ? [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                Icons.filter_list,
                color: showFilters ? Colors.white : _getTextColor(context),
              ),
            ),
          ),
        ],
      ),
      body: Consumer<AccountProvider>(
        builder: (context, provider, child) {
          return AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: Column(
                  children: [
                    if (showFilters) _buildFilters(),
                    Expanded(
                      child: provider.isLoading
                          ? const Center(
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                    Color(0xFF00D4B4)),
                              ),
                            )
                          : _getFilteredTransactions(provider.transactions).isEmpty
                              ? _buildEmptyState()
                              : _buildTransactionsList(provider),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildFilters() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _getCardColor(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: Theme.of(context).brightness == Brightness.light
            ? [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Filter Transactions',
            style: TextStyle(
              color: _getTextColor(context),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildDateSelector(
                  'Start Date',
                  startDate,
                  (date) => setState(() => startDate = date),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDateSelector(
                  'End Date',
                  endDate,
                  (date) => setState(() => endDate = date),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildAmountField('Min Amount', minAmountController),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildAmountField('Max Amount', maxAmountController),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _clearFilters,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _getInputBackgroundColor(context),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: _getBorderColor(context)),
                    ),
                    child: Text(
                      'Clear',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: _getTextColor(context),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: _applyFilters,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00D4B4), Color(0xFF007A6B)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Apply',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateSelector(
      String label, DateTime? date, Function(DateTime) onSelect) {
    return GestureDetector(
      onTap: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date ?? DateTime.now(),
          firstDate: DateTime(2020),
          lastDate: DateTime.now(),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: Theme.of(context).brightness == Brightness.dark
                    ? const ColorScheme.dark(
                        primary: Color(0xFF00D4B4),
                        surface: Color(0xFF2A2D3A),
                      )
                    : const ColorScheme.light(
                        primary: Color(0xFF00D4B4),
                        surface: Colors.white,
                      ),
              ),
              child: child!,
            );
          },
        );

        if (picked != null) {
          onSelect(picked);
        }
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _getInputBackgroundColor(context),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: date != null
                ? const Color(0xFF00D4B4)
                : _getBorderColor(context),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                color: _getSecondaryTextColor(context),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              date != null
                  ? DateFormat('MMM dd, yyyy').format(date)
                  : 'Select date',
              style: TextStyle(
                color: date != null
                    ? _getTextColor(context)
                    : _getSecondaryTextColor(context),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountField(String label, TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _getInputBackgroundColor(context),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _getBorderColor(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: _getSecondaryTextColor(context),
              fontSize: 12,
            ),
          ),
          TextField(
            controller: controller,
            style: TextStyle(color: _getTextColor(context)),
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: '0.00',
              hintStyle: TextStyle(
                color: _getSecondaryTextColor(context),
                fontSize: 14,
              ),
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }

  void _clearFilters() {
    setState(() {
      startDate = null;
      endDate = null;
      minAmountController.clear();
      maxAmountController.clear();
    });
    _loadTransactions(); // Reload all transactions
  }

  void _applyFilters() {
    final provider = context.read<AccountProvider>();
    if (provider.currentAccount != null) {
      final start =
          startDate ?? DateTime.now().subtract(const Duration(days: 30));
      final end = endDate ?? DateTime.now();

      provider.fetchDetailedTransactionHistory(
        account: provider.currentAccount!.account,
        startDate: DateFormat('yyyy-MM-dd').format(start),
        endDate: DateFormat('yyyy-MM-dd').format(end),
        minimumAmount: minAmountController.text.isNotEmpty
            ? minAmountController.text
            : null,
        maximumAmount: maxAmountController.text.isNotEmpty
            ? maxAmountController.text
            : null,
      );
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long,
            color: _getSecondaryTextColor(context),
            size: 64,
          ),
          const SizedBox(height: 16),
          Text(
            'No transactions found',
            style: TextStyle(
              color: _getSecondaryTextColor(context),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try adjusting your filters or date range',
            style: TextStyle(
              color: _getSecondaryTextColor(context).withOpacity(0.7),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionsList(AccountProvider provider) {
    final filteredTransactions = _getFilteredTransactions(provider.transactions);
    
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: filteredTransactions.length,
      itemBuilder: (context, index) {
        final transaction = filteredTransactions[index];
        return _buildDetailedTransactionItem(transaction, index);
      },
    );
  }

  List<Transaction> _getFilteredTransactions(List<Transaction> transactions) {
    return transactions.where((transaction) {
      // Parse transaction date
      final transactionDate = DateTime.parse(transaction.date);
      final transactionAmount = double.parse(transaction.amount);
      
      // Date filtering
      if (startDate != null) {
        final startOfDay = DateTime(startDate!.year, startDate!.month, startDate!.day);
        if (transactionDate.isBefore(startOfDay)) {
          return false;
        }
      }
      
      if (endDate != null) {
        final endOfDay = DateTime(endDate!.year, endDate!.month, endDate!.day, 23, 59, 59);
        if (transactionDate.isAfter(endOfDay)) {
          return false;
        }
      }
      
      // Amount filtering
      if (minAmountController.text.isNotEmpty) {
        final minAmount = double.tryParse(minAmountController.text);
        if (minAmount != null && transactionAmount < minAmount) {
          return false;
        }
      }
      
      if (maxAmountController.text.isNotEmpty) {
        final maxAmount = double.tryParse(maxAmountController.text);
        if (maxAmount != null && transactionAmount > maxAmount) {
          return false;
        }
      }
      
      return true;
    }).toList();
  }

  Widget _buildDetailedTransactionItem(Transaction transaction, int index) {
    final isCredit = transaction.transactionType == 'DEPOSIT';

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 300 + (index * 50)),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(
            opacity: value,
            child: GestureDetector(
              onTap: () => _navigateToTransactionDetails(transaction),
              child: Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _getCardColor(context),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: Theme.of(context).brightness == Brightness.light
                      ? [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isCredit
                              ? const Color(0xFF00D4B4).withOpacity(0.2)
                              : Colors.red.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                          color:
                              isCredit ? const Color(0xFF00D4B4) : Colors.red,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              transaction.transactionType,
                              style: TextStyle(
                                color: _getTextColor(context),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Ref: ${transaction.refNo}',
                              style: TextStyle(
                                color: _getSecondaryTextColor(context),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${isCredit ? '+' : '-'}${transaction.currency} ${_formatAmount(transaction.amount)}',
                            style: TextStyle(
                              color: isCredit
                                  ? const Color(0xFF00D4B4)
                                  : Colors.red,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('MMM dd, yyyy')
                                .format(DateTime.parse(transaction.date)),
                            style: TextStyle(
                              color: _getSecondaryTextColor(context),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: _getInputBackgroundColor(context),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Running Balance',
                          style: TextStyle(
                            color: _getSecondaryTextColor(context),
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          '${transaction.currency} ${_formatAmount(transaction.runningBalance)}',
                          style: TextStyle(
                            color: _getTextColor(context),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

void _navigateToTransactionDetails(Transaction transaction) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => TransactionDetailsScreen(transaction: transaction),
    ),
  );
}

  String _formatAmount(String amount) {
    final formatter = NumberFormat('#,##0.00');
    return formatter.format(double.parse(amount));
  }
}
