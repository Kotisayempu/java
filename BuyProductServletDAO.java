package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class BuyProductServletDAO
{
    public ProductBean buyproduct(String pcode) 
    {
        ProductBean pb = null;
        try 
        {
            Connection con = DBConnect.connect();
            PreparedStatement pstmt = con.prepareStatement("select * from product where pcode=?");
            pstmt.setString(1, pcode);   
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) 
            {
                pb = new ProductBean();   
                pb.setP_code(rs.getString(1));
                pb.setP_name(rs.getString(2));
                pb.setP_company(rs.getString(3));
                pb.setP_price(rs.getString(4));
                pb.setP_qty(rs.getString(5));
            }
        } 
        catch (Exception e) 
        {
            e.printStackTrace();
        }
        return pb;
    }
}