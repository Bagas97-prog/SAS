pageextension 50205 "Posted_Sales_Invoice_Lines Ext" extends Posted_Sales_Invoice_Lines
{
    layout
    {
        addbefore("Global Dimension 1 Code")
        {
            field("Customer Category"; CustomerCategory)
            {
                ApplicationArea = All;
            }
            // field(Salesman; Salesman)
            // {
            //     ApplicationArea = All;
            // }
            field(SalesPurchCode; SalesPurchCode)
            {
                Caption = 'Salespeople/Purchasers';
                ApplicationArea = All;
            }
        }
    }
    var
        CustomerCategory: Code[20];
        // Salesman: Code[20];
        SalesPurchCode: Code[20];

    trigger OnAfterGetRecord()
    var
        PSI: Record "Sales Invoice Header";
        DSE: Record "Dimension Set Entry";
    begin
        Clear(CustomerCategory);
        // Clear(Salesman);
        Clear(SalesPurchCode);
        PSI.Reset();
        PSI.SetRange("No.", Rec."Document No.");
        if PSI.FindFirst() then begin
            SalesPurchCode := PSI."Salesperson Code";
            DSE.Reset();
            DSE.SetRange("Dimension Set ID", PSI."Dimension Set ID");
            DSE.SetRange("Dimension Code", 'CUSTCAT');
            if DSE.FindFirst() then
                CustomerCategory := DSE."Dimension Value Code";
            // DSE.Reset();
            // DSE.SetRange("Dimension Set ID", PSI."Dimension Set ID");
            // DSE.SetRange("Dimension Code", 'SALESMAN');
            // if DSE.FindFirst() then
            //     Salesman := DSE."Dimension Value Code";
        end;
    end;
}