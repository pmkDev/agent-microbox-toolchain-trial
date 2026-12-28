final class WordsTest {
    private WordsTest() {}

    public static void main(String[] args) {
        assert Words.distinct("one two  three").size() == 3;
    }
}
