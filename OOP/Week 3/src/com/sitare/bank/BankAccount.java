package com.sitare.bank;

public class BankAccount {
	
	private long accountNumber;
	private double balance;
	private double interestRate;
	
	public BankAccount(long accountNumber, double balance, double interestRate) {
		this.accountNumber = accountNumber;
		this.balance = balance;
		this.interestRate = interestRate;
	}
	
	public void deposit(double amount) {
		this.balance += amount;
	}

	public double getBalance() {
		return balance;
	}
	
	public void setBalance(double amount) {
		this.balance = amount;
	}

}
