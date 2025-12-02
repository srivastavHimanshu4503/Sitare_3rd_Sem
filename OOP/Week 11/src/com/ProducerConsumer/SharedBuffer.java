package com.ProducerConsumer;

public class SharedBuffer {
	private int data;
	private Boolean hasData = false;
	
	synchronized public void produce(int value) {
		while (hasData) {
			try {
				wait();				
			} catch (InterruptedException e) {
				e.printStackTrace();
			}
		}
		data = value;
		System.out.println("Produced odd data: " + data);
		hasData = true;
		notifyAll();
	}
	
	synchronized public void consume() {
		while (!hasData) {
			try {
				wait();
			} catch (InterruptedException e) {
				e.printStackTrace();
			}
		}
//		int fact = 1;
//		for(int i=1; i<=data; i++) {
//			fact *= i;
//		}		
		System.out.println("Consumed even data: " + (data+1));
//		System.out.println("Consumed factorial of data: " + fact);
		hasData = false;
		notifyAll();
	}
}
