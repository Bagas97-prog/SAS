pageextension 50213 "Item Reclass. Journal Ext" extends "Item Reclass. Journal"
{
    layout
    {
        addafter("New Location Code")
        {
            field(Remarks; Rec.Remarks)
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("&Print")
        {
            action(PrintIT)
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Print';
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';

                trigger OnAction()
                var
                    ItemJouLine: Record "Item Journal Line";
                begin
                    if ItemJouLine.Get(Rec."Journal Template Name", Rec."Journal Batch Name", Rec."Line No.") then begin
                        ItemJouLine.SetRecFilter();
                        Report.Run(50201, true, true, ItemJouLine)
                    end
                    else
                        Message('Item Journal Line tidak ditemukan.\Template: %1\Batch: %2\Line No.: %3', Rec."Journal Template Name", Rec."Journal Batch Name", Rec."Line No.");
                end;
            }
        }
        addafter("&Print_Promoted")
        {
            actionref(PrintIT_Promoted; PrintIT) { }
        }
        modify("&Print")
        {
            Visible = false;
        }
    }
}