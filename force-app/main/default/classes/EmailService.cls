global with sharing class EmailService {
    
    global class Input {
        @InvocableVariable(label='Destinatário do email' required='true')
        public String toAdress;
    }

    @InvocableMethod(label='Mandar email ao destinatário' description='teste')
    
    global static void sendEmail(List<Input> request){
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();
        for(Input req: request){
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new String[] {req.toAdress});
        mail.setSubject('Teste de email');
        mail.setPlainTextBody('Teste de email');
        emails.add(mail);
        }
    
        System.debug(Messaging.sendEmail(emails));
    }
}