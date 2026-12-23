reportextension 50201 "Posted Sales Invoice Ext" extends "Posted Sales Invoice"
{
    dataset
    {
        Add("Sales Invoice Line")
        {
            column(Amount; Amount) { }
        }
    }
}