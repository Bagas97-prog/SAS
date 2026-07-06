pageextension 50203 "Sales Order Ext" extends "Sales Order"
{
    layout
    {
        modify("Sell-to Customer No.")
        {
            trigger OnAfterValidate()
            begin
                rec."Salesperson Code" := '';
                rec.Modify();
            end;
        }
        modify(ShippingOptions)
        {
            trigger OnAfterValidate()
            begin
                rec."Salesperson Code" := '';
                rec.Modify();
            end;
        }
    }
}