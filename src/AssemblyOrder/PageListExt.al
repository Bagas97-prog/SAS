pageextension 50214 "Assembly Orders Ext" extends "Assembly Orders"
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