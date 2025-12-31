package BUS_RESERVATION_SYSTEM;

import java.sql.*;
import java.time.LocalDate; // <-- REQUIRED IMPORT
import java.util.*;

public class BookingDBMS {

	public static void insertBookingDetails(String booking_id, String passenger_id, String bus_name, int noSeats,
			int total_amount, LocalDate date, String source, String destination, int amount, String emailId)
			throws SQLException {

		String query = "INSERT INTO bookings (booking_id, passenger_id, bus_name, number_of_seats, total_amount, booking_date,passenger_source, "
				+ "passenger_destination, amount_paid) VALUES (?,?,?,?,?,?,?,?,?)";

		Connection con = Database.getconnection();
		PreparedStatement pst = con.prepareStatement(query);

		pst.setString(1, booking_id);
		pst.setString(2, passenger_id);
		pst.setString(3, bus_name);
		pst.setInt(4, noSeats);
		pst.setInt(5, total_amount);

		// Convert LocalDate -> java.sql.Date
		java.sql.Date sqlDate = java.sql.Date.valueOf(date);
		pst.setDate(6, sqlDate);

		pst.setString(7, source);
		pst.setString(8, destination);
		pst.setInt(9, amount);

		int rows = pst.executeUpdate();
		if (rows == 1) {
			System.out.println("data inserted successfully!");
		} else {
			System.out.println("data was not inserted!");
		}
//		new Thread(() -> {
//			SendEmail.getEmailNotification(emailId, booking_id, passenger_id, bus_name, noSeats, total_amount,
//					date.toString(), source, destination, amount);
//		}).start();

		pst.close();
		con.close();
	}

	public static String cancelBooking(String bookingId) throws SQLException {

		Connection con = Database.getconnection();
		con.setAutoCommit(false); // 🔑 TRANSACTION START

		try {
			// 1️⃣ Get bus name + current status
			PreparedStatement ps1 = con.prepareStatement("SELECT bus_name, status FROM bookings WHERE booking_id=?");
			ps1.setString(1, bookingId);
			ResultSet rs1 = ps1.executeQuery();

			if (!rs1.next()) {
				throw new RuntimeException("Invalid Booking ID");
			}

			String busName = rs1.getString("bus_name");
			String currentStatus = rs1.getString("status");

			// 🚫 Already cancelled
			if ("CANCELLED".equals(currentStatus)) {
				return "CANCELLED";
			}

			// 2️⃣ Count booked seats
			PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM booked_seats WHERE booking_id=?");
			ps2.setString(1, bookingId);
			ResultSet rs2 = ps2.executeQuery();
			rs2.next();
			int seatCount = rs2.getInt(1);

			// 3️⃣ Delete booked seats
			PreparedStatement ps3 = con.prepareStatement("DELETE FROM booked_seats WHERE booking_id=?");
			ps3.setString(1, bookingId);
			ps3.executeUpdate();

			// 4️⃣ Restore seats
			PreparedStatement ps4 = con
					.prepareStatement("UPDATE buses SET available_seats = available_seats + ? WHERE bus_name=?");
			ps4.setInt(1, seatCount);
			ps4.setString(2, busName);
			ps4.executeUpdate();

			// 5️⃣ Update booking status
			PreparedStatement ps5 = con.prepareStatement("UPDATE bookings SET status='CANCELLED' WHERE booking_id=?");
			ps5.setString(1, bookingId);
			ps5.executeUpdate();

			// 6️⃣ Update payment status
			PreparedStatement ps6 = con
					.prepareStatement("UPDATE payments SET payment_status='REFUNDED' WHERE booking_id=?");
			ps6.setString(1, bookingId);
			ps6.executeUpdate();

			con.commit(); // ✅ SUCCESS
			return "SUCCESS";

		} catch (Exception e) {
			con.rollback(); // ❌ FAILURE
			throw e;
		} finally {
			con.close();
		}
	}

	public static Map<String, Object> getBookingDetailsById(String bookingId) throws SQLException {

		String query = "SELECT * FROM bookings WHERE booking_id = ?";

		Connection con = Database.getconnection();
		PreparedStatement pst = con.prepareStatement(query);
		pst.setString(1, bookingId);

		ResultSet rs = pst.executeQuery();

		if (!rs.next()) {
			con.close();
			return null; // no booking found
		}

		Map<String, Object> map = new HashMap<>();

		map.put("bookingId", rs.getString("booking_id"));
		map.put("passengerId", rs.getString("passenger_id"));
		map.put("busName", rs.getString("bus_name"));
		map.put("noSeats", rs.getInt("number_of_seats"));
		map.put("totalAmount", rs.getInt("total_amount"));
		map.put("bookedDate", rs.getDate("booking_date"));
		map.put("source", rs.getString("passenger_source"));
		map.put("destination", rs.getString("passenger_destination"));
		map.put("amountPaid", rs.getInt("amount_paid"));
		map.put("status", rs.getString("status"));

		con.close();
		return map;
	}

}
