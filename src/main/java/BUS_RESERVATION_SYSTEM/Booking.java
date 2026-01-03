package BUS_RESERVATION_SYSTEM;

import java.time.*;
import java.util.*;

public class Booking {
    private String bookingId = generateBookingId();
    private Passenger passenger;
    private Bus bus;
    private int[] seatNumbers;
    private LocalDate bookingDate;
    private int bookedSeats;

    public Booking(Passenger p, Bus b, int[] seatNumbers, int count,LocalDate date) {
        this.passenger = p;
        this.bus = b;
        this.seatNumbers = seatNumbers;
        this.bookedSeats = count;
        this.bookingDate =date;
    }

  public  Booking(Passenger p, Bus b,  int count,LocalDate date) {
        this.passenger = p;
        this.bus = b;
        this.bookedSeats = count;
        this.bookingDate =date;
    }

    public LocalDate getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(LocalDate bookingDate) {
        this.bookingDate = bookingDate;
    }

    public int getBookedSeats() {
        return bookedSeats;
    }

    public void setBookedSeats(int bookedSeats) {
        this.bookedSeats = bookedSeats;
    }

    public String generateBookingId() {
        //uniform unique identifier it give a random 128 bit value contain "-" is
        // replace by empty char and convert to substring of size 7
        return "BID" + UUID.randomUUID().toString().replace("-", "").substring(0, 7).toUpperCase();
    }


    public String getBookingDetails() {
        return "BOOKING ID: " + bookingId + "\n"
                + "PASSENGER: " + passenger.getName() + "\n"
                + "BUS: " + bus.getBusName() + " (" + bus.getBusNumber() + ")\n"
                + "SEATS: " + Arrays.toString(seatNumbers) + "\n"
                + "DATE: " + bookingDate + "\n";
    }

}