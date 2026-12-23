pageextension 50216 "Assembly Order Ext" extends "Assembly Order"
{
    layout
    {
        addafter("No.")
        {
            field("Posting No. Series"; Rec."Posting No. Series")
            {
                ApplicationArea = All;
            }

        }
    }
}