import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  RangeValues _ageRange = const RangeValues(18, 35);
  double _distance = 25;
  String _gender = 'Women';
  String _lookingFor = 'Relationship';
  bool _showVerifiedOnly = false;
  bool _showOnlineOnly = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Filters'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _ageRange = const RangeValues(18, 35);
                _distance = 25;
                _gender = 'Women';
                _lookingFor = 'Relationship';
                _showVerifiedOnly = false;
                _showOnlineOnly = true;
              });
            },
            child: const Text(
              'Reset',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.w600,
                fontSize: 14,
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
            const SizedBox(height: 20),
            // Interested In
            const _SectionLabel('Interested In'),
            const SizedBox(height: 12),
            Row(
              children: ['Women', 'Men', 'Everyone'].map((g) {
                final selected = _gender == g;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _gender = g),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : AppColors.lightGrey,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          g,
                          style: TextStyle(
                            color:
                                selected ? Colors.white : AppColors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 28),
            // Age Range
            _SectionLabel(
              'Age Range',
              trailing:
                  '${_ageRange.start.round()} - ${_ageRange.end.round()}',
            ),
            const SizedBox(height: 8),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: AppColors.lightGrey,
                thumbColor: Colors.white,
                overlayColor: AppColors.primary.withValues(alpha: 0.1),
                thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 12),
                trackHeight: 4,
              ),
              child: RangeSlider(
                values: _ageRange,
                min: 18,
                max: 60,
                divisions: 42,
                onChanged: (v) => setState(() => _ageRange = v),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('18',
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.grey.withValues(alpha: 0.7))),
                Text('60',
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.grey.withValues(alpha: 0.7))),
              ],
            ),
            const SizedBox(height: 24),
            // Distance
            _SectionLabel(
              'Distance',
              trailing: '${_distance.round()} km',
            ),
            const SizedBox(height: 8),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: AppColors.lightGrey,
                thumbColor: Colors.white,
                overlayColor: AppColors.primary.withValues(alpha: 0.1),
                thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 12),
                trackHeight: 4,
              ),
              child: Slider(
                value: _distance,
                min: 1,
                max: 100,
                onChanged: (v) => setState(() => _distance = v),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('1 km',
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.grey.withValues(alpha: 0.7))),
                Text('100 km',
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.grey.withValues(alpha: 0.7))),
              ],
            ),
            const SizedBox(height: 28),
            // Looking For
            const _SectionLabel('Looking For'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                'Relationship',
                'Casual',
                'Friends',
                'Marriage',
                'Open to all',
              ].map((opt) {
                final selected = _lookingFor == opt;
                return GestureDetector(
                  onTap: () => setState(() => _lookingFor = opt),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 10),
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
                      opt,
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
            const SizedBox(height: 28),
            // Toggles
            _ToggleRow(
              label: 'Verified profiles only',
              subtitle: 'Only show users who verified their identity',
              value: _showVerifiedOnly,
              onChanged: (v) => setState(() => _showVerifiedOnly = v),
            ),
            const SizedBox(height: 16),
            _ToggleRow(
              label: 'Online now',
              subtitle: 'Only show users who are currently active',
              value: _showOnlineOnly,
              onChanged: (v) => setState(() => _showOnlineOnly = v),
            ),
            const SizedBox(height: 36),
            // Apply button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Apply Filters',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  final String? trailing;
  const _SectionLabel(this.text, {this.trailing});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.black,
          ),
        ),
        if (trailing != null) ...[
          const Spacer(),
          Text(
            trailing!,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ],
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
