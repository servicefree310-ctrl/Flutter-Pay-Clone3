import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/auth_provider.dart';
import '../../models/user_model.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _dobController;
  late TextEditingController _addressController;
  String _selectedGender = 'Male';
  bool _isEditing = false;
  bool _isSaving = false;

  final List<String> _genders = ['Male', 'Female', 'Non-binary', 'Prefer not to say'];

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().currentUser;
    _nameController = TextEditingController(text: user?.name ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
    _phoneController = TextEditingController(text: user?.phone ?? '');
    _dobController = TextEditingController(text: '15 Mar 1995');
    _addressController = TextEditingController(text: '42, MG Road, Pune, Maharashtra - 411001');
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Personal Information', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          TextButton(
            onPressed: _isEditing ? _saveChanges : () => setState(() => _isEditing = true),
            child: Text(
              _isEditing ? 'Save' : 'Edit',
              style: TextStyle(
                color: _isEditing ? const Color(0xFF34A853) : const Color(0xFF1A73E8),
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildAvatarSection(user).animate().fadeIn(duration: 400.ms),
            const SizedBox(height: 24),
            _buildInfoCard().animate().slideY(begin: 0.1, duration: 400.ms, delay: 100.ms).fadeIn(),
            const SizedBox(height: 16),
            _buildContactCard().animate().slideY(begin: 0.1, duration: 400.ms, delay: 200.ms).fadeIn(),
            const SizedBox(height: 16),
            _buildKycCard().animate().slideY(begin: 0.1, duration: 400.ms, delay: 300.ms).fadeIn(),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarSection(user) {
    final colors = [const Color(0xFF1A73E8), const Color(0xFF34A853), const Color(0xFF9C27B0)];
    final color = user != null ? colors[user.name.codeUnitAt(0) % colors.length] : colors[0];
    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: 56,
            backgroundColor: color.withOpacity(0.15),
            child: Text(
              user?.name.isNotEmpty == true ? user!.name[0].toUpperCase() : 'U',
              style: TextStyle(color: color, fontSize: 44, fontWeight: FontWeight.w700),
            ),
          ),
          if (_isEditing)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A73E8),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 18),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoCard() {
    return _buildCard(
      title: 'Basic Information',
      icon: Icons.person_outline_rounded,
      children: [
        _buildField('Full Name', _nameController, Icons.badge_outlined, enabled: _isEditing),
        _buildDivider(),
        _buildDropdownField('Gender', _selectedGender, Icons.people_outline_rounded),
        _buildDivider(),
        _buildField('Date of Birth', _dobController, Icons.cake_outlined,
            enabled: _isEditing, isDate: true),
      ],
    );
  }

  Widget _buildContactCard() {
    return _buildCard(
      title: 'Contact Information',
      icon: Icons.contact_mail_outlined,
      children: [
        _buildField('Email Address', _emailController, Icons.email_outlined, enabled: _isEditing),
        _buildDivider(),
        _buildField('Mobile Number', _phoneController, Icons.phone_outlined,
            enabled: false, prefix: '+91 '),
        _buildDivider(),
        _buildField('Address', _addressController, Icons.location_on_outlined,
            enabled: _isEditing, maxLines: 2),
      ],
    );
  }

  Widget _buildKycCard() {
    return _buildCard(
      title: 'KYC & Verification',
      icon: Icons.verified_outlined,
      children: [
        _buildKycItem('Aadhaar Card', 'Verified', Icons.check_circle_rounded, const Color(0xFF34A853)),
        _buildDivider(),
        _buildKycItem('PAN Card', 'Verified', Icons.check_circle_rounded, const Color(0xFF34A853)),
        _buildDivider(),
        _buildKycItem('Bank Account', 'Linked (2 accounts)', Icons.check_circle_rounded, const Color(0xFF34A853)),
        _buildDivider(),
        _buildKycItem('Email', 'Pending Verification', Icons.pending_rounded, const Color(0xFFFBBC04)),
      ],
    );
  }

  Widget _buildCard({required String title, required IconData icon, required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Icon(icon, color: const Color(0xFF1A73E8), size: 20),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              ],
            ),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller, IconData icon,
      {bool enabled = true, String prefix = '', int maxLines = 1, bool isDate = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF9AA0A6), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 11, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                if (enabled)
                  TextField(
                    controller: controller,
                    maxLines: maxLines,
                    readOnly: isDate,
                    onTap: isDate ? () => _selectDate() : null,
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      filled: false,
                      prefixText: prefix,
                    ),
                    style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                  )
                else
                  Text('$prefix${controller.text}',
                      style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: Color(0xFF202124))),
              ],
            ),
          ),
          if (isDate && enabled)
            const Icon(Icons.calendar_today_outlined, color: Color(0xFF1A73E8), size: 16),
        ],
      ),
    );
  }

  Widget _buildDropdownField(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF9AA0A6), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 11, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                if (_isEditing)
                  DropdownButton<String>(
                    value: _selectedGender,
                    isExpanded: true,
                    underline: const SizedBox.shrink(),
                    isDense: true,
                    style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: Color(0xFF202124)),
                    items: _genders.map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
                    onChanged: (v) => setState(() => _selectedGender = v!),
                  )
                else
                  Text(value, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14, color: Color(0xFF202124))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKycItem(String label, String status, IconData statusIcon, Color statusColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(statusIcon, color: statusColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(status, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() => const Divider(height: 1, indent: 48, endIndent: 16);

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1995, 3, 15),
      firstDate: DateTime(1950),
      lastDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
    );
    if (picked != null) {
      _dobController.text = '${picked.day.toString().padLeft(2, '0')} '
          '${['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][picked.month-1]} '
          '${picked.year}';
      setState(() {});
    }
  }

  Future<void> _saveChanges() async {
    setState(() => _isSaving = true);
    await Future.delayed(const Duration(milliseconds: 800));
    final auth = context.read<AuthProvider>();
    final updated = auth.currentUser?.copyWith(
      name: _nameController.text,
      email: _emailController.text,
    );
    if (updated != null) await auth.updateUser(updated);
    setState(() { _isSaving = false; _isEditing = false; });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully!'), backgroundColor: Color(0xFF34A853)),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _addressController.dispose();
    super.dispose();
  }
}
