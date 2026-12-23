pageextension 50210 Received_Not_Invoice_Ext extends Received_Not_Invoice
{
    layout
    {
        addafter("Order No.")
        {
            field(PRno; PRno)
            {
                ApplicationArea = All;
                Caption = 'PR No.';
            }
        }
    }
    var
        PRno: code[50];

    trigger OnAfterGetRecord()
    var
        POHeader: Record "Purchase Header";
    begin
        PRno := '';
        POHeader.Reset();
        if POHeader.Get(POHeader."Document Type"::Order, Rec."Order No.") then
            PRno := POHeader."Purchase Request No.";
    end;
}