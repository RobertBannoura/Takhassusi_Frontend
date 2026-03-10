import 'package:flutter/material.dart';

import '../models/admin_role.dart';
import '../models/major.dart';
import '../models/major_cutoff.dart';
import '../models/managed_ad.dart';
import '../models/university.dart';
import '../services/admin_auth_service.dart';
import '../services/admin_content_service.dart';
import '../widgets/major_card.dart';
import '../widgets/university_card.dart';

const List<_ChoiceOption> _tawjihiStreamOptions = [
  _ChoiceOption(en: 'All', ar: 'الكل'),
  _ChoiceOption(en: 'Literary', ar: 'الأدبي'),
  _ChoiceOption(en: 'Scientific', ar: 'العلمي'),
  _ChoiceOption(en: 'Sharia', ar: 'الشرعي'),
  _ChoiceOption(en: 'Entrepreneurship & Business', ar: 'الريادة و الأعمال'),
  _ChoiceOption(en: 'Agricultural', ar: 'الزراعي'),
  _ChoiceOption(en: 'Industrial', ar: 'الصناعي'),
  _ChoiceOption(en: 'Hotel / Hospitality', ar: 'الفندقي'),
  _ChoiceOption(en: 'Home Economics', ar: 'الاقتصاد المنزلي'),
];

const List<_ChoiceOption> _majorCategoryOptions = [
  _ChoiceOption(en: 'Engineering', ar: 'الهندسة'),
  _ChoiceOption(en: 'Medical & Health', ar: 'الطب والعلوم الصحية'),
  _ChoiceOption(en: 'Information Technology', ar: 'تكنولوجيا المعلومات'),
  _ChoiceOption(en: 'Business & Economics', ar: 'الأعمال والاقتصاد'),
  _ChoiceOption(en: 'Arts & Humanities', ar: 'الآداب والعلوم الإنسانية'),
  _ChoiceOption(en: 'Education', ar: 'التربية'),
  _ChoiceOption(en: 'Science', ar: 'العلوم'),
  _ChoiceOption(en: 'Law & Political Science', ar: 'القانون والعلوم السياسية'),
  _ChoiceOption(en: 'Media & Communication', ar: 'الإعلام والاتصال'),
  _ChoiceOption(en: 'Sports & Physical Education', ar: 'الرياضة والتربية الرياضية'),
];

class AdminPortalScreen extends StatelessWidget {
  const AdminPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AdminAuthService();
    final content = AdminContentService();
    return AnimatedBuilder(
      animation: Listenable.merge([auth, content]),
      builder: (context, _) {
        if (!auth.isLoggedIn) return const _AdminLoginView();
        return _AdminDashboardView(auth: auth, content: content);
      },
    );
  }
}

class _AdminLoginView extends StatefulWidget {
  const _AdminLoginView();

  @override
  State<_AdminLoginView> createState() => _AdminLoginViewState();
}

class _AdminLoginViewState extends State<_AdminLoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _auth = AdminAuthService();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Login (No Signup)')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Only admins can login. Admins are created by admins.'),
                const SizedBox(height: 16),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Admin Email',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final ok = _auth.login(
                        email: _emailController.text.trim(),
                        password: _passwordController.text,
                      );
                      if (!ok) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Invalid admin credentials.')),
                        );
                      }
                    },
                    child: const Text('Login as Admin'),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Default: admin@takhassusi.com / Admin@123',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AdminDashboardView extends StatefulWidget {
  final AdminAuthService auth;
  final AdminContentService content;

  const _AdminDashboardView({required this.auth, required this.content});

  @override
  State<_AdminDashboardView> createState() => _AdminDashboardViewState();
}

class _AdminDashboardViewState extends State<_AdminDashboardView> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final admin = widget.auth.currentAdmin!;
    final tabs = <String>['Majors', 'Universities', 'Ads'];
    if (widget.auth.can(AdminPermission.manageAdmins)) tabs.add('Admins');

    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard • ${admin.name} (${admin.role.label})'),
        actions: [
          TextButton(onPressed: widget.auth.logout, child: const Text('Logout')),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(8),
            child: Row(
              children: List.generate(
                tabs.length,
                (index) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(tabs[index]),
                    selected: _tab == index,
                    onSelected: (_) => setState(() => _tab = index),
                  ),
                ),
              ),
            ),
          ),
          Expanded(child: _buildTab(tabs[_tab])),
        ],
      ),
    );
  }

  Widget _buildTab(String tab) {
    switch (tab) {
      case 'Majors':
        return _AdminMajorsTab(auth: widget.auth, content: widget.content);
      case 'Universities':
        return _AdminUniversitiesTab(auth: widget.auth, content: widget.content);
      case 'Ads':
        return _AdminAdsTab(auth: widget.auth, content: widget.content);
      case 'Admins':
        return _AdminsManager(auth: widget.auth);
      default:
        return const SizedBox.shrink();
    }
  }
}

class _AdminMajorsTab extends StatefulWidget {
  final AdminAuthService auth;
  final AdminContentService content;

