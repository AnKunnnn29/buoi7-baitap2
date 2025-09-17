package murach.data;

import java.io.*;
import java.util.*;
import murach.business.User;

public class UserIO {

    public static boolean add(User user, String filepath) {
        try {
            File file = new File(filepath);
            PrintWriter out = new PrintWriter(new FileWriter(file, true));
            out.println(user.getEmail() + "|" + user.getFirstName() + "|" + user.getLastName());
            out.close();
            return true;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static User getUser(String email, String filepath) {
        try {
            File file = new File(filepath);
            BufferedReader in = new BufferedReader(new FileReader(file));
            String line = in.readLine();
            while (line != null) {
                StringTokenizer t = new StringTokenizer(line, "|");
                if (t.countTokens() >= 3) {
                    String token = t.nextToken();
                    if (token.equalsIgnoreCase(email)) {
                        String firstName = t.nextToken();
                        String lastName = t.nextToken();
                        return new User(firstName, lastName, email);
                    }
                }
                line = in.readLine();
            }
            in.close();
            return null;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }
}
