codeunit 50201 "General Code Unit IT"
{
    Permissions = tabledata "Purch. Rcpt. Header" = RIMD,
                  tabledata "Purch. Rcpt. Line" = RIMD,
                  tabledata "Warehouse Receipt Header" = RIMD,
                  tabledata "Warehouse Receipt Line" = RIMD;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", 'OnBeforePurchRcptHeaderInsert', '', false, false)]
    local procedure CopyMemoToPurchRcptHeader(
    var PurchRcptHeader: Record "Purch. Rcpt. Header";
    var PurchaseHeader: Record "Purchase Header";
    CommitIsSupressed: Boolean;
    WarehouseReceiptHeader: Record "Warehouse Receipt Header";
    WhseReceive: Boolean;
    WarehouseShipmentHeader: Record "Warehouse Shipment Header";
    WhseShip: Boolean)
    begin
        if WhseReceive then
            PurchRcptHeader.Memo := WarehouseReceiptHeader.Memo;
    end;
}