package com.tutorial2;

import java.util.Scanner;

public class Fibonacci {
	
	public void printSeries(int terms) {
		if (terms == 1) {
			System.out.println(0);
		} else if (terms == 2) {
			System.out.println(0 + " " + 1);
		} else if (terms > 2) {
			int a = 0, b = 1;
			int i = 2;
			System.out.print("0 1 ");
			while (i < terms) {
				int sum = a + b;
				System.out.print(sum + " ");
				a = b;
				b = sum;
				i++;
			}
			
		}
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		Fibonacci fb = new Fibonacci();
		System.out.print("Enter n: ");
		Scanner sc = new Scanner(System.in);
		int n = sc.nextInt();
		fb.printSeries(n);
		sc.close();
	}

}
