import { LightningElement, api } from 'lwc';

export default class StandardComponents extends LightningElement {
    people = [
        { id: 1, name: 'John Doe', age: 30 },
        { id: 2, name: 'Jane Smith', age: 25 },
        { id: 3, name: 'Michael Johnson', age: 35 },
        { id: 4, name: 'Emily Davis', age: 28 },
        { id: 5, name: 'David Wilson', age: 40 }
    ];

    columns = [
        { label: 'Name', fieldName: 'name' },
        { label: 'Age', fieldName: 'age' }
    ];

    @api recordId;
    @api objectApiName;
}