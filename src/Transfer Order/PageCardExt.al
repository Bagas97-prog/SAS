pageextension 50212 "Transfer Order Ext" extends "Transfer Order"
{
    actions
    {
        modify("&Print")
        {
            Visible = false;
        }
        addafter("&Print")
        {
            action(PrintIT)
            {
                ApplicationArea = All;
                Caption = '&Print';
                Ellipsis = true;
                Image = Print;
                ToolTip = 'Prepare to print the document. A report request window for the document opens where you can specify what to include on the print-out.';

                trigger OnAction()
                var
                    TransOrd: Record "Transfer Header";
                begin
                    TransOrd.SetRange("No.", Rec."No.");
                    TransOrd.FindFirst();
                    Report.Run(50202, true, true, TransOrd);
                end;
            }
        }
        addafter("&Print_Promoted")
        {
            actionref(PrintIT_Promoted; PrintIT) { }
        }

    }
}