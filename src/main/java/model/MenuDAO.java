package model;

import java.sql.SQLException;
import java.util.List;

public interface MenuDAO {
List<Menu> getPrice(String[] mname) throws SQLException,ClassNotFoundException;
List<Menu> showAllMenu() throws SQLException;
}
