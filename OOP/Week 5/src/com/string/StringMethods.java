package com.string;

public class StringMethods {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
//		String str = "Java";
		String s = "java";
//		String str1 = "  hello ";
//		String str2 = null;
//		
//		System.out.println(str.length());
//		System.out.println(str.charAt(2));
//		System.out.println(str.isEmpty());
//		
//		System.out.println(str.equals(s));
//		System.out.println(str.equalsIgnoreCase(s));
//		System.out.println(str.compareTo(s));
//		
//		System.out.println(str1.toUpperCase());
//		System.out.println(str1.toLowerCase());
//		System.out.println(str1.trim());
//		System.out.println(s.replace('a', 'b'));
//		System.out.println(s.startsWith("Ja"));
//		System.out.println(s.contains("av"));
//		System.out.println(s.endsWith("va"));
//		System.out.println(s.indexOf('a'));
		System.out.println(s.lastIndexOf('a'));
//		
		String a = "apple.banana.orange";
		String[] arr = a.split("\\.");
		for(String x: arr) {
			System.out.println(x);
		}
		String b = String.join(".", arr);
		System.out.println(b);

	}

}
