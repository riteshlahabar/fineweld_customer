import 'package:flutter/material.dart';

void main() {
  runApp(const ProductDetailApp());
}

class ProductDetailApp extends StatelessWidget {
  const ProductDetailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Detail',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const ProductDetailScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProductDetailScreen extends StatefulWidget {
  final String? serialNumber;
  
  const ProductDetailScreen({super.key, this.serialNumber});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Sample product data
  final Map<String, dynamic> productData = {
    'name': 'ArcMaster 3000',
    'serialNumber': 'FW-100293',
    'model': 'AM-3000-PRO',
    'type': 'TIG Welding Machine',
    'purchaseDate': 'June 15, 2024',
    'registrationDate': 'June 20, 2024',
    'status': 'Active',
    'imageUrl': 'assets/arcmaster.png',
  };

  final Map<String, dynamic> warrantyData = {
    'startDate': 'June 15, 2024',
    'endDate': 'June 14, 2026',
    'daysRemaining': 502,
    'totalDays': 730,
    'type': 'Standard 2-Year Warranty',
    'isExpiringSoon': false,
  };

  final List<Map<String, dynamic>> serviceSchedule = [
    {
      'title': 'Initial Inspection',
      'date': 'Completed - Jul 15, 2024',
      'status': 'completed',
      'daysRemaining': 0,
    },
    {
      'title': '3-Month Service',
      'date': 'Completed - Sep 15, 2024',
      'status': 'completed',
      'daysRemaining': 0,
    },
    {
      'title': '6-Month Maintenance',
      'date': 'Completed - Dec 15, 2024',
      'status': 'completed',
      'daysRemaining': 0,
    },
    {
      'title': '9-Month Check',
      'date': 'Due - Mar 15, 2025',
      'status': 'upcoming',
      'daysRemaining': 45,
    },
    {
      'title': 'Annual Service',
      'date': 'Scheduled - Jun 15, 2025',
      'status': 'scheduled',
      'daysRemaining': 137,
    },
  ];

  final List<Map<String, dynamic>> serviceHistory = [
    {
      'ticketId': 'FW-78901',
      'title': 'Breakdown Repair',
      'description': 'Fixed unusual noise during welding operation',
      'date': 'Dec 29, 2024',
      'status': 'Resolved',
      'technician': 'Rajesh Kumar',
      'type': 'repair',
    },
    {
      'ticketId': 'FW-78456',
      'title': '6-Month Maintenance',
      'description': 'Scheduled preventive maintenance completed',
      'date': 'Dec 15, 2024',
      'status': 'Completed',
      'technician': 'Amit Singh',
      'type': 'maintenance',
    },
    {
      'ticketId': 'FW-77823',
      'title': '3-Month Service',
      'description': 'Regular inspection and calibration',
      'date': 'Sep 15, 2024',
      'status': 'Completed',
      'technician': 'Suresh Patel',
      'type': 'maintenance',
    },
    {
      'ticketId': 'FW-77201',
      'title': 'Initial Inspection',
      'description': 'Post-purchase inspection and setup verification',
      'date': 'Jul 15, 2024',
      'status': 'Completed',
      'technician': 'Rajesh Kumar',
      'type': 'inspection',
    },
  ];

