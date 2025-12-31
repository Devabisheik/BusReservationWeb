package BUS_RESERVATION_SYSTEM;

import com.lowagie.text.*;
import com.lowagie.text.pdf.*;

import java.io.FileOutputStream;

public class TicketPDF {

    public static String generateTicket(
            String bookingId,
            String passengerName,
            String passengerId,
            String busName,
            String route,
            String travelDate,
            String seatNumbers,
            int amount,
            String imagePath
    ) throws Exception {

        String filePath = "ticket_" + bookingId + ".pdf";

        Document document = new Document(PageSize.A4);
        PdfWriter writer = PdfWriter.getInstance(document, new FileOutputStream(filePath));
        document.open();

        // ===== BACKGROUND IMAGE =====
        Image bg = Image.getInstance(imagePath);
        bg.scaleAbsolute(PageSize.A4.getWidth(), PageSize.A4.getHeight());
        bg.setAbsolutePosition(0, 0);

        // put image under text
        PdfContentByte canvas = writer.getDirectContentUnder();
        canvas.addImage(bg);

        // ===== TEXT LAYER =====
        PdfContentByte textCanvas = writer.getDirectContent();

        Font labelFont = new Font(Font.HELVETICA, 11, Font.BOLD);
        Font valueFont = new Font(Font.HELVETICA, 11);

        // ===== COORDINATES (TUNED FOR YOUR IMAGE) =====
        float startX = 80f;   // left margin inside white box
        float startY = 420f;  // top of white box
        float lineGap = 22f;

        // LEFT COLUMN
        addText(textCanvas, "Passenger Name:", startX, startY, labelFont);
        addText(textCanvas, passengerName, startX + 140, startY, valueFont);

        addText(textCanvas, "Booking ID:", startX, startY - lineGap, labelFont);
        addText(textCanvas, bookingId, startX + 140, startY - lineGap, valueFont);

        addText(textCanvas, "Bus Name:", startX, startY - 2 * lineGap, labelFont);
        addText(textCanvas, busName, startX + 140, startY - 2 * lineGap, valueFont);

        addText(textCanvas, "From → To:", startX, startY - 3 * lineGap, labelFont);
        addText(textCanvas, route, startX + 140, startY - 3 * lineGap, valueFont);

        // RIGHT COLUMN
        float rightX = 330f;

        addText(textCanvas, "Travel Date:", rightX, startY - lineGap, labelFont);
        addText(textCanvas, travelDate, rightX + 120, startY - lineGap, valueFont);

        addText(textCanvas, "Seat No:", rightX, startY - 2 * lineGap, labelFont);
        addText(textCanvas, seatNumbers, rightX + 120, startY - 2 * lineGap, valueFont);

        addText(textCanvas, "Amount:", rightX, startY - 3 * lineGap, labelFont);
        addText(textCanvas, "₹" + amount, rightX + 120, startY - 3 * lineGap, valueFont);

        // FOOTER STATUS
        addText(textCanvas, "Payment Status: SUCCESS", startX, startY - 5 * lineGap, labelFont);

        document.close();
        return filePath;
    }

    // ===== HELPER METHOD =====
    private static void addText(PdfContentByte cb, String text, float x, float y, Font font) {
        ColumnText.showTextAligned(
                cb,
                Element.ALIGN_LEFT,
                new Phrase(text, font),
                x,
                y,
                0
        );
    }
}
