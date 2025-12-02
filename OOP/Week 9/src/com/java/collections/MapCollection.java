package com.java.collections;

import java.util.*;

public class MapCollection {
	public static void main(String[] args) {
		HashMap<String, Integer> hashMap = new HashMap<String, Integer>();
		String[] names = {"Harry", "Rohan", "Shivam", "Harry", "Rahul"};
		for(int i=0; i<5; i++) {
			if (hashMap.containsKey(names[i])) {
				hashMap.put(names[i], hashMap.get(names[i])+1);				
			} else {
				hashMap.put(names[i], 1);
			}
		}
		System.out.print(hashMap); 
	}
}
