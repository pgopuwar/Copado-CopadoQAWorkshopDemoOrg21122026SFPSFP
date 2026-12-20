@isTest
private class QualityGateDemoTest {
    @isTest
    static void passes() {
        Account a = AccountService.createAccount('Gate Demo', 'Technology');
        System.assertNotEquals(null, a.Id);
    }

    // Uncomment to prove the gate blocks
    // @isTest
    // static void fails() {
    //     System.assertEquals(1, 2, 'Intentional failure');
    // }
}