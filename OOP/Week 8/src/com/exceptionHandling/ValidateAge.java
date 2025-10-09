package com.exceptionHandling;

public class ValidateAge {
	
	public ValidateAge(int age) throws AgeException {
		if (age < 18) {
//			throw new Exception("Not eligible for voting");
			throw new AgeException("Not eligible for voting");
		} else {
			System.out.println("Eligible for voting");
		}
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		try {
			ValidateAge vae = new ValidateAge(18);
			ValidateAge vane = new ValidateAge(15);
		} catch (AgeException e) {
			e.printStackTrace();
		}
		
		
	}

}
