package com.sorting;

public class Student implements Comparable<Student> {
	private String name;
	private int age;
	private double rollNo;
	
	public String getName() {
		return this.name;
	}
	
	public double getRollNo() {
		return this.rollNo;
	}
	
	public int getAge() {
		return this.age;
	}
	
	Student(String name, int age, double rollNo) {
		this.name = name;
		this.age = age;
		this.rollNo = rollNo;
	}
	
	public int compareTo(Student s) {
//		return this.age - s.getAge();
		return name.compareTo(s.getName());
	}
	
	public String toString() {
		return "Name: " + this.name + "\nAge: " + this.age + "\nRoll No: " + this.rollNo;			
	}
}
