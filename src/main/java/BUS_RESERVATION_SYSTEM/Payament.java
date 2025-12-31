package BUS_RESERVATION_SYSTEM;

import java.sql.*;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

public class Payament {

    private static String paymentID;

    public static String generatePaymentId() {
        return "PID" + UUID.randomUUID().toString().replace("-", "").substring(0, 4).toUpperCase();
    }

    public static void addPaymentDetails(String bookingId, String passengerId, int amountPaid, int totalAmount, String paymentStatus) throws SQLException {
        paymentID = generatePaymentId();
        String query = "INSERT INTO payments (payment_id,booking_id,passenger_id,amount_paid,payment_status) VALUES(?,?,?,?,?)";
        Connection con = Database.getconnection();
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1, paymentID);
        pst.setString(2, bookingId);
        pst.setString(3, passengerId);
        pst.setInt(4, amountPaid);
        pst.setString(5, paymentStatus);
        int rows = pst.executeUpdate();
        if (rows == 1) {
            System.out.println("Payment details was inserted successfully");
        } else {
            System.out.println("Payment details was noot inserted!");

        }
        con.close();
    }
    public static Map<String, Object> viewPaymentDetailsWeb(
            String bookingId,
            String passengerId) throws SQLException {

        String query = "SELECT * FROM payments WHERE booking_id=? AND passenger_id=?";

        Connection con = Database.getconnection();
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1, bookingId);
        pst.setString(2, passengerId);

        ResultSet rs = pst.executeQuery();

        if (!rs.next()) {
            throw new SQLException("No payment details found");
        }

        Map<String, Object> map = new HashMap<>();
        map.put("bookingId", rs.getString("booking_id"));
        map.put("passengerId", rs.getString("passenger_id"));
        map.put("paymentId", rs.getString("payment_id"));
        map.put("paymentDate", rs.getDate("payment_date"));
        map.put("amountPaid", rs.getInt("amount_paid"));
        map.put("status", rs.getString("payment_status"));

        con.close();
        return map;
    }

}
