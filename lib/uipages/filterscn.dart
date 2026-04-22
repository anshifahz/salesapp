import 'package:flutter/material.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({Key? key}) : super(key: key);

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
 
  String selectedFilter = 'Pending'; 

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
         
          },
        ),
        title: const Text(
          'Filters',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        actions: [
          
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.remove_red_eye_outlined, 
              color: Color(0xFF1A6DF5), 
              size: 22,
            ),
          ),
          
          TextButton(
            onPressed: () {},
            child: const Text(
              'Filter',
              style: TextStyle(
                color: Color(0xFF1A6DF5), 
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(
            color: const Color(0xFF1A1F2B), // Very dark divider
            height: 1.0,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
         
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF141A24), // Subtle dark blue tint
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text(
                  'This Month', 
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                SizedBox(width: 8),
                Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 20),
              ],
            ),
          ),
          const SizedBox(height: 16),
          
         
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildDateBadge('12/09/2023'),
              const SizedBox(width: 16),
              _buildDateBadge('12/09/2023'),
            ],
          ),
          
          const SizedBox(height: 24),
        
          Container(
            color: const Color(0xFF1A1F2B),
            height: 1.0,
          ),
          const SizedBox(height: 24),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildStatusPill('Pending'),
                const SizedBox(width: 12),
                _buildStatusPill('Invoiced'),
                const SizedBox(width: 12),
                _buildStatusPill('Cancelled'),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF10161E), // Deep muted blue
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF1C2530), width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Customer',
                    style: TextStyle(color: Colors.white54, fontSize: 14),
                  ),
                  Icon(Icons.keyboard_arrow_down, color: Colors.white54, size: 20),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          Container(
            color: const Color(0xFF1A1F2B),
            height: 1.0,
          ),
          const SizedBox(height: 24),

         
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                _buildFilterChip('savad farooque'),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildDateBadge(String date) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF162128), 
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.calendar_today_outlined, color: Color(0xFF2D72CA), size: 16), // Blue icon
          const SizedBox(width: 8),
          Text(
            date, 
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
      ),
    );
  }

 
  Widget _buildStatusPill(String title) {
    bool isSelected = selectedFilter == title;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1A6DF5) : const Color(0xFF1E2933),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  
  Widget _buildFilterChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2730),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.close, color: Color(0xFF2683D9), size: 16), // Light blue cross
        ],
      ),
    );
  }
}
