import 'package:flutter/material.dart';

class OrderCompletedScreen extends StatelessWidget {
  final double orderTotal;
  final String deliveryAddress;
  final String customerName;

  const OrderCompletedScreen({
    super.key,
    required this.orderTotal,
    required this.deliveryAddress,
    required this.customerName,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Generate a fake order number
    final orderNumber =
        'ORD${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            final isLandscape = orientation == Orientation.landscape;
            final screenWidth = MediaQuery.of(context).size.width;
            final isMobile = screenWidth < 600;

            if (isLandscape) {
              return _buildLandscapeLayout(context, orderNumber, isDark);
            }

            return _buildPortraitLayout(context, orderNumber, isDark, isMobile);
          },
        ),
      ),
    );
  }

  Widget _buildPortraitLayout(
    BuildContext context,
    String orderNumber,
    bool isDark,
    bool isMobile,
  ) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 24.0 : 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSuccessIcon(isDark, isMobile),
            const SizedBox(height: 32),
            _buildSuccessMessage(context, isMobile),
            const SizedBox(height: 32),
            _buildOrderDetailsCard(context, orderNumber, isDark, isMobile),
            const SizedBox(height: 32),
            _buildInfoBox(context, isDark, isMobile),
            const SizedBox(height: 40),
            _buildActionButtons(context, orderNumber, isDark, isMobile),
          ],
        ),
      ),
    );
  }

  Widget _buildLandscapeLayout(
    BuildContext context,
    String orderNumber,
    bool isDark,
  ) {
    return Row(
      children: [
        // Left side: Success message (40% width)
        Expanded(
          flex: 4,
          child: Container(
            color: isDark
                ? Colors.green.withValues(alpha: 0.05)
                : Colors.green.withValues(alpha: 0.03),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSuccessIcon(isDark, false),
                  const SizedBox(height: 24),
                  _buildSuccessMessage(context, false),
                ],
              ),
            ),
          ),
        ),
        // Right side: Order details (60% width)
        Expanded(
          flex: 6,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              children: [
                _buildOrderDetailsCard(context, orderNumber, isDark, false),
                const SizedBox(height: 24),
                _buildInfoBox(context, isDark, false),
                const SizedBox(height: 32),
                _buildActionButtons(context, orderNumber, isDark, false),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessIcon(bool isDark, bool isMobile) {
    return Container(
      width: isMobile ? 120 : 150,
      height: isMobile ? 120 : 150,
      decoration: BoxDecoration(
        color: isDark
            ? Colors.green.withValues(alpha: 0.2)
            : Colors.green.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.check_circle,
        size: isMobile ? 80 : 100,
        color: Colors.green,
      ),
    );
  }

  Widget _buildSuccessMessage(BuildContext context, bool isMobile) {
    return Column(
      children: [
        Text(
          'Order Placed Successfully!',
          style: TextStyle(
            fontSize: isMobile ? 24 : 28,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Text(
          'Thank you for your purchase, $customerName',
          style: TextStyle(
            fontSize: isMobile ? 14 : 16,
            color: Theme.of(context).textTheme.bodyMedium?.color,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildOrderDetailsCard(
    BuildContext context,
    String orderNumber,
    bool isDark,
    bool isMobile,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 20.0 : 28.0),
        child: Column(
          children: [
            // Order Number
            _buildDetailRow(
              context,
              Icons.receipt_long,
              'Order Number',
              orderNumber,
              isDark,
            ),
            const Divider(height: 24),

            // Order Total
            _buildDetailRow(
              context,
              Icons.payments,
              'Total Amount',
              'Rs ${(orderTotal + 250).toStringAsFixed(2)}',
              isDark,
            ),
            const Divider(height: 24),

            // Delivery Address
            _buildDetailRow(
              context,
              Icons.location_on,
              'Delivery Address',
              deliveryAddress,
              isDark,
            ),
            const Divider(height: 24),

            // Estimated Delivery
            _buildDetailRow(
              context,
              Icons.local_shipping,
              'Estimated Delivery',
              '3-5 Business Days',
              isDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoBox(BuildContext context, bool isDark, bool isMobile) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.blue.withValues(alpha: 0.1)
            : Colors.blue.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue.withValues(alpha: 0.3), width: 1),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: Colors.blue,
            size: isMobile ? 20 : 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'You will receive an email confirmation shortly with tracking details.',
              style: TextStyle(
                fontSize: isMobile ? 12 : 14,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(
    BuildContext context,
    String orderNumber,
    bool isDark,
    bool isMobile,
  ) {
    return Column(
      children: [
        // Continue Shopping Button
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              // Navigate back to home screen by popping all routes
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? Colors.white : Colors.black,
              foregroundColor: isDark ? Colors.black : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.shopping_bag_outlined),
                const SizedBox(width: 8),
                Text(
                  'Continue Shopping',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Track Order Button (Outlined)
        SizedBox(
          width: double.infinity,
          height: 56,
          child: OutlinedButton(
            onPressed: () {
              // Show a dialog for now (you can implement actual tracking later)
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Track Order'),
                  content: Text(
                    'Your order #$orderNumber is being prepared. You can track it once it\'s shipped.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              side: BorderSide(
                color: isDark ? Colors.white : Colors.black,
                width: 2,
              ),
              foregroundColor: isDark ? Colors.white : Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_searching),
                const SizedBox(width: 8),
                Text(
                  'Track Order',
                  style: TextStyle(
                    fontSize: isMobile ? 16 : 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
    bool isDark,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.black.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 20,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).textTheme.bodyLarge?.color,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
