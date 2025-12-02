package com.enumeration;

public class EnumExample {
	public enum Day {
		Sunday, 
		Monday,
		Tuesday,
		Wednesday,
		Thursday,
		Friday,
		Saturday
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		Day today = Day.Wednesday;
		System.out.println("Today is " + today);
		
		if (today == Day.Sunday || today == Day.Saturday) {
			System.out.println("Today is Weekend");			
		} else {
			System.out.println("Today is Weekday");						
		}
	}

}
