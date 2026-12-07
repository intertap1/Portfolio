public class Session4 {



    // TODO 1: print n, n-1, ..., 1 and then "Lift off!"

    public static void countDown(int n) {
        if (n != 0) {
            IO.println(n);
            countDown(n-1);
        }
        else {
            IO.println("Lift off!");
        }

    }



    // TODO 2: return b to the power e (e >= 0).  b^0 = 1,  b^e = b * b^(e-1)

    public static int power(int b, int e) {
        if (e == 0) {
            return 1;
        }
        return b * power(b, e-1);

    }



    // TODO 3: return the sum of the digits of n (n >= 0).

    //         Hint: n % 10 is the last digit, n / 10 removes it.

    public static int sumDigits(int n) {
        if (n == 0) {
            return 0;
        }
        return (n % 10) + sumDigits(n / 10);
    }
    public static void main(String[] args) {

            countDown(3);
        countDown(3);

        System.out.println("2^10 = " + power(2, 10));

        System.out.println("sumDigits(2026) = " + sumDigits(2026));

    }

}