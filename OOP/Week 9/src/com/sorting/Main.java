package com.sorting;

import java.util.*;

public class Main {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		Student s1 = new Student("Rahul", 19, 20025);
		Student s2 = new Student("Amit", 20, 20022);
		Student s3 = new Student("Yuvraj", 21, 20023);
		
		List<Student> list = new ArrayList<Student>();
		list.add(s1);
		list.add(s2);
		list.add(s3);		
		
		System.out.println("Before sorting ");
		for(Student student: list) 
			System.out.println(student);
		
		Collections.sort(list);

		System.out.println("\nAfter sorting based on name");
		for(Student student: list) 
			System.out.println(student);
	
		Collections.sort(list, new RollNoComparator());
		
		System.out.println("\nAfter sorting based on rollNo");
		for(Student student: list) 
			System.out.println(student.toString());
	}

}
