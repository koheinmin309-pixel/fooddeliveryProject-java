package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAOAccess implements CustomerDAO{

	Connection con;

	public CustomerDAOAccess() throws ClassNotFoundException, SQLException {
		 con = new DBConnection().connection();
	}
	public void InsertCustomer(Customer cu) throws SQLException {
		// TODO Auto-generated method stub
		PreparedStatement st;
		String sql="insert into customer(cname,cpassword,cphone,caddress,cemail) values ( ?,?,?,?,?)";
		
		st=con.prepareStatement(sql);
		try {
			st.setString(1, cu.getName());
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		st.setString(2, cu.getPassword());
		st.setString(3,cu.getPhone());	
		st.setString(4, cu.getAddress());
		st.setString(5, cu.getEmail());
		st.executeUpdate();
		st.close();
	}
	
	public void InsertOrder(OrderDetail od) throws SQLException {
		// TODO Auto-generated method stub
		PreparedStatement st;
		String sql="insert into orderdetail(c_name,c_phone,c_address,c_date,c_time,amount) values ( ?,?,?,?,?,?)";
		
		st=con.prepareStatement(sql);
		try {
			st.setString(1, od.getOrder_name());
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		st.setString(2, od.getOrder_phone());
		st.setString(3,od.getOrder_address());	
		st.setString(4,od.getOrder_date());
		st.setString(5,od.getOrder_time());
		st.setInt(6, od.getAmount());
		st.executeUpdate();
		st.close();
	}
	
	public List<OrderDetail> ShowRecord(Customer cu) throws SQLException {
		// TODO Auto-generated method stub
		
		List<OrderDetail> orderlist=new ArrayList<OrderDetail>();
		PreparedStatement st;
		ResultSet rs;
		
		
		try {
			con = new DBConnection().connection();
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		st=con.prepareStatement("select c_name,c_phone,c_address,c_date,c_time,amount from orderdetail where c_name=?");
		st.setString(1, cu.getName());
		
		rs=st.executeQuery();
		
		while(rs.next()) {
			OrderDetail od=new OrderDetail();
			od.setOrder_name(rs.getString("c_name"));
			od.setOrder_phone(rs.getString("c_phone"));
			od.setOrder_address(rs.getString("c_address"));
			od.setOrder_date(rs.getString("c_date"));
			od.setOrder_time(rs.getString("c_time"));
			od.setAmount(rs.getInt("amount"));
			orderlist.add(od);
		}
		con.close();
		return orderlist;
	}
	@Override
	public Customer getCustomerByName(String cname) throws SQLException {
		Customer cu=new Customer();
		cu.setName(cname);
		PreparedStatement st;
		ResultSet rs;
		
		
		try {
			con = new DBConnection().connection();
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		st=con.prepareStatement("select * from customer where cname=?");
		st.setString(1, cname);
		
		rs=st.executeQuery();
		
		while(rs.next()) {
			cu.setName(rs.getString("cname"));
			cu.setEmail(rs.getString("cemail"));
			cu.setPhone(rs.getString("cphone"));
			cu.setAddress(rs.getString("caddress"));
		}
		con.close();
		return cu;
	}

}
