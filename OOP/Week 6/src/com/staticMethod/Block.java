package com.staticMethod;

public class Block {

	public Block() {
		// TODO Auto-generated constructor stub
		System.out.println("Block construtor.");
	}
	
	static int staticCounter;
	int objCounter;
	
	static {
		staticCounter = 100;
		System.out.println("Static Counter is " + staticCounter);
	}
	
	{
		objCounter = 10;
		System.out.println("Obj Counter is " + objCounter);
	}

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		System.out.println("Main Started");
		Block obj1 = new Block();
		Block obj2 = new Block();
		
		System.out.println("Main ended");

	}

}
