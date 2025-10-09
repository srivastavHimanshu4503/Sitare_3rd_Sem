package com.staticMethod;
import static java.lang.Math.*;


public class Calculation {
	public static int add(int x, int y) {
		return x+y;
	}
	public static int sub(int x, int y) {
		return x-y;
	}
	public static int mul(int x, int y) {
		return x*y;
	}
	public static double div(int x, int y) {
		if (y != 0)
			return x/y;
		return Integer.MAX_VALUE;
	}
	public static void main(String[] args) {
		System.out.println(Calculation.add(4, 5));
		System.out.println(sub(5, 6));
		System.out.println(mul(3, 2));
		System.out.println(div(6, 2));
		System.out.println(min(5, 8));
	}
}
