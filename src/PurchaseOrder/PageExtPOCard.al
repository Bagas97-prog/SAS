pageextension 50201 "Additional data PO Card" extends "Purchase Order"
{
    layout
    {
        addafter(Status)
        {
            field(Remark2; Rec."Remark Bagas") { Caption = 'Remark'; ApplicationArea = All; }
        }
    }
    actions
    {
        addafter(Post)
        {
            action(ReleaseIT)
            {
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Rec.Status := Enum::"Purchase Document Status"::Released;
                    Rec.Modify();
                end;
            }
        }
    }
}