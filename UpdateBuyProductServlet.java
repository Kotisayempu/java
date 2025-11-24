package com.pack1;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/bpj")
public class UpdateBuyProductServlet extends HttpServlet 
{
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException 
    {
        HttpSession session = req.getSession(false);
        if (session == null) 
        {
            req.getRequestDispatcher("CustomerLogin.jsp").forward(req, res);
            return;
        }
        String pcode = req.getParameter("pcode");
        int Qty = Integer.parseInt(req.getParameter("reqno"));

        BuyProductServletDAO fdao = new BuyProductServletDAO();
        ProductBean pb = fdao.buyproduct(pcode);
        if (pb == null) 
        {
            req.setAttribute("msg", "Invalid Product Code");
            req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
            return;
        }
        int availableQty = Integer.parseInt(pb.getP_qty());
        int price = Integer.parseInt(pb.getP_price());
        if (Qty > availableQty) 
        {
            req.setAttribute("msg", "Only " + availableQty + " items left");
            req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
            return;
        }
        int updatedQty = availableQty - Qty;
        int totalPrice = price * Qty;
        UpdateProductServletDAO udao = new UpdateProductServletDAO();
        udao.updateBuyProduct(pcode, String.valueOf(updatedQty));
        session.setAttribute("ProductBean", pb);
        session.setAttribute("availableQty", availableQty); 
        session.setAttribute("reqQty", Qty);
        session.setAttribute("updatedQty", updatedQty);
        session.setAttribute("totalPrice", totalPrice);
        req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, res);
    }
}