package BUS_RESERVATION_SYSTEM;
import java.sql.*;
public class Bus {
    private String busName;
    private String source;
    private String busNumber;
    private String destination;
    private int totalSeats;
    private int availableSeats;
    private boolean[] seatStatus;
    private int perSeatAmount;
    private int busId;

     Bus(String busName, String busNumber, String source,String destination, int totalSeats, int availableSeat) {
        this.busName = busName;
        this.busNumber = busNumber;
        this.source = source;
        this.destination = destination;
        this.totalSeats = totalSeats;
        this.availableSeats = availableSeat;
        this.seatStatus = new boolean[totalSeats];
    }
	public Bus(int id, String name, String number, String source, String destination, int totalSeats,
			int availableSeats) {
		// TODO Auto-generated constructor stub
		this.busId = id;
        this.busName = name;
        this.busNumber = number;
        this.source = source;
        this.destination = destination;
        this.totalSeats = totalSeats;
        this.availableSeats = availableSeats;

	}
    public int getPerSeatAmount() {
        return perSeatAmount;
    }

    public void setPerSeatAmount(int perSeatAmount) {
        this.perSeatAmount = perSeatAmount;
    }

    public boolean[] getSeatStatus() {
        return seatStatus;
    }

    public int getTotalSeats() {
        return totalSeats;
    }
    public int getBusId() {
        return busId;
    }

    public String getSource() {
        return source;
    }

    public String getDestination() {
        return destination;
    }

    public String getBusNumber() {
        return busNumber;
    }

    public String getBusName() {
        return busName;
    }

    public boolean isAvailable() {
        return availableSeats > 0;
    }




    public void releaseSeat(int seatNo) {
        if (!seatStatus[seatNo]) return;
        seatStatus[seatNo] = false;
        availableSeats++;
    }

    public int getAvailableSeats() {
        return availableSeats;
    }

    public String getBusDetails() {
        return "\nBUS NAME: " + busName +
                "\tBUS NUMBER: " + busNumber +
                "\tDESTINATION: " + destination +
                "\tPER HEAD AMOUNT: " + perSeatAmount +
                "\tTOTAL SEATS: " + totalSeats +
                "\tAVAILABLE SEATS: " + availableSeats;
    }

    public int calculateAmount(int numberSeat) {
        return getPerSeatAmount() * numberSeat;
    }


}
