// page 50202 "API Car Brand"
// {
//     PageType = API;

//     APIVersion = 'v1.0';
//     APIPublisher = 'Bagas';
//     APIGroup = 'IT';
//     EntitySetName = 'SOLines';

//     EntityCaption = 'SO Line';
//     EntitySetCaption = 'SO Lines';
//     EntityName = 'SOLine';

//     ODataKeyFields = SystemId;
//     SourceTable = "Sales Line";

//     Extensible = false;
//     DelayedInsert = true;
//     Permissions = tabledata "Car Brand" = R;
//     layout
//     {
//         area(content)
//         {
//             repeater(Group)
//             {
//                 field(SystemId; Rec.SystemId)
//                 {
//                     Caption = 'System Id';
//                 }
//                 field(SystemCreatedAt; Rec.SystemCreatedAt)
//                 {
//                     Caption = 'Sytem Created At';
//                 }
//                 field("DocumentType"; Rec."Document Type")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("DocumentNo"; Rec."Document No.")
//                 {
//                     Caption = 'Document No.';
//                 }
//                 field("ShortcutDimension1Code"; Rec."Shortcut Dimension 1 Code")
//                 {
//                     Caption = 'Region Code';
//                 }
//                 field(Description; Rec.Description)
//                 {
//                     Caption = 'Description';
//                 }
//                 field(Quantity; Rec.Quantity)
//                 {
//                     Caption = 'Quantity';
//                 }
//                 field("UnitPrice"; Rec."Unit Price")
//                 {
//                     Caption = 'Unit Price';
//                 }
//             }
//         }
//     }
// }