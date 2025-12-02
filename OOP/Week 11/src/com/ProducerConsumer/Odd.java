package com.ProducerConsumer;

public class Odd implements Runnable{
	private SharedBuffer buffer;
	public Odd(SharedBuffer buffer) {
		this.buffer = buffer;
	}
	public void run() {
		for(int i=1; i<=10; i+=2) {
			buffer.produce(i);
		}
	}
}
