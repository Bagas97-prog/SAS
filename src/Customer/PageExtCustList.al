pageextension 50202 "Bagas Customer List" extends "Customer List"
{
    layout
    {
        addafter("Balance (LCY)")
        {
            field(SystemCreatedAt; Rec.SystemCreatedAt) { ApplicationArea = All; }
            field(CustomerCategoryCode; CustomerCategoryCode)
            {
                Caption = 'Customer Category Code';
                ApplicationArea = All;
            }
            field(CustomerGroupCode; CustomerGroupCode)
            {
                Caption = 'Customer Group Code';
                ApplicationArea = All;
            }
            field(RegionCode; RegionCode)
            {
                Caption = 'Region Code';
                ApplicationArea = All;
            }
        }
    }
    var
        CustomerCategoryCode: Code[20];
        CustomerGroupCode: Code[20];
        RegionCode: Code[20];

    trigger OnAfterGetRecord()
    var
        DefDim: Record "Default Dimension";
    begin
        Clear(CustomerCategoryCode);
        Clear(CustomerGroupCode);
        Clear(RegionCode);

        DefDim.SetRange("Table ID", Database::Customer);
        DefDim.SetRange("No.", Rec."No.");

        // CUSTCAT
        DefDim.SetRange("Dimension Code", 'CUSTCAT');
        if DefDim.FindFirst() then
            CustomerCategoryCode := DefDim."Dimension Value Code";

        // CUSTGROUP
        DefDim.SetRange("Dimension Code", 'CUSTGROUP');
        if DefDim.FindFirst() then
            CustomerGroupCode := DefDim."Dimension Value Code";

        // REGION
        DefDim.SetRange("Dimension Code", 'REGION');
        if DefDim.FindFirst() then begin
            RegionCode := DefDim."Dimension Value Code";
        end;
    end;

}