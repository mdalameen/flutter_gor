class DummyData {
  static final List<Project> _projects = [
    Project(id: 1, name: 'Project 1', description: 'Description 1'),
    Project(id: 2, name: 'Project 2', description: 'Description 2'),
    Project(id: 3, name: 'Project 3', description: 'Description 3'),
    Project(id: 4, name: 'Project 4', description: 'Description 4'),
    Project(id: 5, name: 'Project 5', description: 'Description 5'),
    Project(id: 6, name: 'Project 6', description: 'Description 6'),
    Project(id: 7, name: 'Project 7', description: 'Description 7'),
    Project(id: 8, name: 'Project 8', description: 'Description 8'),
    Project(id: 9, name: 'Project 9', description: 'Description 9'),
    Project(id: 10, name: 'Project 10', description: 'Description 10'),
  ];

  static final List<Team> _teams = [
    Team(id: 1, name: 'Team 1', description: 'Description 1'),
    Team(id: 2, name: 'Team 2', description: 'Description 2'),
    Team(id: 3, name: 'Team 3', description: 'Description 3'),
    Team(id: 4, name: 'Team 4', description: 'Description 4'),
    Team(id: 5, name: 'Team 5', description: 'Description 5'),
    Team(id: 6, name: 'Team 6', description: 'Description 6'),
    Team(id: 7, name: 'Team 7', description: 'Description 7'),
    Team(id: 8, name: 'Team 8', description: 'Description 8'),
    Team(id: 9, name: 'Team 9', description: 'Description 9'),
    Team(id: 10, name: 'Team 10', description: 'Description 10'),
  ];

  static final List<Task> _tasks = [
    Task(id: 1, name: 'Task 1', description: 'Description 1'),
    Task(id: 2, name: 'Task 2', description: 'Description 2'),
    Task(id: 3, name: 'Task 3', description: 'Description 3'),
    Task(id: 4, name: 'Task 4', description: 'Description 4'),
    Task(id: 5, name: 'Task 5', description: 'Description 5'),
    Task(id: 6, name: 'Task 6', description: 'Description 6'),
    Task(id: 7, name: 'Task 7', description: 'Description 7'),
    Task(id: 8, name: 'Task 8', description: 'Description 8'),
    Task(id: 9, name: 'Task 9', description: 'Description 9'),
    Task(id: 10, name: 'Task 10', description: 'Description 10'),
  ];

  static List<Project> getProjects() {
    return _projects;
  }

  static List<Team> getTeams() {
    return _teams;
  }

  static Project getProject(int id) {
    return _projects.firstWhere((project) => project.id == id);
  }

  static Team getTeam(int id) {
    return _teams.firstWhere((team) => team.id == id);
  }

  static List<Task> getTasks() {
    return _tasks;
  }

  static Task getTask(int id) {
    return _tasks.firstWhere((task) => task.id == id);
  }
}

class Project {
  final int id;
  final String name;
  final String description;

  Project({required this.id, required this.name, required this.description});
}

class Team {
  final int id;
  final String name;
  final String description;

  Team({required this.id, required this.name, required this.description});
}

class Task {
  final int id;
  final String name;
  final String description;

  Task({required this.id, required this.name, required this.description});
}
