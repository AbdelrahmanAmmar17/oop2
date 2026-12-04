class Person {
  String name;
  String address;

  Person(this.name, this.address);

  String toString() {
    return "$name($address)";
  }
}

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(String name, String address) : super(name, address);

  String toString() {
    return "Student: $name($address)";
  }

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
    if (numCourses == 0) {
      return 0.0;
    }

    int sum = 0;
    for (int i = 0; i < numCourses; i++) {
      sum += grades[i];
    }
    return sum / numCourses;
  }
}

class Teacher extends Person {
  int numCourses = 0;
  List<String> courses = [];

  Teacher(String name, String address) : super(name, address);

  String toString() {
    return "Teacher: $name($address)";
  }

  bool addCourse(String course) {
    for (int i = 0; i < courses.length; i++) {
      if (courses[i] == course) {
        return false;
      }
    }

    courses.add(course);
    numCourses++;
    return true;
  }

  bool removeCourse(String course) {
    for (int i = 0; i < courses.length; i++) {
      if (courses[i] == course) {
        courses.removeAt(i);
        numCourses--;
        return true;
      }
    }

    return false;
  }
}

void main() {
  Student s1 = Student("Abdelrahman", "Cairo");
  print(s1.toString());
  s1.addCourseGrade("Software testing", 95);
  s1.addCourseGrade("Data Structure", 88);
  s1.printGrades();
  print("Average: ${s1.getAverageGrades()}");

  Teacher t1 = Teacher("Dr. Ahmed", "Giza");
  print(t1.toString());
  print(t1.addCourse("Algorithms"));
  print(t1.addCourse("Algorithms"));
  print(t1.removeCourse("Algorithms"));
  print(t1.removeCourse("Networks"));
}