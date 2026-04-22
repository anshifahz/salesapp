import 'package:flutter/material.dart';
import 'package:saleapp/api_service.dart';
import 'package:saleapp/uipages/filterscn.dart';

class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({Key? key}) : super(key: key);

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  List<dynamic> invoices = [];
  bool isLoading = true;
  String searchQuery = "";
  int pageNumber = 1;

  @override
  void initState() {
    super.initState();
    _fetchInvoices();
  }

  Future<void> _fetchInvoices() async {
    setState(() => isLoading = true);
    final data = await ApiService.getSalesList(pageNumber, searchQuery: searchQuery);
    setState(() {
      invoices = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Invoices',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: const Color(0xFF1A1F2B),
            height: 1.0,
          ),
        ),
      ),
      body: Column(
        children: [
    
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Row(
              children: [
                
                Expanded(
                  flex: 3,
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D141C), 
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFF182330), width: 1),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 14),
                        const Icon(Icons.search, color: Colors.white38, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            onChanged: (val) {
                              searchQuery = val;
                              _fetchInvoices();
                            },
                            style: const TextStyle(color: Colors.white, fontSize: 14),
                            decoration: const InputDecoration(
                              hintText: 'Search',
                              hintStyle: TextStyle(color: Colors.white38, fontSize: 14),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                
        
                Expanded(
                  flex: 2,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const FilterScreen()));
                    },
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFF141E24), 
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFF1E2D32), width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.filter_list, 
                            color: Color(0xFF337AC2), 
                            size: 20
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Add Filters', 
                            style: TextStyle(color: Colors.white60, fontSize: 14)
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          
          Container(
            color: const Color(0xFF1A1F2B),
            height: 1.0,
          ),

          Expanded(
             child: isLoading 
              ? const Center(child: CircularProgressIndicator(color: Colors.blue))
              : invoices.isEmpty
                  ? const Center(child: Text("No items found", style: TextStyle(color: Colors.white54)))
                  : ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: invoices.length,
                      itemBuilder: (context, index) {
                        final item = invoices[index];


                        final invoiceNo = item['VoucherNo']?.toString() ?? '#Invoice No';
                        final customerName = item['CustomerName']?.toString() ?? 'Customer Name';
                        final status = item['Status']?.toString() ?? 'Pending';
                        final amount = item['GrandTotal']?.toString() ?? '0.00';
                        
                        Color statusColor = const Color(0xFF1E65FF);
                        if (status.toLowerCase().contains("pending")) {
                          statusColor = const Color(0xFFF44336);
                        } else if (status.toLowerCase().contains("cancel")) {
                          statusColor = const Color(0xFF757575);
                        }

                        return _buildInvoiceItem(
                          invoiceNo: invoiceNo,
                          customerName: customerName,
                          status: status,
                          statusColor: statusColor,
                          amount: amount,
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }


  Widget _buildInvoiceItem({
    required String invoiceNo,
    required String customerName,
    required String status,
    required Color statusColor,
    required String amount,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 18.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
       
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    invoiceNo,
                    style: const TextStyle(
                      color: Colors.white54, 
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    customerName,
                    style: const TextStyle(
                      color: Colors.white, 
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
             
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    status,
                    style: TextStyle(
                      color: statusColor, 
                      fontSize: 13, 
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  RichText(
                    text: TextSpan(
                      children: [
                        const TextSpan(
                           text: 'SAR. ',
                           style: TextStyle(
                             color: Colors.white54, 
                             fontSize: 10,
                           ),
                        ),
                        TextSpan(
                           text: amount,
                           style: const TextStyle(
                             color: Colors.white, 
                             fontSize: 14,
                             letterSpacing: 0.5,
                           ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      
        Container(
          color: const Color(0xFF131820),
          height: 1.0,
        ),
      ],
    );
  }
}
