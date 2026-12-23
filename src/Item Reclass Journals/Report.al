report 50201 "Item Reclass Journal IT"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Rdlc/ItemReclassJournalIT.rdl';
    Caption = 'Item Reclass Journal IT';
    // WordMergeDataItem = "Transfer Shipment Header";
    dataset
    {
        dataitem("Item Journal Head"; "Item Journal Line")
        {
            column(Posting_Date; "Posting Date") { }
            column(Bin_Code; "Bin Code") { }
            column(Location_Code; "Location Code") { }
            column(Journal_Batch_Name; "Journal Batch Name") { }
            column(CreatedByName; CreatedByName) { }
            dataitem("Item Journal Line"; "Item Journal Line")
            {
                DataItemLink = "Journal Template Name" = field("Journal Template Name"), "Journal Batch Name" = field("Journal Batch Name");
                column(Item_No_; "Item No.") { }
                column(Description; Description) { }
                column(Description2; Description2) { }
                column(New_Bin_Code; "New Bin Code") { }
                column(Old_Bin_Code; "Bin Code") { }
                column(Quantity; Quantity) { }
                column(Unit_of_Measure_Code; "Unit of Measure Code") { }
                column(New_Location_Code; "New Location Code") { }
                column(Old_Location_Code; "Location Code") { }
                column(New_Lot_No_; NewLot) { }
                column(Old_Lot_No_; OldLot) { }
                column(Document_No_; "Document No.") { }
                column(Remarks; Remarks) { }
                trigger OnAfterGetRecord()
                var
                    Item: Record Item;
                    TrackSpec: Record "Tracking Specification";
                    ReservEntry: Record "Reservation Entry";
                begin
                    Description2 := '';
                    NewLot := '';
                    OldLot := '';
                    if Item.Get("Item Journal Line"."Item No.") then Description2 := Item."Description 2";
                    ReservEntry.Reset();
                    ReservEntry.SetRange("Item No.", "Item Journal Line"."Item No.");
                    ReservEntry.SetRange("Source Type", Database::"Item Journal Line");
                    ReservEntry.SetRange("Source ID", "Item Journal Line"."Journal Template Name");
                    ReservEntry.SetRange("Source Batch Name", "Item Journal Line"."Journal Batch Name");
                    ReservEntry.SetRange("Source Ref. No.", "Item Journal Line"."Line No.");
                    if ReservEntry.FindFirst() then begin
                        NewLot := ReservEntry."New Lot No.";
                        OldLot := ReservEntry."Lot No.";
                    end;
                end;
            }
            trigger OnAfterGetRecord()
            begin
                Clear(CreatedByName);
                if UserRec.Get("Item Journal Head".SystemCreatedBy) then
                    CreatedByName := UserRec."User Name";
            end;
        }
    }
    var
        NewLot: Code[50];
        OldLot: Code[50];
        Description2: Text[200];
        UserRec: Record User;
        CreatedByName: Text[100];
}