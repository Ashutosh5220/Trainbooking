package addproduct;

import java.sql.Timestamp;

public class Booking {
    private int bookingId;
    private String trainName;
    private String category;     // optional (for user bookings)
    private int seatsBooked;
    private Timestamp bookingDate;

    // Constructor for admin (no category)
    public Booking(int bookingId, String trainName, int seatsBooked, Timestamp bookingDate) {
        this.bookingId = bookingId;
        this.trainName = trainName;
        this.seatsBooked = seatsBooked;
        this.bookingDate = bookingDate;
    }

    // Constructor for user (with category)
    public Booking(int bookingId, String trainName, String category, int seatsBooked, Timestamp bookingDate) {
        this.bookingId = bookingId;
        this.trainName = trainName;
        this.category = category;
        this.seatsBooked = seatsBooked;
        this.bookingDate = bookingDate;
    }

    public int getBookingId() { return bookingId; }
    public String getTrainName() { return trainName; }
    public String getCategory() { return category; }
    public int getSeatsBooked() { return seatsBooked; }
    public Timestamp getBookingDate() { return bookingDate; }
}
