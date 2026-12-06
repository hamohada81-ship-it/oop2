import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject({this.color = "white", this.filled = false});

  @override
  String toString() => "Color: $color, Filled: $filled";
}

class Triangle extends GeometricObject {
  double side1, side2, side3;

  Triangle({
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
    String color = "white",
    bool filled = false,
  }) : super(color: color, filled: filled);

  double getArea() {
    double s = (side1 + side2 + side3) / 2;
    return sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }

  double getPerimeter() => side1 + side2 + side3;

  @override
  String toString() =>
      "Triangle: side1 = $side1, side2 = $side2, side3 = $side3";
}

class Rectangle extends GeometricObject {
  double height, width;

  Rectangle({
    this.height = 1.0,
    this.width = 1.0,
    String color = "white",
    bool filled = false,
  }) : super(color: color, filled: filled);

  double getArea() => width * height;

  double getPerimeter() => 2 * (width + height);

  @override
  String toString() => "Rectangle: height = $height, width = $width";
}

void main() {
  var t = Triangle(side1: 3, side2: 4, side3: 5, color: "red", filled: true);
  print(t);
  print(t.getArea());
  print(t.getPerimeter());

  var r = Rectangle(height: 4, width: 5);
  print(r);
  print(r.getArea());
  print(r.getPerimeter());
}