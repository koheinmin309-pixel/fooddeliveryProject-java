package model;

public class OrderDetail {
private String order_name,order_phone,order_address,order_date,order_time;
private int amount;



/**
 * @return the order_name
 */
public String getOrder_name() {
	return order_name;
}

/**
 * @return the amount
 */
public int getAmount() {
	return amount;
}

/**
 * @param amount the amount to set
 */
public void setAmount(int amount) {
	this.amount = amount;
}

/**
 * @param order_name the order_name to set
 */
public void setOrder_name(String order_name) {
	this.order_name = order_name;
}

/**
 * @return the order_phone
 */
public String getOrder_phone() {
	return order_phone;
}

/**
 * @param order_phone the order_phone to set
 */
public void setOrder_phone(String order_phone) {
	this.order_phone = order_phone;
}

/**
 * @return the order_address
 */
public String getOrder_address() {
	return order_address;
}

/**
 * @param order_address the order_address to set
 */
public void setOrder_address(String order_address) {
	this.order_address = order_address;
}

public OrderDetail() {
	super();
	// TODO Auto-generated constructor stub
}

public String getOrder_date() {
	return order_date;
}

public void setOrder_date(String order_date) {
	this.order_date = order_date;
}

public String getOrder_time() {
	return order_time;
}

public void setOrder_time(String order_time) {
	this.order_time = order_time;
}
}
