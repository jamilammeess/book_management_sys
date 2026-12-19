import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/borrower/borrowing_request_controller.dart';
import '../../../core/constant/app_routs.dart';
import '../../widget/borrower/borrower_empty_state.dart';
import '../../widget/library/library_app_bar.dart';
import '../../widget/library/library_primary_button.dart';

class BorrowingRequest extends StatefulWidget {
  const BorrowingRequest({super.key});

  @override
  State<BorrowingRequest> createState() => _BorrowingRequestState();
}

class _BorrowingRequestState extends State<BorrowingRequest> {
  final _formKey = GlobalKey<FormState>();
  final _locationController = TextEditingController();
  final _paymentReferenceController = TextEditingController();
  DateTime? _returnDate;
  String _paymentMethod = 'Cash';

  @override
  void dispose() {
    _locationController.dispose();
    _paymentReferenceController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final result = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 14)),
      firstDate: now.add(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (result != null) {
      setState(() => _returnDate = result);
    }
  }

  Future<bool> _confirmRequest(Map<String, dynamic> book) async {
    final returnDate = _returnDate!;
    final formattedDate =
        '${returnDate.year}-${returnDate.month.toString().padLeft(2, '0')}-${returnDate.day.toString().padLeft(2, '0')}';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Review request'.tr),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${book['title'] ?? ''}'),
            const SizedBox(height: 8),
            Text('${'Return date'.tr}: $formattedDate'),
            Text(
              '${'Required location'.tr}: ${_locationController.text.trim()}',
            ),
            Text('${'Payment method'.tr}: ${_paymentMethod.tr}'),
            if (_paymentReferenceController.text.trim().isNotEmpty)
              Text(
                '${'Payment reference (optional)'.tr}: ${_paymentReferenceController.text.trim()}',
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Cancel'.tr),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('Confirm'.tr),
          ),
        ],
      ),
    );
    return confirmed == true;
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BorrowingRequestController>();
    final selectedBook = controller.selectedBook;

    return Scaffold(
      appBar: LibraryAppBar(title: 'Borrowing request'.tr),
      body: selectedBook == null || !controller.canBorrow
          ? BorrowerEmptyState(
              icon: Icons.menu_book_outlined,
              title: selectedBook == null
                  ? 'Book details unavailable'.tr
                  : 'No books available yet'.tr,
              message: selectedBook == null
                  ? 'Select an available book from the catalog after the books API is connected.'
                        .tr
                  : 'No copies are currently available.'.tr,
              action: TextButton.icon(
                onPressed: () => Get.offNamed(AppRouts.browseBooks),
                icon: const Icon(Icons.search_rounded),
                label: Text('Browse'.tr),
              ),
            )
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.menu_book_outlined),
                      title: Text('${selectedBook['title'] ?? ''}'),
                      subtitle: Text('${selectedBook['author'] ?? ''}'),
                      trailing: Text(
                        '${selectedBook['price'] ?? ''}.sp',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Return date'.tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _selectDate,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      alignment: AlignmentDirectional.centerStart,
                    ),
                    icon: const Icon(Icons.calendar_month_outlined),
                    label: Text(
                      _returnDate == null
                          ? 'Select return date'.tr
                          : '${_returnDate!.year}-${_returnDate!.month.toString().padLeft(2, '0')}-${_returnDate!.day.toString().padLeft(2, '0')}',
                    ),
                  ),
                  const SizedBox(height: 18),
                  TextFormField(
                    controller: _locationController,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Required'.tr
                        : null,
                    decoration: InputDecoration(
                      labelText: 'Required location'.tr,
                      prefixIcon: const Icon(Icons.location_on_outlined),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Payment information'.tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: _paymentMethod,
                    decoration: InputDecoration(
                      labelText: 'Payment method'.tr,
                      prefixIcon: const Icon(Icons.payments_outlined),
                    ),
                    items: ['Cash', 'Bank transfer', 'Payment on receipt']
                        .map(
                          (value) => DropdownMenuItem(
                            value: value,
                            child: Text(value.tr),
                          ),
                        )
                        .toList(),
                    onChanged: (value) =>
                        setState(() => _paymentMethod = value ?? 'Cash'),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _paymentReferenceController,
                    decoration: InputDecoration(
                      labelText: 'Payment reference (optional)'.tr,
                      prefixIcon: const Icon(Icons.receipt_long_outlined),
                    ),
                  ),
                  const SizedBox(height: 24),
                  LibraryPrimaryButton(
                    label: 'Submit borrowing request'.tr,
                    icon: Icons.assignment_turned_in_outlined,
                    onPressed: () async {
                      if (_returnDate == null) {
                        Get.snackbar(
                          'Return date required'.tr,
                          'Please select a separate return date.'.tr,
                        );
                        return;
                      }
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      if (!await _confirmRequest(selectedBook)) return;
                      final submitted = await controller.submit({
                        'return_date': _returnDate!,
                        'location': _locationController.text.trim(),
                        'payment_method': _paymentMethod,
                        'payment_reference': _paymentReferenceController.text
                            .trim(),
                      });
                      if (!submitted) {
                        Get.snackbar(
                          'Not submitted'.tr,
                          'The backend is not connected. No request was sent.'
                              .tr,
                        );
                      } else {
                        Get.snackbar(
                          'Test mode'.tr,
                          'Request added locally only. No server request was sent.'
                              .tr,
                        );
                        Get.offNamed(AppRouts.activeBorrowingRequests);
                      }
                    },
                  ),
                ],
              ),
            ),
    );
  }
}
