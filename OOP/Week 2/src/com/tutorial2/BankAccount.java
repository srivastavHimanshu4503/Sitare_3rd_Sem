package com.tutorial2;
import java.util.Scanner;

public class BankAccount {
	private int accountNumber;
	private double balance;
	
	public BankAccount(int accountNumber, double balance) {
		// TODO Auto-generated constructor stub
		this.accountNumber = accountNumber;
		this.balance = balance;
	}
	
	public void deposit(Scanner sc) {
		System.out.print("Enter amount: ");
		double amount = sc.nextInt();
		this.balance += amount;
	}
	
	public void withdraw(Scanner sc) {
		System.out.print("Enter amount: ");
		double amount = sc.nextInt();
		if (amount > this.balance) {
			System.out.println("Cannot withdraw amount as remaining balance is lower than the amount");
		} else {
			this.balance -= amount;
		}
	}
	
	public void checkBalance() {
		System.out.print("Amount: ");
		System.out.println(this.balance);
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		Scanner sc = new Scanner(System.in);
		BankAccount user = new BankAccount(1001, 1234.00);
		System.out.print("Enter operation:\n1. Deposit\n2. Withdraw\n3.Check Balance\n4.Exit\n");
		int option = sc.nextInt();
		while (option != 4) {
			switch (option) {
			case 1:
				user.deposit(sc);
				break;
			case 2:
				user.withdraw(sc);
				break;
			case 3:
				user.checkBalance();
				break;
			default:
				System.out.println("Invalid input");
			}
			System.out.print("Enter operation:\n1. Deposit\n2. Withdraw\n3.Check Balance\n4.Exit\n");
			option = sc.nextInt();
		}
		System.out.print("Program exits");	
		sc.close();
	}

}
