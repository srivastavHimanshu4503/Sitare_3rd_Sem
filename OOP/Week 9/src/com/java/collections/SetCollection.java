package com.java.collections;

import java.util.*;

public class SetCollection {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		Set<Integer> set = new HashSet<Integer>();
		for(int i=1; i<=3; i++)
			set.add(i*10);
//		set.add(10);
		for(int num: set) System.out.println(num); 
	}

}
