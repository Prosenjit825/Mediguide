import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const brand = Color(0xFF087A52);
const navy = Color(0xFF123B5D);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MediguideApp());
}

class MediguideApp extends StatelessWidget {
  const MediguideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mediguide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: brand),
        scaffoldBackgroundColor: const Color(0xFFF5F8F7),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: navy,
          centerTitle: false,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFDCE7E2)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFDCE7E2)),
          ),
        ),
      ),
      home: const RoleSelectionPage(),
    );
  }
}

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final roles = [
      (
      'Patient',
      Icons.personal_injury_outlined,
      'Find doctors and book appointments',
      ),
      (
      'Doctor / Clinic',
      Icons.medical_services_outlined,
      'Manage profile, schedule and patients',
      ),
      (
      'Super Admin',
      Icons.admin_panel_settings_outlined,
      'Manage users and verify providers',
      ),
      (
      'Government',
      Icons.account_balance_outlined,
      'Review compliance and reports',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const SizedBox(height: 24),
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: brand.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.health_and_safety,
                    color: brand,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'Mediguide',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w800,
                    color: navy,
                  ),
                ),
                const Text(
                  'Doctor Appointment & Clinic Finder',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Healthcare access, made easier',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: brand, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 34),
                const Text(
                  'Continue as',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 14),
                ...roles.map(
                      (r) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: const BorderSide(color: Color(0xFFE2ECE7)),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: brand.withValues(alpha: 0.1),
                          child: Icon(r.$2, color: brand),
                        ),
                        title: Text(
                          r.$1,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(r.$3),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => LoginPage(role: r.$1),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Demo version • Data is stored locally on this device',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.black45),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  final String role;
  const LoginPage({super.key, required this.role});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  void _submit() {
    final trimmedName = nameController.text.trim();
    final trimmedEmail = emailController.text.trim();
    final emailValid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(trimmedEmail);

    if (trimmedName.isEmpty || !emailValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your full name and a valid email address.'),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardPage(
          role: widget.role,
          userName: trimmedName,
          userEmail: trimmedEmail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.role} Login')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: ListView(
            padding: const EdgeInsets.all(24),
            shrinkWrap: true,
            children: [
              const Icon(Icons.lock_person_outlined, size: 58, color: brand),
              const SizedBox(height: 20),
              Text(
                'Welcome to Mediguide',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                onSubmitted: (_) => _submit(),
                decoration: const InputDecoration(
                  labelText: 'Email address',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: brand,
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: _submit,
                child: const Text('Continue'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Back to roles'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Doctor {
  final String name;
  final String qualifications;
  final String specialty;
  final String clinic;
  final String location;
  final String schedule;
  final String experience;
  final double fee;

  const Doctor({
    required this.name,
    required this.qualifications,
    required this.specialty,
    required this.clinic,
    required this.location,
    required this.schedule,
    required this.experience,
    required this.fee,
  });
}

const doctors = [
  Doctor(
    name: 'Dr. Farhana Rahman',
    qualifications: 'MBBS, FCPS (Cardiology)',
    specialty: 'Cardiology',
    clinic: 'Sylhet Heart Clinic',
    location: 'Zindabazar, Sylhet',
    schedule: 'Sat–Thu • 4:00 PM – 8:00 PM',
    experience: '12 years',
    fee: 800,
  ),
  Doctor(
    name: 'Dr. Mahmud Hasan',
    qualifications: 'MBBS, MD (Internal Medicine)',
    specialty: 'Medicine',
    clinic: 'Medicare Diagnostic Centre',
    location: 'Ambarkhana, Sylhet',
    schedule: 'Sun–Thu • 5:00 PM – 9:00 PM',
    experience: '9 years',
    fee: 600,
  ),
  Doctor(
    name: 'Dr. Nusrat Jahan',
    qualifications: 'MBBS, DDV (Dermatology)',
    specialty: 'Dermatology',
    clinic: 'Popular Medical Centre',
    location: 'Subidbazar, Sylhet',
    schedule: 'Sat, Mon, Wed • 3:00 PM – 7:00 PM',
    experience: '7 years',
    fee: 700,
  ),
  Doctor(
    name: 'Dr. Tanvir Ahmed',
    qualifications: 'MBBS, DCH, FCPS (Paediatrics)',
    specialty: 'Child Specialist',
    clinic: 'North East Medical Clinic',
    location: 'Kumarpara, Sylhet',
    schedule: 'Sat–Wed • 11:00 AM – 2:30 PM',
    experience: '15 years',
    fee: 900,
  ),
  Doctor(
    name: 'Dr. Saif Uddin',
    qualifications: 'MBBS, MS (Orthopedics)',
    specialty: 'Orthopedics',
    clinic: 'City Care Hospital',
    location: 'Mirabazar, Sylhet',
    schedule: 'Sun, Tue, Thu • 4:30 PM – 8:30 PM',
    experience: '10 years',
    fee: 750,
  ),
];

class DashboardPage extends StatefulWidget {
  final String role;
  final String userName;
  final String userEmail;

  const DashboardPage({
    super.key,
    required this.role,
    required this.userName,
    required this.userEmail,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int tab = 0;
  String search = '';
  String specialty = 'All';
  List<String> bookings = [];
  final searchController = TextEditingController();

  String get _bookingStorageKey =>
      'bookings_${widget.role}_${widget.userEmail.toLowerCase()}';

  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _loadBookings() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_bookingStorageKey) ?? [];
    if (!mounted) return;
    setState(() => bookings = saved);
  }

  Future<void> _book(Doctor d) async {
    final slot = await showDialog<String>(
      context: context,
      builder: (ctx) {
        String selected = '10:00 AM';
        return StatefulBuilder(
          builder: (ctx, setD) => AlertDialog(
            title: Text('Book ${d.name}'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${d.clinic} (${d.location})'),
                const SizedBox(height: 4),
                Text(
                  d.schedule,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: selected,
                  decoration: const InputDecoration(labelText: 'Select a time slot'),
                  items: ['10:00 AM', '11:30 AM', '02:00 PM', '04:30 PM']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setD(() => selected = v);
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: brand),
                onPressed: () => Navigator.pop(ctx, selected),
                child: const Text('Confirm'),
              ),
            ],
          ),
        );
      },
    );

    if (slot == null) return;

    final serial = bookings.length + 1;
    final item =
        'Serial #$serial • ${d.name} • ${d.specialty} • $slot • ${d.clinic} (${d.location})';
    final prefs = await SharedPreferences.getInstance();
    final updated = [...bookings, item];
    await prefs.setStringList(_bookingStorageKey, updated);

    if (!mounted) return;
    setState(() {
      bookings = updated;
      tab = 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Appointment confirmed (Serial #$serial).')),
    );
  }

  Future<void> _removeBooking(int index) async {
    final prefs = await SharedPreferences.getInstance();
    final updated = [...bookings]..removeAt(index);
    await prefs.setStringList(_bookingStorageKey, updated);
    if (!mounted) return;
    setState(() => bookings = updated);
  }

  @override
  Widget build(BuildContext context) {
    final isPatient = widget.role == 'Patient';

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.health_and_safety, color: brand),
            SizedBox(width: 8),
            Text('Mediguide', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showAboutDialog(
              context: context,
              applicationName: 'Mediguide',
              applicationVersion: '1.0.0',
              children: const [
                Text('Doctor Appointment & Clinic Finder demo.'),
              ],
            ),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),
      body: isPatient
          ? IndexedStack(
        index: tab,
        children: [_patientHome(), _appointments(), _profile()],
      )
          : _roleDashboard(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Appointments',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _patientHome() {
    final q = search.trim().toLowerCase();
    final filtered = doctors.where((d) {
      final matchesSpecialty = specialty == 'All' || d.specialty == specialty;
      final hay =
      '${d.name} ${d.qualifications} ${d.specialty} ${d.clinic} ${d.location} ${d.schedule}'
          .toLowerCase();
      return matchesSpecialty && (q.isEmpty || hay.contains(q));
    }).toList();

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          'Hello, ${widget.userName} 👋',
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        const Text('Find the right doctor for your health needs.'),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: brand,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(Icons.health_and_safety, color: Colors.white, size: 42),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your health, our priority',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Search doctors, check chamber times and book a slot.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          controller: searchController,
          onChanged: (v) => setState(() => search = v),
          decoration: const InputDecoration(
            hintText: 'Search doctor, clinic or location',
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'Specialties',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 42,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              'All',
              'Cardiology',
              'Medicine',
              'Dermatology',
              'Child Specialist',
              'Orthopedics',
            ]
                .map(
                  (s) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(s),
                  selected: specialty == s,
                  onSelected: (_) => setState(() => specialty = s),
                ),
              ),
            )
                .toList(),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Available doctors',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              '${filtered.length} found',
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...filtered.map(_doctorCard),
        if (filtered.isEmpty)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: Text('No doctors match your search.')),
          ),
      ],
    );
  }

  Widget _doctorCard(Doctor d) => Card(
    color: Colors.white,
    elevation: 0,
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: Color(0xFFE1EAE5)),
    ),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: brand.withValues(alpha: 0.1),
                child: const Icon(Icons.person, color: brand),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      '${d.specialty} • ${d.qualifications}',
                      style: const TextStyle(
                        color: brand,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.verified, color: Colors.blue, size: 20),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${d.clinic} • ${d.location}',
            style: const TextStyle(color: Colors.black87),
          ),
          const SizedBox(height: 2),
          Text(
            'Chamber: ${d.schedule}',
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 2),
          Text(
            '${d.experience} experience  •  Consultation fee ৳${d.fee.toStringAsFixed(0)}',
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(backgroundColor: brand),
              onPressed: () => _book(d),
              icon: const Icon(Icons.calendar_month, size: 18),
              label: const Text('Book appointment'),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _appointments() => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text(
        'My Appointments',
        style: TextStyle(
          fontSize: 23,
          fontWeight: FontWeight.bold,
          color: navy,
        ),
      ),
      const SizedBox(height: 12),
      if (bookings.isEmpty)
        const Card(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              children: [
                Icon(Icons.event_busy, size: 42, color: Colors.black38),
                SizedBox(height: 8),
                Text(
                  'No appointments yet. Search for a doctor and book a slot.',
                ),
              ],
            ),
          ),
        )
      else
        ...bookings.asMap().entries.map(
              (e) => Card(
            color: Colors.white,
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.event_available),
              ),
              title: Text(e.value.split(' • ').take(2).join(' • ')),
              subtitle: Text(e.value),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _removeBooking(e.key),
              ),
            ),
          ),
        ),
    ],
  );

  Widget _profile() => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const CircleAvatar(radius: 38, child: Icon(Icons.person, size: 42)),
      const SizedBox(height: 12),
      Text(
        widget.userName,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
      ),
      Text(
        '${widget.role} • ${widget.userEmail}',
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.black54),
      ),
      const SizedBox(height: 20),
      const Card(
        child: ListTile(
          leading: Icon(Icons.shield_outlined),
          title: Text('Account type'),
          subtitle: Text('Local demo account'),
        ),
      ),
      Card(
        child: ListTile(
          leading: const Icon(Icons.logout),
          title: const Text('Sign out'),
          onTap: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const RoleSelectionPage()),
                (_) => false,
          ),
        ),
      ),
    ],
  );

  Widget _roleDashboard() {
    final admin = widget.role == 'Super Admin';
    final government = widget.role == 'Government';
    final items = admin
        ? [
      (
      'Manage users',
      Icons.people_alt_outlined,
      'Review patient, doctor and clinic accounts',
      ),
      (
      'Verify doctors / clinics',
      Icons.verified_user_outlined,
      'Review provider registration details',
      ),
      (
      'Manage specialties & locations',
      Icons.location_city_outlined,
      'Maintain service categories',
      ),
      (
      'Appointments & analytics',
      Icons.analytics_outlined,
      'Monitor booking activity',
      ),
      (
      'Disputes and audit logs',
      Icons.policy_outlined,
      'Review reports and system activity',
      ),
    ]
        : government
        ? [
      (
      'BMDC registration audit',
      Icons.fact_check_outlined,
      'Review doctor registration information',
      ),
      (
      'Healthcare analytics',
      Icons.query_stats_outlined,
      'View healthcare service statistics',
      ),
      (
      'Compliance reports',
      Icons.description_outlined,
      'Review compliance and reports',
      ),
      (
      'Health regulations',
      Icons.gavel_outlined,
      'Monitor regulatory requirements',
      ),
    ]
        : [
      (
      'My doctor profile',
      Icons.person_outline,
      'Manage qualifications and experience',
      ),
      (
      'Clinic / chamber',
      Icons.local_hospital_outlined,
      'Manage clinic address and directions',
      ),
      (
      'Schedule & serial slots',
      Icons.calendar_month_outlined,
      'Set availability and daily serials',
      ),
      (
      'Appointment list',
      Icons.list_alt_outlined,
      'View upcoming patient bookings',
      ),
      (
      'Consultation status',
      Icons.medical_information_outlined,
      'Update patient consultation status',
      ),
      (
      'Feedback & ratings',
      Icons.star_outline,
      'Review patient feedback',
      ),
    ];

    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Text(
          'Welcome, ${widget.userName}',
          style: const TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
            color: navy,
          ),
        ),
        Text('${widget.role} dashboard'),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mediguide Management',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Use the modules below to manage healthcare services.',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...items.map(
              (it) => Card(
            color: Colors.white,
            elevation: 0,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: brand.withValues(alpha: 0.1),
                child: Icon(it.$2, color: brand),
              ),
              title: Text(
                it.$1,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(it.$3),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(it.$1),
                  content: Text(
                    '${it.$3}\n\nThis module is a UI prototype. Connect a secure backend to enable live records and approvals.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign out'),
            onTap: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const RoleSelectionPage()),
                  (_) => false,
            ),
          ),
        ),
      ],
    );
  }
}