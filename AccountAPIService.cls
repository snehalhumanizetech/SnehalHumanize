//public class AccountAPIService {
@RestResource(urlMapping='/accountAPI/*')
global with sharing class AccountAPIService {

    @HttpPost
    global static String createAccount() {

        RestRequest req = RestContext.request;
        String body = req.requestBody.toString();

        System.debug('Request JSON: ' + body);

        List<AccountWrapper> accounts =
        (List<AccountWrapper>)JSON.deserialize(body,List<AccountWrapper>.class);

        List<Account> accList = new List<Account>();
        List<Contact> conList = new List<Contact>();

        for(AccountWrapper a : accounts){

            Account acc = new Account();
            acc.Name = a.fullname;
            acc.Phone = a.phone;
            acc.Industry = a.industry;

            accList.add(acc);
        }

        insert accList;

        Integer index = 0;

        for(AccountWrapper a : accounts){

            if(a.contacts != null){

                for(ContactWrapper c : a.contacts){

                    Contact con = new Contact();
                    con.FirstName = c.firstname;
                    con.LastName = c.lastname;
                    con.Email = c.email;
                    con.Phone = c.phone;
                    con.AccountId = accList[index].Id;

                    conList.add(con);
                }
            }

            index++;
        }

        if(!conList.isEmpty()){ 
            insert conList;
        }

        return 'Account and Contacts Created Successfully';
    }

    global class AccountWrapper{
        public String fullname;
        public String phone;
        public String industry;
        public List<ContactWrapper> contacts;
    }

    global class ContactWrapper{
        public String firstname;
        public String lastname;
        public String email;
        public String phone;
    }
}