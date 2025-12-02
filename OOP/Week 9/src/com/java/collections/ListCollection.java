package com.java.collections;

import java.util.*;

public class ListCollection {

	public static void main(String[] args) {
//		List<String> list = new ArrayList<String>();
//		Scanner sc = new Scanner(System.in);
//		for(int i=0; i<5; i++) {
//			System.out.print("Enter name: ");
//			String name = sc.next();
//			list.add(name);
//		}
//		sc.close();
//		
//		System.out.print("The names are: ");
//		for(String name: list) {
//			System.out.print(name + " ");
//		}
		
		List<String> colours = Arrays.asList("blue", "red", "green");
		
		Collections.sort(colours);
		System.out.print("\nColours after sorting: " + colours);
		
	}

}
