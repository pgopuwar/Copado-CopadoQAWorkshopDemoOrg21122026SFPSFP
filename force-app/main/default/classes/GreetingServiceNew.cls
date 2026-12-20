public with sharing class GreetingServiceNew {

    public static String greet(String name) {
        if (String.isBlank(name)) {
            return 'Hello, World!';
        }
        return 'Hello, ' + name + '!';
    }

    public static Integer add(Integer a, Integer b) {
        return a + b;
    }
}