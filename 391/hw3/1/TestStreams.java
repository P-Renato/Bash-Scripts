public class TestStreams {
    public static void main(String[] args) {
        // This goes to stdout (channel 1)
        System.out.println("NORMAL: This is a regular message");
        System.out.println("NORMAL: Processing item 123");
        
        // This goes to stderr (channel 2)
        System.err.println("ERROR: Something went wrong!");
        System.err.println("WARNING: Low disk space");
        
        // More stdout
        System.out.println("NORMAL: Operation completed");
        
        // More stderr
        System.err.println("ERROR: Connection failed");
    }
}