package com.string;

public class BasicString {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		String s = "abc";
		String s1 = new String("abc");
		String s4 = new String("abc");
		char[] arr = {'a', 'b', 'c'};
		String s2 = new String(arr);
		
		String s3 = "abc";
		
		System.out.println(s);
		System.out.println(s1);
		System.out.println(s2);
		System.out.println(s==s1);
		System.out.println(s==s3);
		System.out.println(s1==s4);
		System.out.println(s3.equals(s4));
		
		String s5 = "sitare";
		s5.concat("srmu");
		System.out.println(s5.concat("srmu"));
		System.out.println(s5);
		

	}

}
