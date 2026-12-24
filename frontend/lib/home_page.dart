import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'upload_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const _filterOptions = <String, List<String>>{
    'University': ['Northbridge University'],
    'Department': [
      'Computer Science',
      'Business',
      'Humanities',
      'Social Sciences',
      'IT',
    ],
    'Semester': [
      'Semester 1',
      'Semester 2',
      'Semester 3',
      'Semester 4',
      'Semester 5',
      'Semester 6',
      'Semester 7',
    ],
    'Course': ['Programming', 'Databases', 'Networks'],
  };
  static const _filterOrder = [
    'University',
    'Department',
    'Semester',
    'Course',
  ];

  final Map<String, String> _selectedFilters = {};
  int _selectedTab = 0;
  bool _filtersVisible = true;

  bool get _hasActiveFilter => _selectedFilters.isNotEmpty;

  bool _canSelectFilter(String label) {
    final index = _filterOrder.indexOf(label);
    return index == 0 || _selectedFilters.containsKey(_filterOrder[index - 1]);
  }

  void _selectFilter(String label, String value) {
    setState(() {
      final index = _filterOrder.indexOf(label);
      if (_selectedFilters[label] != value) {
        for (final dependentFilter in _filterOrder.skip(index + 1)) {
          _selectedFilters.remove(dependentFilter);
        }
      }
      _selectedFilters[label] = value;
    });
  }

  void _clearFilter(String label) {
    setState(() {
      final index = _filterOrder.indexOf(label);
      for (final dependentFilter in _filterOrder.skip(index)) {
        _selectedFilters.remove(dependentFilter);
      }
    });
  }

  void _openUploadScreen() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => const UploadScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabNames = ['Home', 'Subjects', 'Saved', 'Profile'];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'StudySync',
                style: TextStyle(
                  color: textPrimary,
                  fontSize: 34,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                ),
              ),
              if (_selectedTab == 0) ...[
                const SizedBox(height: 16),
                _buildSearchBar(),
                if (_filtersVisible) ...[
                  const SizedBox(height: 14),
                  _buildFilterChips(),
                ],
              ],
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: _selectedTab == 0
                      ? _buildHomeWelcome()
                      : Text(
                          'Welcome ${tabNames[_selectedTab].toLowerCase()}',
                          style: const TextStyle(
                            color: textPrimary,
                            fontSize: 34,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openUploadScreen,
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 5,
        shape: const CircleBorder(),
        tooltip: 'Upload',
        child: const Icon(Icons.add, size: 36),
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          indicatorColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>(
            (states) => TextStyle(
              color: textPrimary,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w600
                  : FontWeight.w400,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedTab,
          onDestinationSelected: (index) {
            setState(() {
              _selectedTab = index;
            });
          },
          backgroundColor: Colors.white,
          destinations: [
            NavigationDestination(
              icon: _navigationIcon(0, Icons.home_outlined),
              selectedIcon: _navigationIcon(0, Icons.home_outlined),
              label: 'Home',
            ),
            NavigationDestination(
              icon: _navigationIcon(1, Icons.menu_book_outlined),
              selectedIcon: _navigationIcon(1, Icons.menu_book_outlined),
              label: 'Subjects',
            ),
            NavigationDestination(
              icon: _navigationIcon(2, Icons.bookmark_border),
              selectedIcon: _navigationIcon(2, Icons.bookmark_border),
              label: 'Saved',
            ),
            NavigationDestination(
              icon: _navigationIcon(3, Icons.person_outline),
              selectedIcon: _navigationIcon(3, Icons.person_outline),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _navigationIcon(int index, IconData icon) {
    return Container(
      width: 64,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _selectedTab == index
            ? const Color(0xFFE8F0FF)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Icon(icon),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFE5E7EB),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: textSecondary, size: 26),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              textInputAction: TextInputAction.search,
              decoration: const InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: textSecondary, fontSize: 17),
                border: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          IconButton(
            tooltip: _filtersVisible ? 'Hide filters' : 'Show filters',
            onPressed: () {
              setState(() {
                _filtersVisible = !_filtersVisible;
              });
            },
            icon: Icon(
              Icons.tune,
              color: _hasActiveFilter ? primary : textSecondary,
              size: 25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 44,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _filterOptions.keys.map((label) {
            final value = _selectedFilters[label];
            final isSelected = value != null;
            final canSelect = _canSelectFilter(label);

            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: PopupMenuButton<String>(
                enabled: canSelect,
                tooltip: 'Filter by $label',
                onSelected: (selectedValue) =>
                    _selectFilter(label, selectedValue),
                itemBuilder: (context) => _filterOptions[label]!
                    .map(
                      (option) => PopupMenuItem<String>(
                        value: option,
                        child: Text(option),
                      ),
                    )
                    .toList(),
                child: Container(
                  height: 40,
                  padding: EdgeInsets.only(
                    left: 16,
                    right: isSelected ? 8 : 14,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFE8EEFF)
                        : const Color(0xFFF7F7F9),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isSelected ? '$label: $value' : label,
                        style: TextStyle(
                          color: !canSelect
                              ? textDisabled
                              : isSelected
                              ? const Color(0xFF315BC7)
                              : textSecondary,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.arrow_drop_down,
                        size: 19,
                        color: isSelected
                            ? const Color(0xFF315BC7)
                            : textDisabled,
                      ),
                      if (isSelected)
                        InkWell(
                          onTap: () => _clearFilter(label),
                          borderRadius: BorderRadius.circular(16),
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(
                              Icons.close,
                              size: 17,
                              color: Color(0xFF315BC7),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildHomeWelcome() {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'YOUR SPACE',
          style: TextStyle(color: textSecondary, fontSize: 15),
        ),
        SizedBox(height: 14),
        Text(
          'Welcome home',
          style: TextStyle(
            color: textPrimary,
            fontSize: 38,
            fontWeight: FontWeight.w700,
            height: 1.1,
          ),
        ),
        SizedBox(height: 12),
        Text(
          'Search for what you need, or take a moment to explore.',
          style: TextStyle(color: textSecondary, fontSize: 19, height: 1.5),
        ),
      ],
    );
  }
}
