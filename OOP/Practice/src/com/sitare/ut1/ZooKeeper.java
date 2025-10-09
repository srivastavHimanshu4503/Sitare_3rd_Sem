package com.sitare.ut1;

public class ZooKeeper {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		new ZooKeeper().go();

	}
	
	void go() {
		Mammal m = new Zebra();
		Zebra z  = new Zebra();
		System.out.println(m.name + m.makeNoise() + m.help());
		System.out.println(z.name + z.makeNoise());
	}

}
