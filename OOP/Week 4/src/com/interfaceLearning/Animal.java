package com.interfaceLearning;

public interface Animal {
	void eat();
	void travel();
	default void m1() {
		System.out.println("I am m1");
		m3();
	}
	
	static void m2() {
		System.out.println("I am m2");		
	}
	
	private void m3() {
		System.out.println("I am m3");
	}
}
