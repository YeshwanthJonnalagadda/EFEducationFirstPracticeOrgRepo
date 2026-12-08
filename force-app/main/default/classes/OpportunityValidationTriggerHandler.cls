public class OpportunityValidationTriggerHandler 
{
    public static void OpportunityValidation(List<Opportunity>newValues, Map<Id,Opportunity>OldValues) 
    {
        for(Opportunity opp:newValues)
        {
            //Close Date Validation
            if(opp.CloseDate < date.today())
            {
                opp.addError('Opportunity cannot have a Close Date in the past.');
            }
            
            //Stage Transition Lock 
            if(opp.StageName == 'Closed Won' && OldValues.get(opp.Id).StageName == 'Prospecting')
            {
                opp.addError('Opportunity cannot transition directly from Prospecting to Closed Won.');
            }

            //Minimum Amount for “Closed Won”
            if(opp.StageName == 'Closed Won' && opp.Amount < 10000)
            {
                opp.addError('Opportunity in Closed Won must have an Amount greater than or equal to 10000');
            }
        }
    }
}