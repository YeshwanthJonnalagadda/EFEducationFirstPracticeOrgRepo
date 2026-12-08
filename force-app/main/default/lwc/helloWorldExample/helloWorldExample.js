import { LightningElement } from 'lwc';

export default class HelloWorldExample extends LightningElement {
    greeting = 'LWC';
    firstName = 'Yeshwanth';
    lastName = 'Jonnalagadda';
    accountName = 'Acme Corporation';
    openCaseCount = 7;
    stageName = "Negotiation";
    repName = "Maya Singh";
    region = "West";

    category = 'Inspirational Quotes';
    quote = 'Stay hungry, stay foolish.';
    author = 'Steve Jobs';

    people = [
        { id: 1, name: 'John Doe', age: 30 },
        { id: 2, name: 'Jane Smith', age: 25 },
        { id: 3, name: 'Michael Johnson', age: 35 },
        { id: 4, name: 'Emily Davis', age: 28 },
        { id: 5, name: 'David Wilson', age: 40 }
    ];

    showText = true;
}