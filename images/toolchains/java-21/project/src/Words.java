import java.io.IOException;
import java.util.List;
import java.util.Set;
import java.util.TreeSet;

final class Words {
    private Words() {}

    static Set<String> distinct(String text) {
        return new TreeSet<>(List.of(text.strip().split("\\s+")));
    }

    public static void main(String[] args) throws IOException {
        System.out.println(distinct(new String(System.in.readAllBytes())).size());
    }
}
