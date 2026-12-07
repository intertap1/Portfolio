public class Circle {
    float radius;
    final double PI = 3.1416;
    public double Area;
    String Color;

    Circle(float R) {
        this.radius = R;
    }

    Circle(float radius, String C){
        this.radius = radius;
        this.Color = C;
    }

    double AreaCalculator() {
        float R = radius;
        Area = PI*R*R;
        return Area;
    }

    String CircleColor() {
        return this.Color;
    }
}