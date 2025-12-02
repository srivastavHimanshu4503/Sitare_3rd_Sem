package com.deadlock;

public class DeadlockTest {
	public static void main(String[] args) {
		Resource r1 = new Resource("printer");
		Resource r2 = new Resource("scanner");
		
		Task1 task1 = new Task1(r1, r2);
		Task2 task2 = new Task2(r1, r2);
		
		Thread t1 = new Thread(task1);
		Thread t2 = new Thread(task2);
		
		t1.start();
		t2.start();
	}
}
