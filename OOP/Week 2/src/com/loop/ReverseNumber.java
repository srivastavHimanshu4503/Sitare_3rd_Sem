package com.loop;
//import java.util.Scanner;

public class ReverseNumber {

	public ReverseNumber() {
		// TODO Auto-generated constructor stub
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		int num = 12345;
		int revNum = 0;
		while (num > 0) {
			revNum = revNum*10 + num%10;
			num /= 10;
		}
		System.out.print(revNum);

	}

}
