package DSA_FinancialForecasting;

import java.util.Scanner;

public class Main {
    public static double futureValue(double currentValue,
            double growthRate,
            int years) {

        if (years == 0) {
            return currentValue;
        }

        return futureValue(currentValue * (1 + growthRate),
                growthRate,
                years - 1);
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter present value: ");
        double presentValue = sc.nextDouble();

        System.out.print("Enter annual growth rate (in %): ");
        double rate = sc.nextDouble() / 100;

        System.out.print("Enter number of years: ");
        int years = sc.nextInt();

        double result = futureValue(presentValue, rate, years);

        System.out.printf("Future Value after %d years = %.2f",
                years, result);

        sc.close();
    }
}