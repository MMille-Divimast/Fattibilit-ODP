page 50082 "Prod. Orders Feasibility 2 PTE"
{
    ApplicationArea = All;
    Caption = 'Prod. Orders Feasibility 2';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Prod. Order Feasibility 1 PTE";
    SourceTableTemporary = true;
    SourceTableView = sorting(Status, "Prod. Order No.", "Feasibility Line No.", "Line No.")
                      order(ascending);

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                Editable = false;
                FreezeColumn = "Prod. Order No.";
                field(Status; Rec.Status)
                {
                }
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Feasibility Line No."; Rec."Feasibility Line No.")
                {
                    Visible = false;
                }
                field("Prod. Order Line No."; Rec."Prod. Order Line No.")
                {
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                //Fase dell'ordine: lo stesso componente può essere presente in più fasi dello stesso ordine
                field("Operation No."; RTempProdOrderFeasibility."Operation No.")
                {
                    Caption = 'Operation No.';
                }
                field("RTMPSubcFeas.Subcontractor"; RTempProdOrderFeasibility.Subcontractor)
                {
                    Caption = 'Subcontractor';
                }
                field("Subcontractor Name"; RTempProdOrderFeasibility."Subcontractor Name")
                {
                    Caption = 'Subcontractor Name';
                }
                field("Item No."; RTempProdOrderFeasibility."Item No.")
                {
                    Caption = 'Item No.';
                }
                field("Variant Code"; RTempProdOrderFeasibility."Variant Code")
                {
                    Caption = 'Variant Code';
                }
                field("Item Description"; RTempProdOrderFeasibility."Item Description")
                {
                    Caption = 'Item Description';
                }
                field("Planning Group"; RTempProdOrderFeasibility."Planning Group")
                {
                    Caption = 'Planning Group';
                    Visible = false;
                }
                field("Due Date"; RTempProdOrderFeasibility."Due Date")
                {
                    Caption = 'Due Date';
                }
                field("Starting Date"; RTempProdOrderFeasibility."Starting Date")
                {
                    Caption = 'Starting Date';
                }
                field("Ending Date"; RTempProdOrderFeasibility."Ending Date")
                {
                    Caption = 'Ending Date';
                }
                field("Full Feasible"; RTempProdOrderFeasibility."Full Feasible")
                {
                    Caption = 'Full Feasible';
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                }
                field("Remaining Qty. (Base)"; Rec."Remaining Qty. (Base)")
                {
                    BlankZero = true;
                }
                field("Int. Reserved Quantity (Base)"; Rec."Int. Reserved Quantity (Base)")
                {
                    BlankZero = true;
                }
                field("Ext. Reserved Quantity (Base)"; Rec."Ext. Reserved Quantity (Base)")
                {
                    BlankZero = true;
                }
                field("Reserved from Transfers (Base)"; Rec."Reserved from Transfers (Base)")
                {
                    BlankZero = true;
                }
                field("Partially Feasible"; Rec."Partially Feasible")
                {
                }
                field("Not Feasible"; Rec."Not Feasible")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(A_ItemCard)
            {
                ApplicationArea = All;
                Caption = 'Item Card';
                Image = EditLines;
                ShortcutKey = 'Shift+Ctrl+C';

                trigger OnAction()
                var
                    L_RItem: Record Item;
                    L_PGItemCard: Page "Item Card";
                begin
                    if L_RItem.Get(RTempProdOrderFeasibility."Item No.") then begin
                        L_PGItemCard.SetRecord(L_RItem);
                        L_PGItemCard.Editable(false);
                        L_PGItemCard.Run();
                    end
                end;
            }
            action(A_Disponibilita)
            {
                ApplicationArea = All;
                Caption = 'Availability';
                Image = Trace;

                trigger OnAction()
                var
                    L_CProduction: Codeunit "Production Codeunit FLE";
                begin
                    //Disponibilità dell'articolo prodotto dall'ordine, in tutte le ubicazioni
                    if RTempProdOrderFeasibility."Item No." <> '' then
                        L_CProduction.ShowItemAvailability(RTempProdOrderFeasibility."Item No.", RTempProdOrderFeasibility."Variant Code", '');
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if not RTempProdOrderFeasibility.Get(Rec."Feasibility Line No.") then
            Clear(RTempProdOrderFeasibility);
    end;

    var
        RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary;

    procedure GetTmpRec(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE"; var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE")
    begin
        Rec.Copy(V_RTempProdOrderFeasibility1, true);
        RTempProdOrderFeasibility.Copy(V_RTempProdOrderFeasibility, true);
        exit;
    end;
}
