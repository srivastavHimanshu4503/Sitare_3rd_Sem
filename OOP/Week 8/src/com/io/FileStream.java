package com.io;

import java.io.FileInputStream;
import java.io.FileOutputStream;

public class FileStream {

	public static void main(String[] args) {
		try {
			FileInputStream fi = new FileInputStream("E:\\Sitare Learnings\\Sem 3\\OOP\\Week 8\\src\\com\\io\\testingInputFile.txt");
			FileOutputStream fo = new FileOutputStream("E:\\Sitare Learnings\\Sem 3\\OOP\\Week 8\\src\\com\\io\\testingOutputFile.txt");
			int c = 0;
			while ((c = fi.read()) != -1) {
				fo.write(c);
				char ch = (char) c;
				System.out.print(ch);
			}
			fi.close();
			fo.close();
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}

}