  final List<Map<String, dynamic>> alerts = [
    {
      'title': '9-Month Check Due Soon',
      'message': 'Scheduled maintenance in 45 days',
      'type': 'warning',
      'icon': Icons.schedule,
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildProductInfoCard(),
                    if (alerts.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      _buildAlerts(),
                    ],
                    const SizedBox(height: 16),
                    _buildWarrantyCard(),
                    const SizedBox(height: 16),
                    _buildServiceScheduleCard(),
                    const SizedBox(height: 16),
                    _buildTabSection(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
            _buildQuickActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FA),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                size: 18,
                color: Color(0xFF1A2332),
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              'Product Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A2332),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F7FA),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.qr_code_scanner,
              size: 20,
              color: Color(0xFF5CABD3),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductInfoCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A2332), Color(0xFF2A3542)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A2332).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Product Image Section
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    Icons.precision_manufacturing,
                    size: 80,
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4DD0E1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      productData['status'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.share_outlined,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Product Details
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            productData['name'],
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            productData['type'],
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    _buildInfoItem(
                      'Serial Number',
                      productData['serialNumber'],
                      Icons.qr_code,
                    ),
                    const SizedBox(width: 16),
                    _buildInfoItem(
                      'Model',
                      productData['model'],
                      Icons.category_outlined,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildInfoItem(
                      'Purchase Date',
                      productData['purchaseDate'],
                      Icons.calendar_today_outlined,
                    ),
                    const SizedBox(width: 16),
                    _buildInfoItem(
                      'Registered',
                      productData['registrationDate'],
                      Icons.verified_outlined,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.white54),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlerts() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: alerts.map((alert) {
          Color bgColor;
          Color borderColor;
          Color iconColor;
          
          switch (alert['type']) {
            case 'warning':
              bgColor = const Color(0xFFFF9800).withOpacity(0.1);
              borderColor = const Color(0xFFFF9800).withOpacity(0.3);
              iconColor = const Color(0xFFFF9800);
              break;
            case 'danger':
              bgColor = const Color(0xFFE53935).withOpacity(0.1);
              borderColor = const Color(0xFFE53935).withOpacity(0.3);
              iconColor = const Color(0xFFE53935);
              break;
            default:
              bgColor = const Color(0xFF5CABD3).withOpacity(0.1);
              borderColor = const Color(0xFF5CABD3).withOpacity(0.3);
              iconColor = const Color(0xFF5CABD3);
          }
          
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: borderColor),
            ),
            child: Row(
              children: [
                Icon(
                  alert['icon'] as IconData,
                  color: iconColor,
                  size: 24,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        alert['title'] as String,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: iconColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        alert['message'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.grey.shade500,
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildWarrantyCard() {
    final daysRemaining = warrantyData['daysRemaining'] as int;
    final totalDays = warrantyData['totalDays'] as int;
    final progress = daysRemaining / totalDays;
    final isExpiringSoon = daysRemaining <= 90;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF4CAF50).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.verified_user_outlined,
                  color: Color(0xFF4CAF50),
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Warranty Coverage',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A2332),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      warrantyData['type'],
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isExpiringSoon
                    ? const Color(0xFFFF9800).withOpacity(0.15)
                    : const Color(0xFF4CAF50).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isExpiringSoon ? 'EXPIRING SOON' : 'ACTIVE',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: isExpiringSoon 
                      ? const Color(0xFFFF9800)
                      : const Color(0xFF4CAF50),
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Timeline
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Start Date',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      warrantyData['startDate'],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A2332),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'End Date',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      warrantyData['endDate'],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A2332),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(
                isExpiringSoon 
                  ? const Color(0xFFFF9800)
                  : const Color(0xFF4CAF50),
              ),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 12),
          
          Center(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$daysRemaining days ',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isExpiringSoon 
                        ? const Color(0xFFFF9800)
                        : const Color(0xFF4CAF50),
                    ),
                  ),
                  TextSpan(
                    text: 'remaining',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceScheduleCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF5CABD3).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.event_note_outlined,
                  color: Color(0xFF5CABD3),
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),
              const Text(
                'Service Schedule',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A2332),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          
          ...serviceSchedule.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isLast = index == serviceSchedule.length - 1;
            
            Color dotColor;
            IconData icon;
            
            switch (item['status']) {
              case 'completed':
                dotColor = const Color(0xFF4CAF50);
                icon = Icons.check_circle;
                break;
              case 'upcoming':
                dotColor = const Color(0xFFFF9800);
                icon = Icons.schedule;
                break;
              default:
                dotColor = Colors.grey.shade400;
                icon = Icons.radio_button_unchecked;
            }
            
            return IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: dotColor.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icon,
                          size: 16,
                          color: dotColor,
                        ),
                      ),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            width: 2,
                            color: item['status'] == 'completed'
                              ? const Color(0xFF4CAF50).withOpacity(0.3)
                              : Colors.grey.shade300,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] as String,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: item['status'] == 'completed'
                                      ? Colors.grey.shade600
                                      : const Color(0xFF1A2332),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item['date'] as String,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (item['status'] == 'upcoming')
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFF9800).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${item['daysRemaining']} days',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFFFF9800),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildTabSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFFF5F7FA),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF5CABD3),
              unselectedLabelColor: Colors.grey.shade600,
              indicatorColor: const Color(0xFF5CABD3),
              indicatorWeight: 3,
              indicatorPadding: const EdgeInsets.symmetric(horizontal: 24),
              tabs: const [
                Tab(text: 'Service History'),
                Tab(text: 'Specifications'),
              ],
            ),
          ),
          SizedBox(
            height: 350,
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildServiceHistoryTab(),
                _buildSpecificationsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceHistoryTab() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: serviceHistory.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = serviceHistory[index];
        
        Color typeColor;
        IconData typeIcon;
        
        switch (item['type']) {
          case 'repair':
            typeColor = const Color(0xFFE53935);
            typeIcon = Icons.build_outlined;
            break;
          case 'maintenance':
            typeColor = const Color(0xFF5CABD3);
            typeIcon = Icons.construction_outlined;
            break;
          default:
            typeColor = const Color(0xFF4CAF50);
            typeIcon = Icons.search_outlined;
        }
        
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7FA),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  typeIcon,
                  color: typeColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item['title'] as String,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1A2332),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50).withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item['status'] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4CAF50),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['description'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 12,
                          color: Colors.grey.shade500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item['date'] as String,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Icon(
                          Icons.person_outline,
                          size: 12,
                          color: Colors.grey.shade500,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          item['technician'] as String,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSpecificationsTab() {
    final specs = [
      {'label': 'Welding Type', 'value': 'TIG/GTAW'},
      {'label': 'Input Voltage', 'value': '220-240V AC'},
      {'label': 'Output Current', 'value': '10-300A'},
      {'label': 'Duty Cycle', 'value': '60% @ 300A'},
      {'label': 'Power Consumption', 'value': '8.2 kVA'},
      {'label': 'Weight', 'value': '45 kg'},
      {'label': 'Dimensions', 'value': '550 x 280 x 450 mm'},
      {'label': 'Cooling System', 'value': 'Forced Air'},
    ];
    
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: specs.length,
      itemBuilder: (context, index) {
        final spec = specs[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  spec['label']!,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  spec['value']!,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A2332),
                  ),
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickActions() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.schedule, size: 18),
              label: const Text('Schedule Service'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF5CABD3),
                side: const BorderSide(color: Color(0xFF5CABD3)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add_circle_outline, size: 18),
              label: const Text('Create Ticket'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5CABD3),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
