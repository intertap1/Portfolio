class TestOverLoading{

    void main() {
        Circle smallCircle = new Circle(5);
        double area = smallCircle.AreaCalculator();
        IO.println("Area of Circle with Radius 5 is: " + area);

        Circle bigCircle = new Circle(100);
        IO.println("Area of Circle with Radius 100 is: " + bigCircle.AreaCalculator());


        Circle noParameter = new Circle(20,"Blue");
    }
}