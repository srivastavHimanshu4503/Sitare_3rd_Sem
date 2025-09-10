package com.tutorial2;

import java.util.Scanner;

public class ElectricityBill {
	private String customerName;
	private double unitsConsumed;
	
	public ElectricityBill(String customerName, double unitsConsumed) {
		this.customerName = customerName;
		this.unitsConsumed = unitsConsumed;
	}
	
	public double calculateBill() {
		if (this.unitsConsumed <= 100) {
			return 5*this.unitsConsumed;
		} else if (this.unitsConsumed > 100 && this.unitsConsumed <= 200) {
			double remainingBill = 7*(this.unitsConsumed-100);
			return 500+remainingBill;
		} else {
			return (1200 + 10*(this.unitsConsumed-200));
		}
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		Scanner sc = new Scanner(System.in);
		System.out.print("Enter customer name: ");
		String customerName = sc.next();
		System.out.print("Enter your bill amount: ");
		double billAmount = sc.nextDouble();
		ElectricityBill eb = new ElectricityBill(customerName, billAmount);
		System.out.print(customerName + " bill amount: ");
		System.out.print(eb.calculateBill());
		sc.close();

	}

}
