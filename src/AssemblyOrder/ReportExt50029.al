reportextension 50202 "Assembly Work Order Ext" extends "Assembly Work Order"
{
    dataset
    {
        add("Assembly Header")
        {
            column(Work_Order; "Work Order") { }
        }
    }
}