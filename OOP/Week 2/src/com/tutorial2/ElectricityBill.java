package com.tutorial2;

public class ElectricityBill {
	private String customerName;
	private double unitsConsumed;
	
	public ElectricityBill(String customerName, double unitsConsumed) {
		// TODO Auto-generated constructor stub
		this.customerName = customerName;
		this.unitsConsumed = unitsConsumed;
	}
	
	public double calculateBill() {
		System.out.println(this.unitsConsumed);
		if (this.unitsConsumed <= 100) {
			return 5*this.unitsConsumed;
		} else if (this.unitsConsumed > 100 && this.unitsConsumed <= 200) {
			double remainingBill = 7*(this.unitsConsumed-100);
			return 500+remainingBill;
		} else {
			return (500 + 700 + 10*(this.unitsConsumed-200));
		}
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		ElectricityBill eb = new ElectricityBill("Himanshu Srivastav", 120.00);
		System.out.print(eb.calculateBill());
		

	}

}