  const _AdminMajorsTab({required this.auth, required this.content});

  @override
  State<_AdminMajorsTab> createState() => _AdminMajorsTabState();
}

class _AdminMajorsTabState extends State<_AdminMajorsTab> {
  final _searchController = TextEditingController();
  String? _universityId;
  String _degree = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.auth.can(AdminPermission.manageMajors) &&
        !widget.auth.can(AdminPermission.manageCutoffs)) {
      return const Center(child: Text('Not authorized to manage majors/cutoffs.'));
    }

    final majors = widget.content.majors.where((major) {
      final query = _searchController.text.trim().toLowerCase();
      final qMatch = query.isEmpty ||
          major.majorNameEn.toLowerCase().contains(query) ||
          major.majorNameAr.toLowerCase().contains(query) ||
          major.facultyNameEn.toLowerCase().contains(query);
      final uMatch = _universityId == null || major.universityId == _universityId;
      final dMatch = _degree == 'all' || major.degreeType == _degree;
      return qMatch && uMatch && dMatch;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'Search majors...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String?>(
                      initialValue: _universityId,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'University',
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        const DropdownMenuItem(value: null, child: Text('All Universities')),
                        ...widget.content.universities.map(
                          (u) => DropdownMenuItem(value: u.id, child: Text(u.universityNameEn)),
                        ),
                      ],
                      onChanged: (v) => setState(() => _universityId = v),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _degree,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Degree',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'all', child: Text('All')),
                        DropdownMenuItem(value: 'diploma', child: Text('Diploma')),
                        DropdownMenuItem(value: 'bachelor', child: Text('Bachelor')),
                        DropdownMenuItem(value: 'higher_diploma', child: Text('Higher Diploma')),
                        DropdownMenuItem(value: 'master', child: Text('Master')),
                        DropdownMenuItem(value: 'phd', child: Text('PhD')),
                        DropdownMenuItem(value: 'other', child: Text('Other')),
                      ],
                      onChanged: (v) => setState(() => _degree = v ?? 'all'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton.icon(
                  onPressed: () => _showCreateMajorDialog(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Add Major'),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: majors.length,
            itemBuilder: (context, index) {
              final major = majors[index];
              final university = widget.content.universities
                  .firstWhere((u) => u.id == major.universityId, orElse: () => widget.content.universities.first);
              return MajorCard(
                major: major,
                universityName: university.universityNameEn,
                universityNameAr: university.universityNameAr,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => _AdminMajorDetailsScreen(majorId: major.id),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showCreateMajorDialog(BuildContext context) {
    String universityId = widget.content.universities.first.id;
    final majorNameEnController = TextEditingController();
    final majorNameArController = TextEditingController();
    final facultyEnController = TextEditingController();
    final facultyArController = TextEditingController();
    final categoriesEnController = TextEditingController();
    final categoriesArController = TextEditingController();
    String degreeType = 'bachelor';
    String programOptionType = 'major';
    String language = 'english';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Add Major'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: universityId,
                  decoration: const InputDecoration(labelText: 'University'),
                  items: widget.content.universities
                      .map((u) => DropdownMenuItem(value: u.id, child: Text(u.universityNameEn)))
                      .toList(),
                  onChanged: (v) => setState(() => universityId = v ?? universityId),
                ),
                TextField(controller: majorNameEnController, decoration: const InputDecoration(labelText: 'Major Name EN*')),
                TextField(controller: majorNameArController, decoration: const InputDecoration(labelText: 'Major Name AR*')),
                TextField(controller: facultyEnController, decoration: const InputDecoration(labelText: 'Faculty EN')),
                TextField(controller: facultyArController, decoration: const InputDecoration(labelText: 'Faculty AR')),
                DropdownButtonFormField<String>(
                  initialValue: degreeType,
                  decoration: const InputDecoration(labelText: 'Degree Type'),
                  items: const [
                    DropdownMenuItem(value: 'diploma', child: Text('Diploma')),
                    DropdownMenuItem(value: 'bachelor', child: Text('Bachelor')),
                    DropdownMenuItem(value: 'higher_diploma', child: Text('Higher Diploma')),
                    DropdownMenuItem(value: 'master', child: Text('Master')),
                    DropdownMenuItem(value: 'phd', child: Text('PhD')),
                    DropdownMenuItem(value: 'other', child: Text('Other')),
                  ],
                  onChanged: (v) => setState(() => degreeType = v ?? degreeType),
                ),
                DropdownButtonFormField<String>(
                  initialValue: programOptionType,
                  decoration: const InputDecoration(labelText: 'Program Option Type'),
                  items: const [
                    DropdownMenuItem(value: 'major', child: Text('Major')),
                    DropdownMenuItem(value: 'minor', child: Text('Minor')),
                    DropdownMenuItem(value: 'integrated_minor', child: Text('Integrated Minor')),
                  ],
                  onChanged: (v) => setState(() => programOptionType = v ?? programOptionType),
                ),
                DropdownButtonFormField<String>(
                  initialValue: language,
                  decoration: const InputDecoration(labelText: 'Language of Study'),
                  items: const [
                    DropdownMenuItem(value: 'arabic', child: Text('Arabic')),
                    DropdownMenuItem(value: 'english', child: Text('English')),
                    DropdownMenuItem(value: 'both', child: Text('Both')),
                    DropdownMenuItem(value: 'other', child: Text('Other')),
                  ],
                  onChanged: (v) => setState(() => language = v ?? language),
                ),
                TextField(
                  controller: categoriesEnController,
                  decoration: const InputDecoration(labelText: 'Categories EN (comma separated)'),
                ),
                TextField(
                  controller: categoriesArController,
                  decoration: const InputDecoration(labelText: 'Categories AR (comma separated)'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final id = 'maj_${DateTime.now().millisecondsSinceEpoch}';
                widget.content.addMajor(
                  Major(
                    id: id,
                    universityId: universityId,
                    facultyNameEn: facultyEnController.text,
                    facultyNameAr: facultyArController.text,
                    majorNameEn: majorNameEnController.text,
                    majorNameAr: majorNameArController.text,
                    degreeType: degreeType,
                    programOptionType: programOptionType,
                    programOptionTypeAr: programOptionType,
                    languageOfStudy: language,
                    studyPlanLink: '',
                    majorDescriptionEn: '',
                    majorDescriptionAr: '',
                    careerOpportunitiesEn: '',
                    careerOpportunitiesAr: '',
                    categoriesEn: categoriesEnController.text
                        .split(',')
                        .map((e) => e.trim())
                        .where((e) => e.isNotEmpty)
                        .toList(),
                    categoriesAr: categoriesArController.text
                        .split(',')
                        .map((e) => e.trim())
                        .where((e) => e.isNotEmpty)
                        .toList(),
                    createdAt: DateTime.now().toIso8601String(),
                    cutoffs: const [],
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminMajorDetailsScreen extends StatefulWidget {
  final String majorId;

  const _AdminMajorDetailsScreen({required this.majorId});

  @override
  State<_AdminMajorDetailsScreen> createState() => _AdminMajorDetailsScreenState();
}

class _AdminMajorDetailsScreenState extends State<_AdminMajorDetailsScreen> {
  final _content = AdminContentService();
  late Major _major;

  late final TextEditingController _majorNameEnController;
  late final TextEditingController _majorNameArController;
  late final TextEditingController _facultyNameEnController;
  late final TextEditingController _facultyNameArController;
  late final TextEditingController _durationYearsController;
  late final TextEditingController _totalHoursController;
  late final TextEditingController _studyPlanController;
  late final TextEditingController _descriptionEnController;
  late final TextEditingController _descriptionArController;
  late final TextEditingController _careerEnController;
  late final TextEditingController _careerArController;

  late String _degreeType;
  late String _programOptionType;
  late String _languageOfStudy;
  late final List<_EditableCutoff> _editableCutoffs;
  late Set<String> _selectedCategoryEns;

  @override
  void initState() {
    super.initState();
    _major = _content.majors.firstWhere((m) => m.id == widget.majorId);
    _majorNameEnController = TextEditingController(text: _major.majorNameEn);
    _majorNameArController = TextEditingController(text: _major.majorNameAr);
    _facultyNameEnController = TextEditingController(text: _major.facultyNameEn);
    _facultyNameArController = TextEditingController(text: _major.facultyNameAr);
    _durationYearsController = TextEditingController(text: _major.durationYears?.toString() ?? '');
    _totalHoursController = TextEditingController(text: _major.totalHourCredits?.toString() ?? '');
    _studyPlanController = TextEditingController(text: _major.studyPlanLink);
    _descriptionEnController = TextEditingController(text: _major.majorDescriptionEn);
    _descriptionArController = TextEditingController(text: _major.majorDescriptionAr);
    _careerEnController = TextEditingController(text: _major.careerOpportunitiesEn);
    _careerArController = TextEditingController(text: _major.careerOpportunitiesAr);
    _degreeType = _major.degreeType;
    _programOptionType = _major.programOptionType;
    _languageOfStudy = _major.languageOfStudy;
    _editableCutoffs = _major.cutoffs.map(_EditableCutoff.fromModel).toList();
    _selectedCategoryEns = _major.categoriesEn.toSet();
  }

  @override
  void dispose() {
    _majorNameEnController.dispose();
    _majorNameArController.dispose();
    _facultyNameEnController.dispose();
    _facultyNameArController.dispose();
    _durationYearsController.dispose();
    _totalHoursController.dispose();
    _studyPlanController.dispose();
    _descriptionEnController.dispose();
    _descriptionArController.dispose();
    _careerEnController.dispose();
    _careerArController.dispose();
    for (final cutoff in _editableCutoffs) {
      cutoff.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uni = _content.universities.firstWhere((u) => u.id == _major.universityId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Major Details Editor'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          const SizedBox(width: 4),
          ElevatedButton(onPressed: _saveAllChanges, child: const Text('Save')),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MajorCard(
              major: _major,
              universityName: uni.universityNameEn,
              universityNameAr: uni.universityNameAr,
              onTap: () {},
            ),
            const SizedBox(height: 12),

            _sectionTitle('Core Fields (majors table)'),
            TextField(controller: _majorNameEnController, decoration: const InputDecoration(labelText: 'major_name_en *')),
            TextField(controller: _majorNameArController, decoration: const InputDecoration(labelText: 'major_name_ar *')),
            TextField(controller: _facultyNameEnController, decoration: const InputDecoration(labelText: 'faculty_name_en')),
            TextField(controller: _facultyNameArController, decoration: const InputDecoration(labelText: 'faculty_name_ar')),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _degreeType,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'degree_type'),
                    items: const [
                      DropdownMenuItem(value: 'diploma', child: Text('diploma')),
                      DropdownMenuItem(value: 'bachelor', child: Text('bachelor')),
                      DropdownMenuItem(value: 'higher_diploma', child: Text('higher_diploma')),
                      DropdownMenuItem(value: 'master', child: Text('master')),
                      DropdownMenuItem(value: 'phd', child: Text('phd')),
                      DropdownMenuItem(value: 'other', child: Text('other')),
                    ],
                    onChanged: (v) => setState(() => _degreeType = v ?? _degreeType),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _programOptionType,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'program_option_type'),
                    items: const [
                      DropdownMenuItem(value: 'major', child: Text('major')),
                      DropdownMenuItem(value: 'minor', child: Text('minor')),
                      DropdownMenuItem(value: 'integrated_minor', child: Text('integrated_minor')),
                    ],
                    onChanged: (v) => setState(() => _programOptionType = v ?? _programOptionType),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _durationYearsController,
                    decoration: const InputDecoration(labelText: 'duration_years'),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _totalHoursController,
                    decoration: const InputDecoration(labelText: 'total_hour_credits'),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _languageOfStudy,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'language_of_study'),
              items: const [
                DropdownMenuItem(value: 'arabic', child: Text('arabic')),
                DropdownMenuItem(value: 'english', child: Text('english')),
                DropdownMenuItem(value: 'both', child: Text('both')),
                DropdownMenuItem(value: 'other', child: Text('other')),
              ],
              onChanged: (v) => setState(() => _languageOfStudy = v ?? _languageOfStudy),
            ),
            TextField(controller: _studyPlanController, decoration: const InputDecoration(labelText: 'study_plan_link')),
            TextField(controller: _descriptionEnController, decoration: const InputDecoration(labelText: 'major_description_en')),
            TextField(controller: _descriptionArController, decoration: const InputDecoration(labelText: 'major_description_ar')),
            TextField(controller: _careerEnController, decoration: const InputDecoration(labelText: 'career_opportunities_en')),
            TextField(controller: _careerArController, decoration: const InputDecoration(labelText: 'career_opportunities_ar')),

            const SizedBox(height: 16),
            _sectionTitle('Categories (major_categories table)'),
            _buildCheckboxChoiceGroup(
              options: _majorCategoryOptions,
              selectedEns: _selectedCategoryEns,
              onChanged: (next) => setState(() => _selectedCategoryEns = next),
            ),

            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionTitle('Cutoffs (major_cutoffs table)'),
                OutlinedButton.icon(
                  onPressed: _addCutoffInline,
                  icon: const Icon(Icons.add),
                  label: const Text('Add cutoff'),
                ),
              ],
            ),
            ..._editableCutoffs.map((cutoff) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(bottom: 6),
                        child: Text(
                          'Tawjihi Streams',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      _buildCheckboxChoiceGroup(
                        options: _tawjihiStreamOptions,
                        selectedEns: cutoff.selectedStreamEns,
                        includeAllBehavior: true,
                        onChanged: (next) => setState(() => cutoff.selectedStreamEns = next),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: cutoff.cutoffAverageController,
                        decoration: const InputDecoration(labelText: 'cutoff_average (0-100)'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                      TextField(
                        controller: cutoff.regularHrController,
                        decoration: const InputDecoration(labelText: 'regular_credit_hour_price'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                      TextField(
                        controller: cutoff.firstSemController,
                        decoration: const InputDecoration(labelText: 'first_semester_year1_tuition'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                      TextField(
                        controller: cutoff.parallelCutoffController,
                        decoration: const InputDecoration(labelText: 'parallel_admission_cutoff (0-100)'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                      TextField(
                        controller: cutoff.parallelHrController,
                        decoration: const InputDecoration(labelText: 'parallel_credit_hour_price'),
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      ),
                      DropdownButtonFormField<String>(
                        initialValue: cutoff.currency,
                        isExpanded: true,
                        decoration: const InputDecoration(labelText: 'currency'),
                        items: const [
                          DropdownMenuItem(value: 'NIS', child: Text('NIS')),
                          DropdownMenuItem(value: 'USD', child: Text('USD')),
                          DropdownMenuItem(value: 'JOD', child: Text('JOD')),
                        ],
                        onChanged: (v) => cutoff.currency = v ?? cutoff.currency,
                      ),
                    ],
                  ),
                ),
              );
            }),

            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveAllChanges,
                    child: const Text('Save all changes'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _addCutoffInline() {
    setState(() {
      _editableCutoffs.add(
        _EditableCutoff.fromModel(
          MajorCutoff(
            id: 'cut_${DateTime.now().millisecondsSinceEpoch}',
            majorId: _major.id,
            tawjihiStreamEn: '',
            tawjihiStreamAr: '',
            currency: 'NIS',
            createdAt: DateTime.now().toIso8601String(),
          ),
        ),
      );
    });
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
      ),
    );
  }

  Widget _buildCheckboxChoiceGroup({
    required List<_ChoiceOption> options,
    required Set<String> selectedEns,
    required ValueChanged<Set<String>> onChanged,
    bool includeAllBehavior = false,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth > 700
            ? (constraints.maxWidth - 24) / 3
            : constraints.maxWidth > 420
                ? (constraints.maxWidth - 12) / 2
                : constraints.maxWidth;
        return Wrap(
          spacing: 12,
          runSpacing: 10,
          children: options.map((option) {
            final selected = selectedEns.contains(option.en);
            return SizedBox(
              width: cardWidth,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  final next = {...selectedEns};
                  if (selected) {
                    next.remove(option.en);
                  } else {
                    if (includeAllBehavior && option.en == 'All') {
                      next
                        ..clear()
                        ..add('All');
                    } else {
                      if (includeAllBehavior) {
                        next.remove('All');
                      }
                      next.add(option.en);
                    }
                  }
                  onChanged(next);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 140),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? Colors.blue.shade50 : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selected ? Colors.blue.shade400 : Colors.grey.shade300,
                    ),
                  ),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selected,
                        onChanged: (_) {
                          final next = {...selectedEns};
                          if (selected) {
                            next.remove(option.en);
                          } else {
                            if (includeAllBehavior && option.en == 'All') {
                              next
                                ..clear()
                                ..add('All');
                            } else {
                              if (includeAllBehavior) next.remove('All');
                              next.add(option.en);
                            }
                          }
                          onChanged(next);
                        },
                      ),
                      Expanded(
                        child: Text(
                          option.en,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  void _saveAllChanges() {
    final updatedMajor = Major(
      id: _major.id,
      universityId: _major.universityId,
      facultyNameEn: _facultyNameEnController.text,
      facultyNameAr: _facultyNameArController.text,
      majorNameEn: _majorNameEnController.text,
      majorNameAr: _majorNameArController.text,
      degreeType: _degreeType,
      programOptionType: _programOptionType,
      programOptionTypeAr: _programOptionType,
      durationYears: double.tryParse(_durationYearsController.text),
      languageOfStudy: _languageOfStudy,
      totalHourCredits: double.tryParse(_totalHoursController.text),
      studyPlanLink: _studyPlanController.text,
      majorDescriptionEn: _descriptionEnController.text,
      majorDescriptionAr: _descriptionArController.text,
      careerOpportunitiesEn: _careerEnController.text,
      careerOpportunitiesAr: _careerArController.text,
      categoriesEn: _selectedCategoryEns.toList(),
      categoriesAr: _selectedCategoryEns
          .map((en) => _majorCategoryOptions.firstWhere((e) => e.en == en, orElse: () => _ChoiceOption(en: en, ar: en)).ar)
          .toList(),
      createdAt: _major.createdAt,
      updatedAt: DateTime.now().toIso8601String(),
      cutoffs: _major.cutoffs,
    );

    _content.updateMajor(updatedMajor);

    for (final cutoff in _editableCutoffs) {
      final selectedStreams = cutoff.selectedStreamEns.isEmpty ? <String>{'All'} : cutoff.selectedStreamEns;
      var index = 0;
      for (final streamEn in selectedStreams) {
        final streamOption = _tawjihiStreamOptions.firstWhere(
          (e) => e.en == streamEn,
          orElse: () => _ChoiceOption(en: streamEn, ar: streamEn),
        );
        _content.updateMajorCutoff(
          majorId: _major.id,
          cutoff: MajorCutoff(
            id: index == 0 ? cutoff.id : '${cutoff.id}_$index',
            majorId: _major.id,
            tawjihiStreamEn: streamOption.en,
            tawjihiStreamAr: streamOption.ar,
            cutoffAverage: double.tryParse(cutoff.cutoffAverageController.text),
            regularCreditHourPrice: double.tryParse(cutoff.regularHrController.text),
            firstSemesterYear1Tuition: double.tryParse(cutoff.firstSemController.text),
            parallelAdmissionCutoff: double.tryParse(cutoff.parallelCutoffController.text),
            parallelCreditHourPrice: double.tryParse(cutoff.parallelHrController.text),
            currency: cutoff.currency,
            createdAt: cutoff.createdAt,
            updatedAt: DateTime.now().toIso8601String(),
          ),
        );
        index++;
      }
    }

    _major = _content.majors.firstWhere((m) => m.id == _major.id);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Major details updated successfully.')),
      );
    }
  }
}

class _EditableCutoff {
  final String id;
  final String createdAt;
  String currency;
  Set<String> selectedStreamEns;
  final TextEditingController cutoffAverageController;
  final TextEditingController regularHrController;
  final TextEditingController firstSemController;
  final TextEditingController parallelCutoffController;
  final TextEditingController parallelHrController;

  _EditableCutoff({
    required this.id,
    required this.createdAt,
    required this.currency,
    required this.selectedStreamEns,
    required this.cutoffAverageController,
    required this.regularHrController,
    required this.firstSemController,
    required this.parallelCutoffController,
    required this.parallelHrController,
  });

  factory _EditableCutoff.fromModel(MajorCutoff cutoff) {
    return _EditableCutoff(
      id: cutoff.id,
      createdAt: cutoff.createdAt,
      currency: cutoff.currency,
      selectedStreamEns: {cutoff.tawjihiStreamEn.isEmpty ? 'All' : cutoff.tawjihiStreamEn},
      cutoffAverageController: TextEditingController(text: cutoff.cutoffAverage?.toString() ?? ''),
      regularHrController: TextEditingController(text: cutoff.regularCreditHourPrice?.toString() ?? ''),
      firstSemController: TextEditingController(text: cutoff.firstSemesterYear1Tuition?.toString() ?? ''),
      parallelCutoffController: TextEditingController(text: cutoff.parallelAdmissionCutoff?.toString() ?? ''),
      parallelHrController: TextEditingController(text: cutoff.parallelCreditHourPrice?.toString() ?? ''),
    );
  }

  void dispose() {
    cutoffAverageController.dispose();
    regularHrController.dispose();
    firstSemController.dispose();
    parallelCutoffController.dispose();
    parallelHrController.dispose();
  }
}

class _ChoiceOption {
  final String en;
  final String ar;

  const _ChoiceOption({required this.en, required this.ar});
}

class _AdminUniversitiesTab extends StatefulWidget {
  final AdminAuthService auth;
  final AdminContentService content;

  const _AdminUniversitiesTab({required this.auth, required this.content});

  @override
  State<_AdminUniversitiesTab> createState() => _AdminUniversitiesTabState();
}

class _AdminUniversitiesTabState extends State<_AdminUniversitiesTab> {
  final _searchController = TextEditingController();
  String? _city;
  String? _type;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.auth.can(AdminPermission.manageUniversities)) {
      return const Center(child: Text('Not authorized to manage universities.'));
    }

    final cities = widget.content.universities.map((u) => u.cityEn).toSet().toList()..sort();
    final types = widget.content.universities.map((u) => u.universityType).toSet().toList()..sort();

    final universities = widget.content.universities.where((u) {
      final query = _searchController.text.trim().toLowerCase();
      final qMatch = query.isEmpty ||
          u.universityNameEn.toLowerCase().contains(query) ||
          u.universityNameAr.toLowerCase().contains(query) ||
          u.cityEn.toLowerCase().contains(query);
      final cMatch = _city == null || _city == u.cityEn;
      final tMatch = _type == null || _type == u.universityType;
      return qMatch && cMatch && tMatch;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'Search universities...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String?>(
                      initialValue: _city,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'City', border: OutlineInputBorder()),
                      items: [
                        const DropdownMenuItem(value: null, child: Text('All Cities')),
                        ...cities.map((city) => DropdownMenuItem(value: city, child: Text(city))),
                      ],
                      onChanged: (v) => setState(() => _city = v),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<String?>(
                      initialValue: _type,
                      isExpanded: true,
                      decoration: const InputDecoration(labelText: 'Type', border: OutlineInputBorder()),
                      items: [
                        const DropdownMenuItem(value: null, child: Text('All Types')),
                        ...types.map((type) => DropdownMenuItem(value: type, child: Text(type))),
                      ],
                      onChanged: (v) => setState(() => _type = v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton.icon(
                  onPressed: () => _showCreateUniversityDialog(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Add University'),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: universities.length,
            itemBuilder: (context, index) {
              final university = universities[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: UniversityCard(
                  university: university,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => _AdminUniversityDetailsScreen(universityId: university.id),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _showCreateUniversityDialog(BuildContext context) {
    final nameEn = TextEditingController();
    final nameAr = TextEditingController();
    final cityEn = TextEditingController();
    final cityAr = TextEditingController();
    final website = TextEditingController();
    final descEn = TextEditingController();
    final descAr = TextEditingController();
    final logoPath = TextEditingController(text: 'assets/images/placeholder.png');
    final email = TextEditingController();
    final phone = TextEditingController();
    String universityType = 'other';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text('Add University'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameEn, decoration: const InputDecoration(labelText: 'university_name_en*')),
                TextField(controller: nameAr, decoration: const InputDecoration(labelText: 'university_name_ar*')),
                TextField(controller: cityEn, decoration: const InputDecoration(labelText: 'city_en')),
                TextField(controller: cityAr, decoration: const InputDecoration(labelText: 'city_ar')),
                TextField(controller: website, decoration: const InputDecoration(labelText: 'official_website')),
                TextField(controller: descEn, decoration: const InputDecoration(labelText: 'description_en')),
                TextField(controller: descAr, decoration: const InputDecoration(labelText: 'description_ar')),
                TextField(controller: logoPath, decoration: const InputDecoration(labelText: 'logo_path')),
                TextField(controller: email, decoration: const InputDecoration(labelText: 'contact_email')),
                TextField(controller: phone, decoration: const InputDecoration(labelText: 'contact_phone')),
                DropdownButtonFormField<String>(
                  initialValue: universityType,
                  decoration: const InputDecoration(labelText: 'university_type'),
                  items: const [
                    DropdownMenuItem(value: 'public', child: Text('public')),
                    DropdownMenuItem(value: 'private', child: Text('private')),
                    DropdownMenuItem(value: 'government', child: Text('government')),
                    DropdownMenuItem(value: 'community', child: Text('community')),
                    DropdownMenuItem(value: 'technical', child: Text('technical')),
                    DropdownMenuItem(value: 'other', child: Text('other')),
                  ],
                  onChanged: (v) => setStateDialog(() => universityType = v ?? universityType),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final id = DateTime.now().millisecondsSinceEpoch.toString();
                widget.content.addUniversity(
                  University(
                    id: id,
                    universityNameEn: nameEn.text,
                    universityNameAr: nameAr.text,
                    cityEn: cityEn.text,
                    cityAr: cityAr.text,
                    officialWebsite: website.text,
                    descriptionEn: descEn.text,
                    descriptionAr: descAr.text,
                    logoPath: logoPath.text,
                    contactEmail: email.text,
                    contactPhone: phone.text,
                    universityType: universityType,
                    createdAt: DateTime.now().toIso8601String(),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminUniversityDetailsScreen extends StatefulWidget {
  final String universityId;

  const _AdminUniversityDetailsScreen({required this.universityId});

  @override
  State<_AdminUniversityDetailsScreen> createState() => _AdminUniversityDetailsScreenState();
}

class _AdminUniversityDetailsScreenState extends State<_AdminUniversityDetailsScreen> {
  final _content = AdminContentService();

  @override
  Widget build(BuildContext context) {
    final university = _content.universities.firstWhere((u) => u.id == widget.universityId);
    final majors = _content.majors.where((m) => m.universityId == university.id).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('University Details (Edit)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _showEditUniversityDialog(context, university),
          ),
          IconButton(
            icon: const Icon(Icons.playlist_add),
            onPressed: () => _showQuickAddMajor(context, university.id),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UniversityCard(university: university, onTap: () {}),
            const SizedBox(height: 12),
            Text('Majors in this university (${majors.length})', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...majors.map(
              (major) => Card(
                child: ListTile(
                  title: Text(major.majorNameEn),
                  subtitle: Text('${major.degreeType} • ${major.cutoffs.length} cutoffs'),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => _AdminMajorDetailsScreen(majorId: major.id)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditUniversityDialog(BuildContext context, University university) {
    final nameEn = TextEditingController(text: university.universityNameEn);
    final nameAr = TextEditingController(text: university.universityNameAr);
    final cityEn = TextEditingController(text: university.cityEn);
    final cityAr = TextEditingController(text: university.cityAr);
    final website = TextEditingController(text: university.officialWebsite);
    final descEn = TextEditingController(text: university.descriptionEn);
    final descAr = TextEditingController(text: university.descriptionAr);
    final logoPath = TextEditingController(text: university.logoPath);
    final email = TextEditingController(text: university.contactEmail);
    final phone = TextEditingController(text: university.contactPhone);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit University Fields'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nameEn, decoration: const InputDecoration(labelText: 'university_name_en')),
              TextField(controller: nameAr, decoration: const InputDecoration(labelText: 'university_name_ar')),
              TextField(controller: cityEn, decoration: const InputDecoration(labelText: 'city_en')),
              TextField(controller: cityAr, decoration: const InputDecoration(labelText: 'city_ar')),
              TextField(controller: website, decoration: const InputDecoration(labelText: 'official_website')),
              TextField(controller: descEn, decoration: const InputDecoration(labelText: 'description_en')),
              TextField(controller: descAr, decoration: const InputDecoration(labelText: 'description_ar')),
              TextField(controller: logoPath, decoration: const InputDecoration(labelText: 'logo_path')),
              TextField(controller: email, decoration: const InputDecoration(labelText: 'contact_email')),
              TextField(controller: phone, decoration: const InputDecoration(labelText: 'contact_phone')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              _content.updateUniversity(
                University(
                  id: university.id,
                  universityNameEn: nameEn.text,
                  universityNameAr: nameAr.text,
                  cityEn: cityEn.text,
                  cityAr: cityAr.text,
                  officialWebsite: website.text,
                  descriptionEn: descEn.text,
                  descriptionAr: descAr.text,
                  logoPath: logoPath.text,
                  contactEmail: email.text,
                  contactPhone: phone.text,
                  universityType: university.universityType,
                  foundedYear: university.foundedYear,
                  studentCount: university.studentCount,
                  globalRanking: university.globalRanking,
                  localRanking: university.localRanking,
                  createdAt: university.createdAt,
                  updatedAt: DateTime.now().toIso8601String(),
                ),
              );
              setState(() {});
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showQuickAddMajor(BuildContext context, String universityId) {
    final majorNameEn = TextEditingController();
    final majorNameAr = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Major to this University'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: majorNameEn, decoration: const InputDecoration(labelText: 'major_name_en')),
            TextField(controller: majorNameAr, decoration: const InputDecoration(labelText: 'major_name_ar')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final id = 'maj_${DateTime.now().millisecondsSinceEpoch}';
              _content.addMajor(
                Major(
                  id: id,
                  universityId: universityId,
                  facultyNameEn: '',
                  facultyNameAr: '',
                  majorNameEn: majorNameEn.text,
                  majorNameAr: majorNameAr.text,
                  degreeType: 'bachelor',
                  programOptionType: 'major',
                  programOptionTypeAr: 'major',
                  languageOfStudy: 'english',
                  studyPlanLink: '',
                  majorDescriptionEn: '',
                  majorDescriptionAr: '',
                  careerOpportunitiesEn: '',
                  careerOpportunitiesAr: '',
                  createdAt: DateTime.now().toIso8601String(),
                  cutoffs: const [],
                ),
              );
              setState(() {});
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

class _AdminAdsTab extends StatelessWidget {
  final AdminAuthService auth;
  final AdminContentService content;

  const _AdminAdsTab({required this.auth, required this.content});

  @override
  Widget build(BuildContext context) {
    if (!auth.can(AdminPermission.manageAds) && !auth.can(AdminPermission.viewOwnAds)) {
      return const Center(child: Text('Not authorized to manage ads.'));
    }
    final adminId = auth.currentAdmin!.id;
    final visibleAds = auth.can(AdminPermission.manageAds) ? content.ads : content.adsForAdmin(adminId);

    return Column(
      children: [
        if (auth.can(AdminPermission.manageAds))
          Padding(
            padding: const EdgeInsets.all(12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ElevatedButton.icon(
                onPressed: () => _createAd(context, adminId),
                icon: const Icon(Icons.add),
                label: const Text('Create ad'),
              ),
            ),
          ),
        Expanded(
          child: ListView.builder(
            itemCount: visibleAds.length,
            itemBuilder: (context, index) {
              final ad = visibleAds[index];
              return ListTile(
                title: Text(ad.title),
                subtitle: Text('Status: ${ad.status} • Impressions: ${ad.impressions} • Clicks: ${ad.clicks}'),
              );
            },
          ),
        ),
      ],
    );
  }

  void _createAd(BuildContext context, String adminId) {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Create ad'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Title')),
            TextField(controller: descController, decoration: const InputDecoration(labelText: 'Description')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              content.addOrUpdateAd(
                ManagedAd(
                  id: 'ad_${DateTime.now().millisecondsSinceEpoch}',
                  title: titleController.text,
                  description: descController.text,
                  status: 'active',
                  createdByAdminId: adminId,
                  createdAt: DateTime.now(),
                ),
              );
              Navigator.pop(context);
            },
            child: const Text('Publish'),
          ),
        ],
      ),
    );
  }
}

class _AdminsManager extends StatelessWidget {
  final AdminAuthService auth;

  const _AdminsManager({required this.auth});

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    String selectedRole = AdminRole.contentEditor.key;

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          StatefulBuilder(
            builder: (context, setState) => Column(
              children: [
                TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Name')),
                const SizedBox(height: 8),
                TextField(controller: emailController, decoration: const InputDecoration(labelText: 'Email')),
                const SizedBox(height: 8),
                TextField(controller: passwordController, decoration: const InputDecoration(labelText: 'Password')),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: selectedRole,
                  items: AdminRole.defaults
                      .map((r) => DropdownMenuItem(value: r.key, child: Text(r.label)))
                      .toList(),
                  onChanged: (v) => setState(() => selectedRole = v ?? selectedRole),
                  decoration: const InputDecoration(labelText: 'Role'),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      final err = auth.createAdmin(
                        name: nameController.text,
                        email: emailController.text,
                        password: passwordController.text,
                        roleKey: selectedRole,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(err ?? 'Admin created successfully')),
                      );
                    },
                    child: const Text('Create admin'),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 24),
          Expanded(
            child: ListView(
              children: auth.admins
                  .map((a) => ListTile(
                        title: Text(a.name),
                        subtitle: Text('${a.email} • ${a.role.label}'),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}