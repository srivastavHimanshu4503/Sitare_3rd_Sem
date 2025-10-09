package com.io;

import java.io.BufferedReader;
import java.io.FileReader;

public class FileBuffer {

	public static void main(String[] args) {
		// TODO Auto-generated method stub
		try {
			BufferedReader br = new BufferedReader(new FileReader("E:\\Sitare Learnings\\Sem 3\\OOP\\Week 8\\src\\com\\io\\testingInputFile.txt"));
			String line;
			while ((line = br.readLine()) != null) {
				System.out.print(line);
			}
			br.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}
