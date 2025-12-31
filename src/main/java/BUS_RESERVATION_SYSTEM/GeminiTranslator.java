package BUS_RESERVATION_SYSTEM;

import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;

public class GeminiTranslator {

    public static void translate(String englishText) {
        try {
//            String englishText = "Your ticket is booked successfully";

            String urlStr =
                    "https://api.mymemory.translated.net/get?q="
                    + URLEncoder.encode(englishText, "UTF-8")
                    + "&langpair=en|ta";

            URL url = new URL(urlStr);
            BufferedReader br = new BufferedReader(
                    new InputStreamReader(url.openStream(), StandardCharsets.UTF_8)
            );

            StringBuilder response = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                response.append(line);
            }

            String json = response.toString();

            // Extract translatedText
            String key = "\"translatedText\":\"";
            int start = json.indexOf(key) + key.length();
            int end = json.indexOf("\"", start);
            String unicodeTamil = json.substring(start, end);

            // Decode Unicode to Tamil
            String tamilText = decodeUnicode(unicodeTamil);

//            System.out.println("Tamil Output:");
            System.out.println(tamilText);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // Unicode decoder
    public static String decodeUnicode(String unicode) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < unicode.length(); ) {
            char c = unicode.charAt(i);
            if (c == '\\' && i + 5 < unicode.length() && unicode.charAt(i + 1) == 'u') {
                String hex = unicode.substring(i + 2, i + 6);
                sb.append((char) Integer.parseInt(hex, 16));
                i += 6;
            } else {
                sb.append(c);
                i++;
            }
        }
        return sb.toString();
    }
}
