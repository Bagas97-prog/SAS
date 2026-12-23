
// report 50203 "Inventory by Lot"
// {
//     Caption = 'Inventory by Lot';
//     UsageCategory = ReportsAndAnalysis;
//     ApplicationArea = All;
//     DefaultLayout = RDLC;
//     RDLCLayout = 'InventoryByLot.rdl';

//     dataset
//     {

//     }

//     requestpage
//     {
//         SaveValues = true;

//         layout
//         {
//             area(Content)
//             {
//                 group(Options)
//                 {
//                     Caption = 'Options';

//                     // Filter otomatis dari RequestFilterFields
//                     // Location Code, Item No., Lot No.
//                 }
//             }
//         }
//     }

//     var
//         ItemDescription: Text[100];
// }