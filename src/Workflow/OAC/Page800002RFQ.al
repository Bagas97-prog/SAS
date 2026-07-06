// page 50102 RFQ
// {
//     PageType = Card;
//     ApplicationArea = All;
//     UsageCategory = Administration;
//     SourceTable = RFQ;

//     layout
//     {
//         area(Content)
//         {
//             group(GroupName)
//             {

//                 field("Get Requisition Lines"; Rec."Get Requisition Lines")
//                 {
//                     ApplicationArea = Basic;
//                     ToolTip = 'Specifies the value of the Get Requisition Lines field.';
//                 }
//                 field("RFQ DATE"; Rec."RFQ DATE")
//                 {
//                     ApplicationArea = Basic;
//                     ToolTip = 'Specifies the value of the RFQ DATE field.';
//                 }
//                 field("RFQ NO"; Rec."RFQ NO")
//                 {
//                     ApplicationArea = Basic;
//                     ToolTip = 'Specifies the value of the RFQ NO field.';
//                 }
//                 field(STATUS; Rec.STATUS)
//                 {
//                     ApplicationArea = Basic;
//                     ToolTip = 'Specifies the value of the RFQ STATUS field.';
//                 }
//             }
//             group(Control13)
//             {
//                 ShowCaption = false;
//                 part(Control12; RFQLIST)
//                 {
//                     ApplicationArea = Basic, Suite;
//                     SubPageLink = "RFQ NO" = FIELD("RFQ NO");
//                 }
//             }
//         }

//     }


//     actions
//     {
//         area(processing)
//         {
//             group("Request Approval")
//             {
//                 Caption = 'Request Approval';
//                 Image = SendApprovalRequest;
//                 action(SendApprovalRequest)
//                 {
//                     ApplicationArea = Basic, Suite;
//                     Caption = 'Send A&pproval Request';
//                     Enabled = NOT OpenApprovalEntriesExist;
//                     Image = SendApprovalRequest;
//                     ToolTip = 'Request approval to change the record.';
//                     Promoted = true;
//                     PromotedCategory = Process;
//                     trigger OnAction()

//                     var
//                         CustomWorkflowMgmt: Codeunit "Custom Workflow Mgmt";
//                         RecRef: RecordRef;
//                     begin
//                         RecRef.GetTable(Rec);
//                         if CustomWorkflowMgmt.CheckApprovalsWorkflowEnabled(RecRef) then
//                             CustomWorkflowMgmt.OnSendWorkflowForApproval(RecRef);
//                     end;
//                 }
//                 action(CancelApprovalRequest)
//                 {
//                     ApplicationArea = Basic, Suite;
//                     Caption = 'Cancel Approval Re&quest';
//                     Enabled = CanCancelApprovalForRecord;
//                     Image = CancelApprovalRequest;
//                     ToolTip = 'Cancel the approval request.';
//                     Promoted = true;
//                     PromotedCategory = Process;
//                     trigger OnAction()
//                     var
//                         CustomWorkflowMgmt: Codeunit "Custom Workflow Mgmt";
//                         RecRef: RecordRef;
//                     begin
//                         RecRef.GetTable(Rec);
//                         CustomWorkflowMgmt.OnCancelWorkflowForApproval(RecRef);
//                     end;
//                 }
//             }
//         }
//         area(Creation)
//         {
//             group(Approval)
//             {
//                 Caption = 'Approval';
//                 action(Approve)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Approve';
//                     Image = Approve;
//                     ToolTip = 'Approve the requested changes.';
//                     Promoted = true;
//                     PromotedCategory = New;
//                     Visible = OpenApprovalEntriesExistCurrUser;
//                     trigger OnAction()
//                     begin
//                         ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
//                     end;
//                 }
//                 action(Reject)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Reject';
//                     Image = Reject;
//                     ToolTip = 'Reject the approval request.';
//                     Visible = OpenApprovalEntriesExistCurrUser;
//                     Promoted = true;
//                     PromotedCategory = New;
//                     trigger OnAction()
//                     begin
//                         ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
//                     end;
//                 }
//                 action(Delegate)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Delegate';
//                     Image = Delegate;
//                     ToolTip = 'Delegate the approval to a substitute approver.';
//                     Visible = OpenApprovalEntriesExistCurrUser;
//                     Promoted = true;
//                     PromotedCategory = New;
//                     trigger OnAction()

//                     begin
//                         ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
//                     end;
//                 }
//                 action(Comment)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Comments';
//                     Image = ViewComments;
//                     ToolTip = 'View or add comments for the record.';
//                     Visible = OpenApprovalEntriesExistCurrUser;
//                     Promoted = true;

//                     PromotedCategory = New;


//                     trigger OnAction()
//                     begin
//                         ApprovalsMgmt.GetApprovalComment(Rec);
//                     end;
//                 }
//                 action(Approvals)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Approvals';
//                     Image = Approvals;
//                     ToolTip = 'View approval requests.';
//                     Promoted = true;
//                     PromotedCategory = New;
//                     Visible = HasApprovalEntries;
//                     trigger OnAction()
//                     begin
//                         ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
//                     end;
//                 }
//             }
//         }
//     }

//     trigger OnAfterGetCurrRecord()
//     begin
//         OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
//         OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
//         CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
//         HasApprovalEntries := ApprovalsMgmt.HasApprovalEntries(Rec.RecordId);
//     end;

//     var
//         OpenApprovalEntriesExistCurrUser, OpenApprovalEntriesExist, CanCancelApprovalForRecord
//         , HasApprovalEntries : Boolean;
//         ApprovalsMgmt: Codeunit "Approvals Mgmt.";





// }