package com.constructor;

public class MultipleConstructor {
	
	private String name;
	private String subject;
	private Integer age;

	public MultipleConstructor() {
		// TODO Auto-generated constructor stub
	}

	public MultipleConstructor(String name) {
		// TODO Auto-generated constructor stub
		this.name = name;
	}
	
	public MultipleConstructor(String subject, int age) {
		// TODO Auto-generated constructor stub
		this.subject = subject;
		this.age = age;
	}
	
	public MultipleConstructor(String name, String subject, int age) {
		// TODO Auto-generated constructor stub
		this.name = name;
		this.subject = subject;
		this.age = age;
	}
	

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		MultipleConstructor mc1 = new MultipleConstructor();
		MultipleConstructor mc2 = new MultipleConstructor("Himanshu Srivastav");
		MultipleConstructor mc3 = new MultipleConstructor("OOP in Java", 20);
		MultipleConstructor mc4 = new MultipleConstructor("Himanshu Srivastav", "OOP in Java", 20);
		
		System.out.println(mc1.name + "-" +  mc1.subject + "-" + mc1.age);
		System.out.println(mc2.name + "-" +  mc2.subject + "-" + mc2.age);
		System.out.println(mc3.name + "-" +  mc3.subject + "-" + mc3.age);
		System.out.println(mc4.name + "-" +  mc4.subject + "-" + mc4.age);
	}

}
