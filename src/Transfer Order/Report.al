report 50202 "Transfer Order IT"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/TransferOrderIT.rdl';
    Caption = 'Transfer Order IT';
    // WordMergeDataItem = "Transfer Shipment Header";
    dataset
    {
        dataitem("Transfer Header"; "Transfer Header")
        {
            column(No_; "No.") { }
            column(Assigned_User_ID; "Assigned User ID") { }
            column(Posting_Date; "Posting Date") { }
            column(Transfer_from_Name; "Transfer-from Name") { }
            column(Transfer_to_Name; "Transfer-to Name") { }
            column(In_Transit_Code; "In-Transit Code") { }
            column(No__Polisi; "No. Polisi") { }
            column(Remarks; Remarks) { }

            dataitem("Company Information"; "Company Information")
            {
                column(Name; Name) { }
            }
            dataitem(TransferLine; "Transfer Line")
            {
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = where("Derived From Line No." = const(0));
                column(Item_No_; "Item No.") { }
                column(Description; Description) { }
                column(Quantity; Quantity) { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(Quantity_Shipped; "Quantity Shipped") { }
                column(PackQty; PackQty) { }

                trigger OnAfterGetRecord()
                var
                    ItemUom: Record "Item Unit of Measure";
                    PackUom: Record "Item Unit of Measure";
                begin
                    PackQty := TransferLine.Quantity;
                    if TransferLine."Unit of Measure Code" <> 'PACK' then begin
                        if PackUom.Get(TransferLine."Item No.", 'PACK') then
                            if ItemUom.Get(TransferLine."Item No.", TransferLine."Unit of Measure Code") then
                                PackQty := TransferLine.Quantity * ItemUom."Qty. per Unit of Measure" / PackUom."Qty. per Unit of Measure";
                    end;
                end;
            }
        }
    }
    var
        PackQty: Decimal;
}