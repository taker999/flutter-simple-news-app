import 'package:flutter/material.dart';

import '../../../utils/widgets/custom_text_widget.dart';
import '../model/news_item.dart';

class NewsScreen extends StatelessWidget {
  NewsScreen({super.key});

  final List<NewsItem> newsItems = [
    NewsItem(
      title: 'Breaking: Major Scientific Discovery in Quantum Computing',
      imageUrl:
          'https://images.unsplash.com/photo-1635070041078-e363dbe005cb?w=400&h=250&fit=crop',
      description:
          'Scientists at MIT have achieved a breakthrough in quantum error correction, bringing practical quantum computers closer to reality.',
      publishedAt: '2 hours ago',
    ),
    NewsItem(
      title: 'Global Climate Summit Reaches Historic Agreement',
      imageUrl:
          'https://plus.unsplash.com/premium_photo-1681880781706-47c8f1c5fd11?w=400&h=250&fit=crop',
      description:
          'World leaders unanimously agree on ambitious carbon reduction targets and renewable energy investments for the next decade.',
      publishedAt: '5 hours ago',
    ),
    NewsItem(
      title: 'AI Revolution: New Language Model Breaks Records',
      imageUrl:
          'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=400&h=250&fit=crop',
      description:
          'The latest AI model demonstrates unprecedented capabilities in reasoning and creative problem-solving across multiple domains.',
      publishedAt: '8 hours ago',
    ),
    NewsItem(
      title: 'Space Exploration: Mars Colony Plans Unveiled',
      imageUrl:
          'https://images.unsplash.com/photo-1446776877081-d282a0f896e2?w=400&h=250&fit=crop',
      description:
          'Space agencies reveal detailed plans for the first permanent human settlement on Mars, scheduled for 2035.',
      publishedAt: '12 hours ago',
    ),
    NewsItem(
      title: 'Medical Breakthrough: Gene Therapy Success',
      imageUrl:
          'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=400&h=250&fit=crop',
      description:
          'Clinical trials show promising results for a new gene therapy treatment that could cure inherited blindness.',
      publishedAt: '1 day ago',
    ),
    NewsItem(
      title: 'Renewable Energy Milestone Reached Globally',
      imageUrl:
          'https://images.unsplash.com/photo-1466611653911-95081537e5b7?w=400&h=250&fit=crop',
      description:
          'Renewable energy sources now account for 50% of global electricity generation, marking a historic environmental achievement.',
      publishedAt: '1 day ago',
    ),
    NewsItem(
      title: 'Tech Giants Unite for Cybersecurity Initiative',
      imageUrl:
          'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=400&h=250&fit=crop',
      description:
          'Major technology companies collaborate to create new standards for protecting user data and preventing cyber attacks.',
      publishedAt: '2 days ago',
    ),
    NewsItem(
      title: 'Olympics 2024: Record-Breaking Performances',
      imageUrl:
          'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?w=400&h=250&fit=crop',
      description:
          'Athletes shatter multiple world records in swimming and track events, showcasing human athletic potential.',
      publishedAt: '2 days ago',
    ),
    NewsItem(
      title: 'Economic Markets Show Strong Recovery',
      imageUrl:
          'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?w=400&h=250&fit=crop',
      description:
          'Global stock markets reach new highs as economic indicators point to sustained growth and job creation.',
      publishedAt: '3 days ago',
    ),
    NewsItem(
      title: 'Ocean Cleanup Project Removes Plastic Successfully',
      imageUrl:
          'https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=400&h=250&fit=crop',
      description:
          'The Ocean Cleanup foundation reports removing over 100,000 tons of plastic from the Pacific Ocean this year.',
      publishedAt: '3 days ago',
    ),
    NewsItem(
      title: 'Educational Technology Transforms Learning',
      imageUrl:
          'https://images.unsplash.com/photo-1509062522246-3755977927d7?w=400&h=250&fit=crop',
      description:
          'Virtual reality and AI-powered tutoring systems revolutionize how students learn complex subjects worldwide.',
      publishedAt: '4 days ago',
    ),
    NewsItem(
      title: 'Electric Vehicle Sales Surpass Expectations',
      imageUrl:
          'https://images.unsplash.com/photo-1590140382803-16b702b82445?w=400&h=250&fit=crop',
      description:
          'Electric car sales exceed projections by 40% this quarter, driven by improved battery technology and charging infrastructure.',
      publishedAt: '4 days ago',
    ),
    NewsItem(
      title: 'Urban Farming Revolution Feeds Cities',
      imageUrl:
          'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=400&h=250&fit=crop',
      description:
          'Vertical farms and hydroponic systems in urban areas produce fresh vegetables year-round, reducing food transportation costs.',
      publishedAt: '5 days ago',
    ),
    NewsItem(
      title: 'Mental Health Apps Show Clinical Benefits',
      imageUrl:
          'https://images.unsplash.com/photo-1559757175-0eb30cd8c063?w=400&h=250&fit=crop',
      description:
          'Studies confirm that digital mental health interventions are as effective as traditional therapy for many conditions.',
      publishedAt: '6 days ago',
    ),
    NewsItem(
      title: 'Archaeological Discovery Rewrites History',
      imageUrl:
          'https://images.unsplash.com/photo-1730809019029-ecfdb9bb1934?w=400&h=250&fit=crop',
      description:
          'Ancient artifacts discovered in Egypt provide new insights into early human civilization and trade networks.',
      publishedAt: '1 week ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const CustomTextWidget(
          text: 'News Today',
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: Colors.grey[200], height: 1),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: newsItems.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _buildNewsCard(context: context, newsItem: newsItems[index]),
          );
        },
      ),
    );
  }

  Widget _buildNewsCard({
    required BuildContext context,
    required NewsItem newsItem,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // navigate to full article
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: CustomTextWidget(text: 'Opening: ${newsItem.title}'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.network(
                newsItem.imageUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: Icon(
                      Icons.image_not_supported,
                      size: 50,
                      color: Colors.grey[600],
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return SizedBox(
                    height: 200,
                    child: Center(
                      child: CircularProgressIndicator(
                        value:
                            loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                      ),
                    ),
                  );
                },
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  CustomTextWidget(
                    text: newsItem.title,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    height: 1.3,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 8),

                  // Description
                  CustomTextWidget(
                    text: newsItem.description,
                    fontSize: 14,
                    color: Colors.grey[600],
                    height: 1.4,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 12),

                  // Published time and read more
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomTextWidget(
                        text: newsItem.publishedAt,
                        fontSize: 12,
                        color: Colors.grey[500],
                      ),
                      CustomTextWidget(
                        text: 'Read more',
                        fontSize: 12,
                        color: Colors.blue[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
