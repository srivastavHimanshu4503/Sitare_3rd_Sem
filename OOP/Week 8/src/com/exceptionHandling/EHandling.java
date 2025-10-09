package com.exceptionHandling;

public class EHandling {
	public void m1(int a) {
		try {
			int p = 10/a;
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			System.out.println("Always executed");
		}
	}
	
	
	public static void main(String[] args) {
		EHandling eh = new EHandling();
		eh.m1(5);
		eh.m1(0);
	}
}
