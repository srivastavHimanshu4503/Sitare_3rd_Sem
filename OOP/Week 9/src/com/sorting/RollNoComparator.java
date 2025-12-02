package com.sorting;

import java.util.Comparator;

public class RollNoComparator implements Comparator<Student>{
	public int compare(Student s1, Student s2) {
//		return Double.compare(s1.getRollNo(), s2.getRollNo());
		return (int)(s1.getRollNo() - s2.getRollNo());
	}
}
