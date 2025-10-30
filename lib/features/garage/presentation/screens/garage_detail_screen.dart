import 'package:flutter/material.dart';
import 'package:sparepart/core/widgets/custom_button.dart';

class GarageDetailScreen extends StatefulWidget {
  final String garageId;
  
  const GarageDetailScreen({
    super.key,
    required this.garageId,
  });

  @override
  State<GarageDetailScreen> createState() => _GarageDetailScreenState();
}

class _GarageDetailScreenState extends State<GarageDetailScreen> {
  bool _isFavorite = false;
  int _selectedTab = 0; // 0: About, 1: Services, 2: Reviews
  final _reviewController = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 250.0,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text('AutoCare Garage'),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Garage Cover Image
                    Image.asset(
                      'assets/images/garage_cover.jpg',
                      fit: BoxFit.cover,
                    ),
                    // Gradient overlay
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? Colors.red : Colors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _isFavorite = !_isFavorite;
                    });
                    // TODO: Toggle favorite status
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.share, color: Colors.white),
                  onPressed: () {
                    // TODO: Share garage
                  },
                ),
              ],
            ),
          ];
        },
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Garage Info
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Garage Logo
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/garage_logo.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Garage Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'AutoCare Garage',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 20),
                            const SizedBox(width: 4),
                            Text(
                              '4.7 (128 reviews)',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 16),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '123 Auto Street, City, Country',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              
              // Contact and Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Call garage
                      },
                      icon: const Icon(Icons.phone),
                      label: const Text('Call'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Navigate to garage
                      },
                      icon: const Icon(Icons.directions),
                      label: const Text('Direction'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Message garage
                      },
                      icon: const Icon(Icons.message),
                      label: const Text('Message'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Tabs
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.grey[300]!,
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    _buildTab(0, 'About'),
                    _buildTab(1, 'Services'),
                    _buildTab(2, 'Reviews'),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Tab Content
              _buildTabContent(),
              
              // Book Service Button (Fixed at bottom)
              const SizedBox(height: 80), // Space for the bottom button
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: CustomButton(
          onPressed: () {
            // TODO: Book service
          },
          child: const Text('Book Service'),
        ),
      ),
    );
  }
  
  Widget _buildTab(int index, String title) {
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: _selectedTab == index 
                    ? Theme.of(context).primaryColor 
                    : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _selectedTab == index 
                  ? Theme.of(context).primaryColor 
                  : Colors.grey,
              fontWeight: _selectedTab == index ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 0: // About
        return _buildAboutTab();
      case 1: // Services
        return _buildServicesTab();
      case 2: // Reviews
        return _buildReviewsTab();
      default:
        return Container();
    }
  }
  
  Widget _buildAboutTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'About Us',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        const Text(
          'AutoCare Garage is a full-service automotive repair shop with over 15 years of experience. '
          'Our team of certified technicians is dedicated to providing high-quality service for all makes and models. '
          'We pride ourselves on our honesty, integrity, and commitment to customer satisfaction.',
        ),
        const SizedBox(height: 24),
        
        // Business Hours
        Text(
          'Business Hours',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        _buildBusinessHoursRow('Monday - Friday', '8:00 AM - 6:00 PM'),
        _buildBusinessHoursRow('Saturday', '9:00 AM - 4:00 PM'),
        _buildBusinessHoursRow('Sunday', 'Closed'),
        const SizedBox(height: 24),
        
        // Location
        Text(
          'Location',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
            // In a real app, you would use a map widget here
          ),
          child: const Center(
            child: Icon(Icons.map, size: 50, color: Colors.grey),
          ),
        ),
      ],
    );
  }
  
  Widget _buildServicesTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Our Services',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        _buildServiceItem('Oil Change', '\$49.99', '30 min'),
        _buildServiceItem('Brake Service', '\$99.99', '1 hour'),
        _buildServiceItem('Tire Rotation', '\$29.99', '30 min'),
        _buildServiceItem('Engine Diagnostics', '\$79.99', '1 hour'),
        _buildServiceItem('Battery Replacement', '\$129.99', '30 min'),
        _buildServiceItem('AC Service', '\$89.99', '1 hour'),
      ],
    );
  }
  
  Widget _buildReviewsTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Rating Summary
        Row(
          children: [
            Column(
              children: [
                Text(
                  '4.7',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Text('out of 5'),
                const SizedBox(height: 8),
                // Star rating (you can use a star rating widget here)
                const Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    Icon(Icons.star_half, color: Colors.amber, size: 20),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRatingBar('5', 80, context),
                  _buildRatingBar('4', 60, context),
                  _buildRatingBar('3', 30, context),
                  _buildRatingBar('2', 10, context),
                  _buildRatingBar('1', 5, context),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        
        // Add Review
        Text(
          'Write a Review',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        // Star Rating Picker
        Row(
          children: List.generate(5, (index) {
            return IconButton(
              icon: Icon(
                index < _rating ? Icons.star : Icons.star_border,
                color: Colors.amber,
              ),
              onPressed: () {
                setState(() {
                  _rating = index + 1;
                });
              },
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            );
          }),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _reviewController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Share your experience...',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton(
            onPressed: _rating > 0 && _reviewController.text.isNotEmpty
                ? () {
                    // TODO: Submit review
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Review submitted!')),
                    );
                    setState(() {
                      _rating = 0;
                      _reviewController.clear();
                    });
                  }
                : null,
            child: const Text('Submit Review'),
          ),
        ),
        const SizedBox(height: 24),
        
        // Reviews List
        Text(
          'Customer Reviews',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        _buildReviewItem(
          'John D.',
          5,
          'Great service! The staff was very professional and the work was done quickly.',
          '2 days ago',
        ),
        _buildReviewItem(
          'Sarah M.',
          4,
          'Good experience overall. The only reason I\'m not giving 5 stars is because of the wait time.',
          '1 week ago',
        ),
      ],
    );
  }
  
  Widget _buildBusinessHoursRow(String day, String hours) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(hours, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
  
  Widget _buildServiceItem(String name, String price, String duration) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(duration),
        trailing: Text(
          price,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        onTap: () {
          // TODO: Book this specific service
        },
      ),
    );
  }
  
  Widget _buildRatingBar(String star, int percent, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Text(star),
          const Icon(Icons.star, color: Colors.amber, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: LinearProgressIndicator(
              value: percent / 100,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text('$percent%'),
        ],
      ),
    );
  }
  
  Widget _buildReviewItem(String name, int rating, String review, String timeAgo) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  timeAgo,
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: List.generate(5, (index) {
                return Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 16,
                );
              }),
            ),
            const SizedBox(height: 8),
            Text(review),
          ],
        ),
      ),
    );
  }
}
