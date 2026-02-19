import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController(text: 'Alex Johnson');
  final _bioController = TextEditingController(
    text:
        'Creative soul who loves photography, traveling, and good conversations.',
  );
  String _selectedGender = 'Male';
  DateTime _birthday = DateTime(1998, 5, 15);

  final _selectedInterests = <String>{
    'Photography',
    'Travel',
    'Music',
    'Cooking',
  };

  static const _allInterests = [
    'Photography',
    'Travel',
    'Music',
    'Cooking',
    'Fitness',
    'Reading',
    'Art',
    'Gaming',
    'Dancing',
    'Movies',
    'Fashion',
    'Nature',
    'Yoga',
    'Writing',
    'Sports',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit Profile'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Save',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            // Photo grid
            const _SectionTitle('Photos'),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: Row(
                children: [
                  // Main photo
                  Expanded(
                    flex: 2,
                    child: _PhotoSlot(
                      imageUrl:
                          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
                      isPrimary: true,
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Side photos
                  Expanded(
                    child: Column(
                      children: [
                        Expanded(
                          child: _PhotoSlot(
                            imageUrl:
                                'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200',
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Expanded(
                          child: _PhotoSlot(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: _PhotoSlot(height: 100, imageUrl: 'https://images.unsplash.com/photo-1531746020798-e6953c6e8e04?w=200')),
                const SizedBox(width: 10),
                const Expanded(child: _PhotoSlot(height: 100)),
                const SizedBox(width: 10),
                const Expanded(child: _PhotoSlot(height: 100)),
              ],
            ),
            const SizedBox(height: 28),
            // Name
            const _SectionTitle('Display Name'),
            const SizedBox(height: 10),
            _InputField(controller: _nameController),
            const SizedBox(height: 24),
            // Bio
            const _SectionTitle('About Me'),
            const SizedBox(height: 10),
            _InputField(
              controller: _bioController,
              maxLines: 4,
              maxLength: 300,
            ),
            const SizedBox(height: 24),
            // Gender
            const _SectionTitle('Gender'),
            const SizedBox(height: 10),
            Row(
              children: ['Male', 'Female', 'Other'].map((g) {
                final selected = _selectedGender == g;
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedGender = g),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 22, vertical: 12),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : AppColors.lightGrey,
                        ),
                      ),
                      child: Text(
                        g,
                        style: TextStyle(
                          color: selected ? Colors.white : AppColors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            // Birthday
            const _SectionTitle('Birthday'),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _birthday,
                  firstDate: DateTime(1960),
                  lastDate: DateTime.now(),
                  builder: (context, child) {
                    return Theme(
                      data: Theme.of(context).copyWith(
                        colorScheme: Theme.of(context).colorScheme.copyWith(
                              primary: AppColors.primary,
                            ),
                      ),
                      child: child!,
                    );
                  },
                );
                if (date != null) setState(() => _birthday = date);
              },
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.secondary,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today,
                        size: 18, color: AppColors.primary),
                    const SizedBox(width: 12),
                    Text(
                      '${_birthday.month}/${_birthday.day}/${_birthday.year}',
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.chevron_right,
                        color: AppColors.grey, size: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Interests
            const _SectionTitle('Interests'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _allInterests.map((interest) {
                final selected = _selectedInterests.contains(interest);
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (selected) {
                        _selectedInterests.remove(interest);
                      } else {
                        _selectedInterests.add(interest);
                      }
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primary.withValues(alpha: 0.1)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: selected
                            ? AppColors.primary
                            : AppColors.lightGrey,
                      ),
                    ),
                    child: Text(
                      interest,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color:
                            selected ? AppColors.primary : AppColors.black,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.black,
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final int maxLines;
  final int? maxLength;

  const _InputField({
    required this.controller,
    this.maxLines = 1,
    this.maxLength,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      style: const TextStyle(fontSize: 15, color: AppColors.black),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.secondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        counterStyle: const TextStyle(color: AppColors.grey, fontSize: 12),
      ),
    );
  }
}

class _PhotoSlot extends StatelessWidget {
  final String? imageUrl;
  final bool isPrimary;
  final double? height;

  const _PhotoSlot({this.imageUrl, this.isPrimary = false, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(16),
        image: imageUrl != null
            ? DecorationImage(
                image: NetworkImage(imageUrl!),
                fit: BoxFit.cover,
              )
            : null,
      ),
      child: imageUrl == null
          ? Center(
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add,
                    color: AppColors.primary, size: 20),
              ),
            )
          : isPrimary
              ? Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Main',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
              : null,
    );
  }
}
