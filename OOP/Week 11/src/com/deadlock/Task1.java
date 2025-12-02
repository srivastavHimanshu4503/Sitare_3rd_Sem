package com.deadlock;

public class Task1 implements Runnable{
	private Resource resource1;
	private Resource resource2;
	
	public Task1(Resource r1, Resource r2) {
		this.resource1 = r1;
		this.resource2 = r2;
	}
	
	public void run() {
		synchronized(resource1) {
			System.out.println("Thread locked resource1: " + resource1.getName());
			try {
				Thread.sleep(1000);
			} catch (InterruptedException e) {
				e.printStackTrace();
			}			
			synchronized(resource2) {
				System.out.println("Thread locked resource2: " + resource2.getName());			
			}
		}
	}
	
}
