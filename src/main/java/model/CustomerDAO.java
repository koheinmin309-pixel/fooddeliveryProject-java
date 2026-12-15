package model;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.List;

public interface CustomerDAO {
	
public void InsertCustomer(Customer cu)throws SQLException;
public void InsertOrder(OrderDetail od)throws SQLException;
public List<OrderDetail> ShowRecord(Customer cu)throws SQLException;
public Customer getCustomerByName(String cname)throws SQLException;

}