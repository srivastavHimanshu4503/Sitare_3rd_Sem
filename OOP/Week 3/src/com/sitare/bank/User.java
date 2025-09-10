package com.sitare.bank;

public class User {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		BankAccount ac = new BankAccount(1234, 1000, 8.8);
		SavingsAccount sac = new SavingsAccount(12345, 800, 8.8, 500);
		ac.deposit(1800);
		System.out.println(ac.getBalance());
		sac.deposit(2500);
		System.out.println(sac.getBalance());
		sac.withdraw(2000);
		System.out.println(sac.getBalance());
	}

}
