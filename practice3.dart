class CustomDuration {
  int milliseconds = 0;
  void fromHours(int hours) {
    milliseconds = hours*3600000;
  }
  void fromMinutes(int minutes) {
    milliseconds=minutes* 60000;
  }

  void fromSeconds(int seconds) {
    milliseconds=seconds *1000;
  }
  void isGreater(CustomDuration other) {
    if (milliseconds >other.milliseconds) {
      print("First duration is bigger");
    } else if (milliseconds<other.milliseconds) {
      print("Second duration is bigger");
    } else {
      print("Both durationsare equal");
    }
  }
  void display() {
    print("$milliseconds ms");
  }
}

void main() {

  CustomDuration d1 = CustomDuration();
  d1.fromMinutes(5);
  CustomDuration d2 = CustomDuration();
  d2.fromSeconds(30);
  print("Duration 1:");
  d1.display();
  print("Duration 2:");
  d2.display();
  print("Compare:");
  d1.isGreater(d2);
}
