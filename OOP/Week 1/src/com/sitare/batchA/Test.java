package com.sitare.batchA;
import com.firstClass.*;

public class Test {

	public static void main(String[] args) {
		Hod hod = new Hod("John Doe", 42, 123);
		Department dept = new Department("CSE", hod);
		Student s = new Student(211, "Adam", dept);
		s.printDetails();
	}

}