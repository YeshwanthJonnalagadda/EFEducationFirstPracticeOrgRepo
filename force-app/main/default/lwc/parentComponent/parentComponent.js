import { LightningElement } from 'lwc';

export default class ParentComponent extends LightningElement {
    // When property dont have decorater by defualt it is private
    greeting = 'Hello from Parent Component!';
    userDetails = {
        fName: "Yeshwanth",
        lName: "Jonnalagadda",
        channel: "Tech Journey"
    }
}