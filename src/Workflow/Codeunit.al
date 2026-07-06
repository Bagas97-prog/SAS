// codeunit 50201 "IT Workflow Setup"
// {
//     // Register event
//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling",
//         'OnAddWorkflowEventsToLibrary', '', false, false)]
//     local procedure AddMyWorkflowEvents()
//     var
//         WorkflowEventHandling: Codeunit "Workflow Event Handling";
//     begin
//         WorkflowEventHandling.AddEventToLibrary(
//             'ASM_BEFORE_RELEASE',
//             DATABASE::"Assembly Header",
//             'Before Assembly Order Release',
//             0,
//             false);
//     end;

//     // Trigger event manual (sementara kita pakai modify dulu)
//     [EventSubscriber(ObjectType::Table, Database::"Assembly Header",
//         'OnBeforeModifyEvent', '', false, false)]
//     local procedure OnBeforeModify(var Rec: Record "Assembly Header")
//     var
//         WorkflowMgt: Codeunit "Workflow Management";
//     begin
//         if Rec.Status = Rec.Status::Released then
//             WorkflowMgt.HandleEvent('ASM_BEFORE_RELEASE', Rec);
//     end;
// }