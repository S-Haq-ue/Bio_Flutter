import 'package:flutter/material.dart';
import '../../data/models/project.dart';

class ProjectsProvider extends ChangeNotifier {
  final List<Project> _projects;

  ProjectsProvider({required List<Project> projects}) : _projects = projects;

  String _selectedCategory = 'All';
  int _selectedIndex = 0;
  int? _hoveredIndex;
  bool _isGridView = false;

  String get selectedCategory => _selectedCategory;
  int get selectedIndex => _selectedIndex;
  int? get hoveredIndex => _hoveredIndex;
  bool get isGridView => _isGridView;

  List<String> get categories {
    final seen = <String>{};
    final result = <String>['All'];
    for (final project in _projects) {
      if (seen.add(project.category)) {
        result.add(project.category);
      }
    }
    return result;
  }

  List<Project> get filteredProjects {
    if (_selectedCategory == 'All') {
      return _projects;
    }
    return _projects
        .where((project) => project.category == _selectedCategory)
        .toList();
  }

  Project? get selectedProject {
    final projects = filteredProjects;
    if (projects.isEmpty) return null;
    final safeIndex = _selectedIndex.clamp(0, projects.length - 1);
    return projects[safeIndex];
  }

  int get safeSelectedIndex {
    final projects = filteredProjects;
    if (projects.isEmpty) return 0;
    return _selectedIndex.clamp(0, projects.length - 1);
  }

  void selectCategory(String category) {
    if (_selectedCategory != category) {
      _selectedCategory = category;
      _selectedIndex = 0;
      _hoveredIndex = null;
      notifyListeners();
    }
  }

  void selectProject(int index) {
    if (_selectedIndex != index && index >= 0 && index < filteredProjects.length) {
      _selectedIndex = index;
      notifyListeners();
    }
  }

  void setHoveredIndex(int? index) {
    if (_hoveredIndex != index) {
      _hoveredIndex = index;
      notifyListeners();
    }
  }

  void setGridView(bool value) {
    if (_isGridView != value) {
      _isGridView = value;
      notifyListeners();
    }
  }
}
