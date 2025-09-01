package com.firstClass;

public class Student {
	private long id;
	private String name;
	private Department dept;
	
	public Student(long id, String name, Department dept) {
		// TODO Auto-generated constructor stub
		this.id = id;
		this.name = name;
		this.dept = dept;
	}
	
	public void setId(long id) {
		this.id = id;
	}
	
	public long getId() {
		return id;
	}

	public void setName(String name) {
		this.name = name;
	}
	
	public String getName() {
		return name;
	}
	
	public void setDept(Department dept) {
		this.dept = dept;
	}
	
	public Department getDept() {
		return dept;
	}
	
	public void printDetails() {
		System.out.println("Student Name: " + this.getName());
		System.out.println("Student Id: " + this.getId());
		Department dept = this.getDept();
		System.out.println("Student Department: " + dept.getDeptName());
		Hod hod = dept.getHod();
		System.out.println(dept.getDeptName() + " Department's HOD Name: " + hod.getHodName());
		System.out.println(dept.getDeptName() + " Department's HOD Age: " + hod.getHodAge());
		System.out.println(dept.getDeptName() + " Department's HOD Id: " + hod.getHodId());
		
	}

	public static void main(String[] args) {
		
		Hod hod = new Hod("John Doe", 42, 123);
		Department dept = new Department("CSE", hod);
		Student s = new Student(211, "Adam", dept);
		s.printDetails();
	}

}
