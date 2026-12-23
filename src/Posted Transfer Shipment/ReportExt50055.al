reportextension 50204 "Laporan Berita Acara Ext" extends "Laporan Berita Acara"
{
    dataset
    {
        add("Transfer Shipment Line")
        {
            column(LotNo; LotNo) { }
            column(City; City) { }
        }
        modify("Transfer Shipment Line")
        {
            trigger OnAfterAfterGetRecord()
            Var
                ILE: Record "Item Ledger Entry";
                Location: Record Location;
            begin
                LotNo := '';
                City := '';
                ILE.Reset();
                ILE.SetRange("Document No.", "Transfer Shipment Line"."Document No.");
                ILE.SetRange("Location Code", "Transfer Shipment Line"."Transfer-from Code");
                if ILE.FindFirst() then LotNo := ILE."Lot No.";
                if Location.Get("Transfer Shipment Line"."Transfer-from Code") then City := Location.City;
            end;
        }
    }

    var
        LotNo: Code[100];
        City: Code[100];
}