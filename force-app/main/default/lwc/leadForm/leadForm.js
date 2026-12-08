import { LightningElement, api } from 'lwc';

export default class LeadForm extends LightningElement {
    @api recordId;
    @api objectApiName;

    fields = ["Name", "Company", "Rating"];
}