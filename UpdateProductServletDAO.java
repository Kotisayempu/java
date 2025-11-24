package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UpdateProductServletDAO {

    public int updateBuyProduct(String pcode, String qty) {
        int rowCount = 0;

        try {
            Connection con = DBConnect.connect();
            PreparedStatement pstmt =
                    con.prepareStatement("update product set pqty=? where pcode=?");

            pstmt.setString(1, qty);       
            pstmt.setString(2, pcode);     

            rowCount = pstmt.executeUpdate();
        } 
        catch (Exception e) {
            e.printStackTrace();
        }

        return rowCount;
    }
}
