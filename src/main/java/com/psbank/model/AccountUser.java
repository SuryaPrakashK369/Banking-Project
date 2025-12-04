package com.psbank.model;

public class AccountUser {

	private static int id;
	private static String name;
	private static String email;
	private static long phone;
	private static String password;
	private static double balance;
	
	public String getName() {
		return name;
	}
	public void setName(String name) {
		AccountUser.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		AccountUser.email = email;
	}
	public long getPhone() {
		return phone;
	}
	public void setPhone(long phone) {
		AccountUser.phone = phone;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		AccountUser.password = password;
	}
	public double getBalance() {
		return balance;
	}
	public void setBalance(double balance) {
		AccountUser.balance = balance;
	}
	public static int getId() {
		return id;
	}
	public static void setId(int id) {
		AccountUser.id = id;
	}
}
