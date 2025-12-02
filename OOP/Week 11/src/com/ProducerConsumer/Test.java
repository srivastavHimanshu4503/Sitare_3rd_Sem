package com.ProducerConsumer;

public class Test {
	public static void main(String[] args) {
		SharedBuffer buffer = new SharedBuffer();
		Thread t1 = new Thread(new Producer(buffer));
		Thread t2 = new Thread(new Consumer(buffer));
		
		t1.start();
		t2.start();
	}
	//	Thread assignment: 
	//	1. t1 - odd, t2 - even prints
	//	2. t1 - prime, t2 - non-prime  
}