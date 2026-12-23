
reportextension 50203 "PurchaseRequisition" extends PurchaseRequisition
{
    dataset
    {
        add("Purchase Requisition Header")
        {
            column(ApproverName; ApproverName) { }
            column(ApproveDate; ApproveDate) { }
        }

        modify("Purchase Requisition Header")
        {
            trigger OnAfterAfterGetRecord()
            var
                ApprovalEntries: Record "Approval Entry";
            begin
                ApproverName := '';
                ApproveDate := 0D;
                ApprovalEntries.Reset();
                ApprovalEntries.SetRange("Document No.", "Purchase Requisition Header"."No.");
                ApprovalEntries.SetRange(Status, ApprovalEntries.Status::Approved);
                if ApprovalEntries.FindLast() then begin
                    ApproverName := ApprovalEntries."Approver ID";
                    ApproveDate :=
                        DT2Date(ApprovalEntries."Last Date-Time Modified");
                end;
            end;
        }
    }

    var
        ApproverName: Text[100];
        ApproveDate: Date;
}
