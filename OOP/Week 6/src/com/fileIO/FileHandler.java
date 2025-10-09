package com.fileIO;

import java.io.File;
import java.io.FileWriter;
import java.io.FileReader;
import java.io.IOException;

public class FileHandler {
	private File f;
	
	public FileHandler(String filepath) {
		f = new File(filepath);
	}
	
	public boolean createFile() {
		if (!f.exists()) {
			try {
				f.createNewFile();
				return true;
			} catch (Exception e) {
				System.out.println("Some exception occured.");
				System.out.println(e);
			}
		}
		return false;
	}
	
	public boolean deleteFile() {
		if (f.exists()) {
//			try {
//				f.delete();
//				return true;
//			} catch (Exception e) {
//				System.out.println("Some exception occurred.");
//				System.out.println(e);
//			}
			return f.delete();
		}
		return false;
	}
	
	public void writeFile(String str) {
		try {
			FileWriter writer = new FileWriter(f);
			writer.write(str);
			writer.close();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	public void readFile() {
		try {
			FileReader reader = new FileReader(f);
			int c;
			while ((c = reader.read()) != -1) {
				char ch = (char) c;
				System.out.print(ch);
			}
			reader.close();
		} catch (Exception e) {
			System.out.println("Some exception occured.");
			System.out.println(e);
		}
		
		
	}
	
	public static void main(String[] args) {
		FileHandler f = new FileHandler("E:\\Sitare Learnings\\Sem 3\\OOP\\Week 6\\src\\com\\fileIO\\firstTestingFile.txt");
//		System.out.println("File created successfully: " + f.createFile());
//		System.out.println("File created successfully: " + f.deleteFile());
		f.writeFile("Sitare is a great and wonderful University");
		f.readFile();
	}
	
}
