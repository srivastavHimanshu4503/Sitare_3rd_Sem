package com.sitare.bank;

public class SavingsAccount extends BankAccount {
	
	private double minimumBalance;

	public SavingsAccount(long accountNumber, double balance, double interestRate, double minimumBalance) {
		super(accountNumber, balance, interestRate);
		this.minimumBalance = minimumBalance;
	}
	
	public void withdraw(double amount) {
		if ((super.getBalance()-amount) > this.minimumBalance) {
			super.setBalance(super.getBalance()-amount);
		} else {
			System.out.println("Insufficient Balance");
		}
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub

	}

}
