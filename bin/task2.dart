class Person {
  String name;
  String address;

  Person(this.name, this.address);

  @override
  String toString() => "$name($address)";
}

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(String name, String address) : super(name, address);

  @override
  String toString() => "Student: ${super.toString()}";

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses++;
  }

  void printGrades() {
    for (int i = 0; i < numCourses; i++) {
      print("${courses[i]}: ${grades[i]}");
    }
  }

  double getAverageGrades() {
    if (numCourses == 0) return 0.0;
    int sum = 0;
    for (int g in grades) {
      sum += g;
    }
    return sum / numCourses;
  }
}

class Teacher extends Person {
  int numCourses = 0;
  List<String> courses = [];

  Teacher(String name, String address) : super(name, address);

  @override
  String toString() => "Teacher: ${super.toString()}";

  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false;
    }
    courses.add(course);
    numCourses++;
    return true;
  }

  bool removeCourse(String course) {
    if (!courses.contains(course)) {
      return false;
    }
    courses.remove(course);
    numCourses--;
    return true;
  }
}

void main() {
  var s = Student("Ahmed", "Cairo");
  print(s);
  s.addCourseGrade("Math", 90);
  s.addCourseGrade("Dart", 80);
  s.printGrades();
  print(s.getAverageGrades());

  var t = Teacher("Mona", "Giza");
  print(t);
  print(t.addCourse("Dart"));
  print(t.addCourse("Dart"));
  print(t.removeCourse("Dart"));
  print(t.removeCourse("Dart"));
}