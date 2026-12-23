pageextension 50217 "Posted Purchase Receipts Ext" extends "Posted Purchase Receipts"
{
    layout
    {
        addafter("No.")
        {
            field(Memo; Rec.Memo)
            {
                ApplicationArea = All;
            }

        }
    }
}