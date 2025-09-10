package com.inheritanceExamples;

public class Honda extends Car{
	public Honda(int numberOfWheels) {
		super(numberOfWheels);
		// TODO Auto-generated constructor stub
	}
	
	private boolean alloyWheel = true;
	public void setAlloyWheel() {
		System.out.println("Setting alloy wheel to " + this.alloyWheel);
		this.alloyWheel = this.alloyWheel ? false : true;
	}
	
	public static void main(String[] args) {
	}

}
