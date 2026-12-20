public with sharing class AccountService {

    // Returns accounts whose name matches the search term
    public static List<Account> findAccounts(String searchTerm) {
        String pattern = '%' + String.escapeSingleQuotes(searchTerm) + '%';
        return [
            SELECT Id, Name, Industry
            FROM Account
            WHERE Name LIKE :pattern
            LIMIT 50
        ];
    }

    // Creates an account and returns it
    public static Account createAccount(String name, String industry) {
        Account acc = new Account(Name = name, Industry = industry);
        insert acc;
        return acc;
    }
}