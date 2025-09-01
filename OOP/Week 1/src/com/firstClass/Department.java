package com.firstClass;

public class Department {
	
	private String deptName;
	private Hod hod;
	
	public Department(String deptName, Hod hod) {
		this.deptName = deptName;
		this.hod = hod;
	}
	
	public String getDeptName() {
		return deptName;
	}
	
	public Hod getHod() {
		return hod;
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		
	}

}
