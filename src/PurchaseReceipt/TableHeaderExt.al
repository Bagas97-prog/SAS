tableextension 50201 "Purch. Rcpt. Header Ext" extends "Purch. Rcpt. Header"
{
    fields
    {
        field(50200; "Memo"; Text[100])
        {
            Caption = 'Memo';
            DataClassification = ToBeClassified;
        }
    }

}