/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package koperasi;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 *
 * @author ajie672
 */
public class AksesData {
    Connection conn;
    PreparedStatement ps;
    ResultSet rs;
        
    public AksesData () {
        conn = Koneksi.getConnection();        
    }
    
    public void tampilData () {
        try {
            ps = conn.prepareStatement("select * from anggota");
            rs = ps.executeQuery();
            while (rs.next()) {
                System.out.print(rs.getString(1)+ "    ");
                System.out.print(rs.getString(2)+ "    ");
                System.out.print(rs.getString(3)+ "    ");
                System.out.println(rs.getString(4));            
            }            
        }
        catch (SQLException se) {
            System.out.println("Salah : "+se);
        }
    }
    
    public void tambahData() {
        try {
            ps = conn.prepareStatement("insert into anggota (noanggota, nama) values (?,?)");
            ps.setString(1, "A-00008");
            ps.setString(2, "Maman");
            ps.executeUpdate();   
        }
        catch (SQLException se) {
            System.out.println("Salah : "+se);
        }
    }
    
    public void updateData() {
        try {
            ps = conn.prepareStatement("update anggota set nama = ? where noanggota=?");
            ps.setString(1, "Wawan Gunawan");
            ps.setString(2, "A-00008");
            ps.executeUpdate();   
        }
        catch (SQLException se) {
            System.out.println("Salah : "+se);
        }
    }
    
    public void hapusData() {
        try {
            ps = conn.prepareStatement("delete from anggota where noanggota=?");
            ps.setString(1, "A-00008");
            ps.executeUpdate();   
        }
        catch (SQLException se) {
            System.out.println("Salah : "+se);
        }
    }
    
    public static void main(String args[]) {
        AksesData as = new AksesData();
        as.hapusData();
        as.tampilData();
    }
    
}
