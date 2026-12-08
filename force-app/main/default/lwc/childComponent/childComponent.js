import { LightningElement, api } from 'lwc';

export default class ChildComponent extends LightningElement {
    //api decorater enable display to accept data from parent component
    @api display; //smallcase
    @api displayGreeting; //camelCase
    @api user;
    @api isUserAvailable = false;
}