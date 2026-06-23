import 'package:flutter/material.dart';

import 'interest_card.dart';

/// Simple data holder for an interest tile.
class Interest {
  const Interest({
    required this.imageUrl,
    required this.title,
    required this.description,
  });

  final String imageUrl;
  final String title;
  final String description;
}

const _interests = <Interest>[
  Interest(
    imageUrl:
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=600&q=80',
    title: 'Travel',
    description: 'Exploring new places around the world',
  ),
  Interest(
    imageUrl:
        'https://images.unsplash.com/photo-1502920917128-1aa500764cbd?w=600&q=80',
    title: 'Photography',
    description: 'Capturing moments through the lens',
  ),
  Interest(
    imageUrl:
        'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=600&q=80',
    title: 'Coding',
    description: 'Building apps that people love',
  ),
  Interest(
    imageUrl:
        'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=600&q=80',
    title: 'Music',
    description: 'Listening and discovering new sounds',
  ),
];

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                children: [
                  const _ProfileCard(),
                  const SizedBox(height: 28),
                  _buildInterestsHeader(),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 320,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      itemCount: _interests.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 16),
                      itemBuilder: (context, index) {
                        final interest = _interests[index];
                        return SizedBox(
                          width: 240,
                          child: InterestCard(
                            imageUrl: interest.imageUrl,
                            title: interest.title,
                            description: interest.description,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInterestsHeader() {
    return Row(
      children: const [
        Expanded(child: Divider(color: Color(0xFFCBD5E1))),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Interests',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
        Expanded(child: Divider(color: Color(0xFFCBD5E1))),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar — network image inside a circle.
          Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFE2E8F0),
            ),
            child: ClipOval(
              child: Image.network(
                'https://randomuser.me/api/portraits/men/32.jpg',
                width: 110,
                height: 110,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const SizedBox(
                    width: 110,
                    height: 110,
                    child: Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) => const SizedBox(
                  width: 110,
                  height: 110,
                  child: Icon(Icons.person, size: 56, color: Color(0xFF94A3B8)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'John Doe',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Flutter Developer',
            style: TextStyle(fontSize: 15, color: Color(0xFF94A3B8)),
          ),
          const SizedBox(height: 16),
          const Text(
            'Passionate about creating user-friendly and engaing '
            'digital experiences.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.5,
              height: 1.4,
              color: Color(0xFF475569),
            ),
          ),
          const SizedBox(height: 20),
          const Divider(color: Color(0xFFE2E8F0)),
          const SizedBox(height: 16),
          const _IconLine(icon: Icons.email_outlined, text: 'john.doe@example.com'),
          const SizedBox(height: 12),
          const _IconLine(icon: Icons.phone_outlined, text: '+123 456 7890'),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Follow',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF334155),
                    side: const BorderSide(color: Color(0xFFCBD5E1)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Message',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IconLine extends StatelessWidget {
  const _IconLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 18, color: const Color(0xFF334155)),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(fontSize: 14.5, color: Color(0xFF334155)),
        ),
      ],
    );
  }
}
