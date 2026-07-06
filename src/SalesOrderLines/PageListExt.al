pageextension 50204 "SO_Outstanding_Lines Ext" extends SO_Outstanding_Lines
{
    layout
    {
        addafter("Global Dimension 1 Code")
        {
            field("Customer Category"; CustomerCategory)
            {
                ApplicationArea = All;
            }
            field(SalesmanCode; SalesmanCode)
            {
                Caption = 'Salesman Code';
                ApplicationArea = All;
            }
            field(SalesmanName; SalesmanName)
            {
                Caption = 'Salesman Name';
                ApplicationArea = All;
            }

            field(SalesPurchCode; SalesPurchCode)
            {
                Caption = 'Salespeople/Purchasers';
                ApplicationArea = All;
            }
        }
    }
    var
        CustomerCategory: Code[20];
        SalesmanCode: Code[20];
        SalesmanName: Text[100];
        SalesPurchCode: Code[20];

    trigger OnAfterGetRecord()
    var
        SO: Record "Sales Header";
        DSE: Record "Dimension Set Entry";
        DimValue: Record "Dimension Value";
    begin
        Clear(CustomerCategory);
        Clear(SalesmanCode);
        Clear(SalesmanName);
        Clear(SalesPurchCode);
        SO.Reset();
        SO.SetRange("Document Type", SO."Document Type"::Order);
        SO.SetRange("No.", Rec."Document No.");
        if SO.FindFirst() then begin
            SalesPurchCode := SO."Salesperson Code";
            DSE.Reset();
            DSE.SetRange("Dimension Set ID", SO."Dimension Set ID");
            DSE.SetRange("Dimension Code", 'CUSTCAT');
            if DSE.FindFirst() then
                CustomerCategory := DSE."Dimension Value Code";
            DSE.Reset();
            DSE.SetRange("Dimension Set ID", SO."Dimension Set ID");
            DSE.SetRange("Dimension Code", 'SALESMAN');
            if DSE.FindFirst() then begin
                SalesmanCode := DSE."Dimension Value Code";
                if DimValue.Get('SALESMAN', SalesmanCode) then
                    SalesmanName := DimValue.Name;
            end;
        end;
    end;

}