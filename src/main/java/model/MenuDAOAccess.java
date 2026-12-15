package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Menu;

public  class MenuDAOAccess implements MenuDAO{
	Connection con;

	public MenuDAOAccess() throws ClassNotFoundException, SQLException {
		 con = new DBConnection().connection();
	}
	
	public List<Menu> getPrice(String[] mname) throws SQLException, ClassNotFoundException {
		
		List<Menu> orderlist=new ArrayList<Menu>();
		PreparedStatement st;
		ResultSet rs;
		for(String name:mname) {
		con = new DBConnection().connection();
		st=con.prepareStatement("select * from menuitem where menu_name=?");
		st.setString(1, name);
		
		rs=st.executeQuery();
		
		while(rs.next()) {
			Menu menu=new Menu();
			menu.setMid(rs.getString("menu_id"));
			menu.setMname(rs.getString("menu_name"));
			menu.setMprice(rs.getInt("menu_price"));
			orderlist.add(menu);
		}
		con.close();
		}
		return orderlist;
	}

	@Override
	public List<Menu> showAllMenu() throws SQLException {
		// TODO Auto-generated method stub
		List<Menu> menulist=new ArrayList<Menu>();
		PreparedStatement st;
		ResultSet rs;
		
		st=con.prepareStatement("select * from menuitem");
		rs=st.executeQuery();
		
		while(rs.next()) {
			Menu menu=new Menu();		
			menu.setMname(rs.getString("menu_name"));
			menu.setMprice(rs.getInt("menu_price"));
			menulist.add(menu);
		}
		return menulist;
	}

	

}
