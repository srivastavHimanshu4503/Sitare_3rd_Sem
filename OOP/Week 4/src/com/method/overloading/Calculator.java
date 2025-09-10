package com.method.overloading;

public class Calculator {
	public static int add(int a, int b) {
		return a+b;
	}
	
	public int add(int a, int b, int c) {
		return a+b+c;
	}
	public static void main(String[] args) {
		// TODO Auto-generated method stub
		Calculator c1 = new Calculator();
		System.out.println(add(3, 8));
		System.out.println(c1.add(3, 4, 5));
	}

}
