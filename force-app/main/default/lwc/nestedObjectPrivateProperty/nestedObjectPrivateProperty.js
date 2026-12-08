import { LightningElement, track } from 'lwc';

export default class NestedObjectPrivateProperty extends LightningElement {
    @track myDetails = {
        name: "Yeshwanth",
        age: 30,
        gender: "Male"
    };

    @track myTask = ["Office", "Meeting"];

    clickHandler(event){
        this.myDetails.name = "Yeshwanth Jonnalagadda";
    }

    myClickHandler(event){
        this.myTask.push("Work");
    }
}