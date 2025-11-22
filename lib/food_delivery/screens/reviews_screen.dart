import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ReviewsScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController( // ✅ Fix: Add Tab Controller
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          centerTitle: true,
          title: const Text('Reviews & Ratings',style: TextStyle(color: Colors.white),),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back,color: Colors.white,),
            onPressed: () => Navigator.pop(context),
          ),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorWeight: 3,
            tabs: [
              Tab(text: 'Review',),
              Tab(text: 'Write Review'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ReviewsTab(),
            WriteReviewTab(),
          ],
        ),
      ),
    );
  }
}

class ReviewsTab extends StatelessWidget {
  const ReviewsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Average Rating Section
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: Average rating & stars
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '3.8',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[700],
                    ),
                  ),
                  Row(
                    children: List.generate(
                      5,
                      (index) => Icon(
                        index < 4 ? Icons.star : Icons.star_border_outlined,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text('5 reviews'),
                ],
              ),
              const SizedBox(width: 24),
              // Right: Rating bars
              Expanded(
                child: Column(
                  children: List.generate(5, (i) {
                    int star = 5 - i;
                    int count = [2, 1, 1, 1, 0][i];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        children: [
                          Text('$star',
                              style: const TextStyle(color: Colors.black)),
                          const SizedBox(width: 4),
                          const Text('★', style: TextStyle(color: Colors.amber)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: count / 5,
                                color: Colors.amber,
                                backgroundColor: Colors.grey[300],
                                minHeight: 6,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text('$count'),
                        ],
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Write Review Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.edit, color: Colors.white),
              label: const Text(
                'Write a Review',
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Review List
          Expanded(
            child: ListView(
              children: [
                ReviewCard(
                  name: 'John Doe',
                  rating: 5,
                  daysAgo: 2,
                  review:
                      'Amazing food! The pizza was fresh and delicious. Delivery was quick too. Highly recommended!',
                  helpfulCount: 12,
                ),
                ReviewCard(
                  name: 'Sarah Lee',
                  rating: 4,
                  daysAgo: 5,
                  review: 'Good food but delivery took a bit longer than expected.',
                  helpfulCount: 4,
                ),
                ReviewCard(
                  name: 'Michael Chan',
                  rating: 3,
                  daysAgo: 10,
                  review: 'Average experience. The food was okay but not very warm.',
                  helpfulCount: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WriteReviewTab extends StatelessWidget {
  const WriteReviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text('Rate your experience ',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),
        ),
        Text('Tap a star to rate',style: TextStyle(color: Colors.grey),)
      ],
    );
  }
}

class ReviewCard extends StatelessWidget {
  final String name;
  final int rating;
  final int daysAgo;
  final String review;
  final int helpfulCount;

  const ReviewCard({
    super.key,
    required this.name,
    required this.rating,
    required this.daysAgo,
    required this.review,
    required this.helpfulCount,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Text(
                    name[0],
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      '$daysAgo days ago',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
                const Spacer(),
                Row(
                  children: List.generate(
                    rating,
                    (index) =>
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Review text
            Text(
              review,
              style: const TextStyle(fontSize: 14, height: 1.4),
            ),

            const SizedBox(height: 8),

            // Helpful button
            Row(
              children: [
                const Icon(Icons.thumb_up_alt_outlined, size: 16),
                const SizedBox(width: 4),
                Text('Helpful ($helpfulCount)',
                    style: TextStyle(color: Colors.grey[700])),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
