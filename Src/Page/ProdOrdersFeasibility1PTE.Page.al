page 50081 "Prod. Orders Feasibility 1 PTE"
{
    ApplicationArea = All;
    Caption = 'Prod. Orders Feasibility 1';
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
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                    StyleExpr = RecStyle;
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    StyleExpr = RecStyle;
                    Visible = false;
                }
                field("Feasibility Line No."; Rec."Feasibility Line No.")
                {
                    StyleExpr = RecStyle;
                    Visible = false;
                }
                field("Prod. Order Line No."; Rec."Prod. Order Line No.")
                {
                    StyleExpr = RecStyle;
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    StyleExpr = RecStyle;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                    StyleExpr = RecStyle;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    StyleExpr = RecStyle;
                }
                field("Component Description"; Rec."Component Description")
                {
                    StyleExpr = RecStyle;
                }
                field("Base Unit of Measure"; Rec."Base Unit of Measure")
                {
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Visible = false;
                }
                field("Planning Group"; Rec."Planning Group")
                {
                    Visible = false;
                }
                field("Remaining Qty. (Base)"; Rec."Remaining Qty. (Base)")
                {
                    BlankZero = true;
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("Expected Qty. (Base)"; Rec."Expected Qty. (Base)")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("Remaining Quantity"; Rec."Remaining Quantity")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("Expected Quantity"; Rec."Expected Quantity")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("Calculation Formula"; Rec."Calculation Formula")
                {
                    Visible = false;
                }
                field("Global Inventory"; Rec."Global Inventory")
                {
                    BlankZero = true;
                }
                field("Internal Location"; Rec."Internal Location")
                {
                }
                field("Internal Inventory"; Rec."Internal Inventory")
                {
                    BlankZero = true;

                    trigger OnDrillDown()
                    begin
                        if Rec."Internal Inventory" <> 0 then
                            F_DrillDownInternalInventory();
                    end;
                }
                field("Int. Reserved Quantity (Base)"; Rec."Int. Reserved Quantity (Base)")
                {
                    BlankZero = true;
                }
                field("Int. Qty. used Other (Base)"; Rec."Int. Qty. Already Used (Base)")
                {
                    BlankZero = true;

                    trigger OnDrillDown()
                    begin
                        if Rec."Int. Qty. Already Used (Base)" > 0 then
                            F_DrillDownInternalQtyAlreadyUsed();
                    end;
                }
                field("External Location"; Rec."External Location")
                {
                    Visible = false;
                }
                field("External Inventory"; Rec."External Inventory")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 5;

                    trigger OnDrillDown()
                    begin
                        if Rec."External Inventory" <> 0 then
                            F_DrillDownExternalInventory();
                    end;
                }
                field("Subc. Reserved Quantity (Base)"; Rec."Ext. Reserved Quantity (Base)")
                {
                    BlankZero = true;
                }
                field("Subc. Qty. used Other (Base)"; Rec."Ext. Qty. Already Used (Base)")
                {
                    BlankZero = true;

                    trigger OnDrillDown()
                    begin
                        if Rec."Ext. Qty. Already Used (Base)" > 0 then
                            F_DrillDownExternalQtyAlreadyUsed();
                    end;
                }
                field("Reserved from Transfers (Base)"; Rec."Reserved from Transfers (Base)")
                {
                    BlankZero = true;
                }
                field("Qty. in Transfer Order"; Rec."Qty. in Transfer Order")
                {
                    BlankZero = true;

                    trigger OnDrillDown()
                    begin
                        if Rec."Qty. in Transfer Order" > 0 then
                            F_DrillDownQtyInTransferOrder();
                    end;
                }
                field("Qty. in Transit"; Rec."Qty. in Transit")
                {
                    BlankZero = true;

                    trigger OnDrillDown()
                    begin
                        if Rec."Qty. in Transit" > 0 then
                            F_DrillDownQtyInTransit();
                    end;
                }
                field("Internal Inventory Other Loc."; Rec."Internal Inventory Other Loc.")
                {
                    BlankZero = true;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        if Rec."Internal Inventory Other Loc." > 0 then
                            F_DrillDownInternalInventoryOtherLoc();
                    end;
                }
                field("Total Subc. Rem. Qty. (Base)"; Rec."Total Ext. Rem. Qty. (Base)")
                {
                    BlankZero = true;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        if Rec."Total Ext. Rem. Qty. (Base)" > 0 then
                            F_DrillDownTotalSubcRemQty();
                    end;
                }
                field("Qty. on Int. Component Lines"; Rec."Qty. on Int. Component Lines")
                {
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        if Rec."Qty. on Int. Component Lines" > 0 then
                            F_DrillDownQtyOnIntComponentLines();
                    end;
                }
                field("Expected Receipt Qty. (Base)"; Rec."Expected Inbound Qty. (Base)")
                {
                    BlankZero = true;

                    trigger OnDrillDown()
                    begin
                        if Rec."Expected Inbound Qty. (Base)" > 0 then
                            F_DrillDownExpectedReceiptQty();
                    end;
                }
                field("Not Feasible"; Rec."Not Feasible")
                {
                }
                field("Partially Feasible"; Rec."Partially Feasible")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ItemCard)
            {
                ApplicationArea = All;
                Caption = 'Item Card';
                Image = EditLines;
                RunObject = page "Item Card";
                RunPageLink = "No." = field("Item No.");
                RunPageMode = View;
            }
            action(Availability)
            {
                ApplicationArea = All;
                Caption = 'Availability';
                Image = Trace;

                trigger OnAction()
                var
                    L_CProduction: Codeunit "Production Codeunit FLE";
                begin
                    //l'ubicazione non la passo, così vengono mostrate tutte le ubicazioni (anche quella del terzista)
                    if Rec."Item No." <> '' then
                        L_CProduction.ShowItemAvailability(Rec."Item No.", Rec."Variant Code", '');
                end;
            }
            //TODO Gruppo che sarà da spostare in Flex_Manufacturing_Interface perché la pagina è nella starter
            group(BinContent)
            {
                Caption = 'Bin Content';
                action(BinContentInternalLocation)
                {
                    Caption = 'Bin Content Internal Location';
                    Enabled = BBinContentInternalLocationEnabled;
                    Image = BinContent;

                    trigger OnAction()
                    var
                        L_FProdOrderFeasibility: Page "Prod. Orders Feasibility PTE";
                    begin
                        L_FProdOrderFeasibility.ShowBinContent(Rec."Item No.", Rec."Variant Code", Rec."Internal Location");
                    end;
                }
                action(BinContentExternalLocation)
                {
                    Caption = 'Bin Content External Location';
                    Enabled = BBinContentExternalLocationEnabled;
                    Image = GetBinContent;

                    trigger OnAction()
                    var
                        L_FProdOrderFeasibility: Page "Prod. Orders Feasibility PTE";
                    begin
                        L_FProdOrderFeasibility.ShowBinContent(Rec."Item No.", Rec."Variant Code", Rec."External Location");
                    end;
                }
            }
            //Merce ancora nell'ubicazione ma già destinata altrove, quindi non riservata dal calcolo
            group(OutboundTransfers)
            {
                Caption = 'Outbound Transfers';
                action(OutboundTransfersInternalLocation)
                {
                    ApplicationArea = All;
                    Caption = 'Outbound Transfers from Internal Location';
                    Enabled = BOutboundTransfersInternalEnabled;
                    Image = TransferOrder;
                    ToolTip = 'Shows the lines of the transfer orders from the internal location of the line, to any destination, with a quantity of the component still to be shipped. This material is still in the internal inventory, but it is not reserved for the production orders because it is already destined to another location.';

                    trigger OnAction()
                    begin
                        F_ShowOutboundTransferLines(Rec."Internal Location");
                    end;
                }
                action(OutboundTransfersExternalLocation)
                {
                    ApplicationArea = All;
                    Caption = 'Outbound Transfers from Subcontractor';
                    Enabled = BOutboundTransfersExternalEnabled;
                    Image = TransferOrder;
                    ToolTip = 'Shows the lines of the transfer orders from the subcontracting location of the line, to any destination, with a quantity of the component still to be shipped. This material is still in the external inventory, but it is not reserved for the production orders because it is already destined to another location.';

                    trigger OnAction()
                    begin
                        F_ShowOutboundTransferLines(Rec."External Location");
                    end;
                }
            }
            action(ViewNotFullyFeasibleComponents)
            {
                ApplicationArea = All;
                Caption = 'View Not Fully Feasible Components';
                Image = ViewDocumentLine;

                trigger OnAction()
                var
                    L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
                    L_AllComponentFeasibleMsg: Label 'All components of all production orders are fully feasible.';
                begin
                    //Marco i componenti di tutte le righe di testata, così la vista resta attiva cambiando riga.
                    //Uso una copia senza filtri per non dipendere dai filtri della pagina
                    L_RTempProdOrderFeasibility1.Copy(Rec, true);
                    L_RTempProdOrderFeasibility1.Reset();
                    L_RTempProdOrderFeasibility1.FilterGroup(-1);
                    L_RTempProdOrderFeasibility1.SetRange("Not Feasible", true);
                    L_RTempProdOrderFeasibility1.SetRange("Partially Feasible", true);
                    L_RTempProdOrderFeasibility1.FilterGroup(0);
                    //Senza componenti da mostrare la vista risulterebbe vuota senza spiegazione
                    if L_RTempProdOrderFeasibility1.IsEmpty then
                        Error(L_AllComponentFeasibleMsg);

                    Rec.ClearMarks();
                    if L_RTempProdOrderFeasibility1.FindSet() then
                        repeat
                            Rec.Get(L_RTempProdOrderFeasibility1."Feasibility Line No.", L_RTempProdOrderFeasibility1."Line No.");
                            Rec.Mark(true);
                        until L_RTempProdOrderFeasibility1.Next() = 0;
                    Rec.MarkedOnly(true);
                end;
            }
            action(ViewAllComponents)
            {
                ApplicationArea = All;
                Caption = 'View All Components';
                Image = ReviewWorksheet;

                trigger OnAction()
                begin
                    Rec.MarkedOnly(false);
                    Rec.ClearMarks();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        F_SetStyle();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        F_SetControls();
    end;

    var
        RTempProdOrderFeasibility, RTempProdOrderFeasibilitySave : Record "Prod. Order Feasibility PTE" temporary;
        BBinContentExternalLocationEnabled, BBinContentInternalLocationEnabled : Boolean;
        BDrillDownDisabledForDueDateChange: Boolean;
        BOutboundTransfersExternalEnabled, BOutboundTransfersInternalEnabled : Boolean;
        HighlightVariantCode: Code[10];
        HighlightItemNo: Code[20];
        InternalLocationFilter: Text;
        RecStyle: Text;

    procedure GetTmpRec(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE")
    begin
        RTempProdOrderFeasibility.Copy(V_RTempProdOrderFeasibility, true);
        RTempProdOrderFeasibility.Reset();
        if RTempProdOrderFeasibility.FindSet() then
            repeat
                RTempProdOrderFeasibilitySave := RTempProdOrderFeasibility;
                RTempProdOrderFeasibilitySave.Insert();
            until RTempProdOrderFeasibility.Next() = 0;
        V_RTempProdOrderFeasibility1.Copy(Rec, true);
    end;

    procedure SetInternalLocationFilter(P_LocationFilter: Text)
    begin
        InternalLocationFilter := P_LocationFilter;
    end;

    local procedure F_SetStyle()
    var
        L_BHighlight: Boolean;
    begin
        //Il componente indicato nel filtro della pagina principale viene evidenziato in grassetto
        L_BHighlight := (HighlightItemNo <> '') and (Rec."Item No." = HighlightItemNo) and
                        ((HighlightVariantCode = '') or (Rec."Variant Code" = HighlightVariantCode));
        case true of
            Rec."Not Feasible":
                if L_BHighlight then
                    RecStyle := 'Unfavorable' //Rosso grassetto corsivo
                else
                    RecStyle := 'Attention'; //Rosso corsivo
            Rec."Partially Feasible":
                if L_BHighlight then
                    RecStyle := 'StrongAccent' //Blu grassetto
                else
                    RecStyle := 'AttentionAccent'; //Blu corsivo
            else
                if L_BHighlight then
                    RecStyle := 'Strong' //Grassetto
                else
                    RecStyle := '';
        end;
    end;

    procedure SetComponentToHighlight(P_ItemNo: Code[20]; P_VariantCode: Code[10])
    begin
        HighlightItemNo := P_ItemNo;
        HighlightVariantCode := P_VariantCode;
    end;

    local procedure F_SetControls()
    begin
        BBinContentInternalLocationEnabled := false;
        BBinContentExternalLocationEnabled := false;
        BOutboundTransfersInternalEnabled := false;
        BOutboundTransfersExternalEnabled := false;

        if Rec.IsEmpty then
            exit;

        BBinContentInternalLocationEnabled := Rec."Internal Location" <> '';
        BBinContentExternalLocationEnabled := Rec."External Location" <> '';
        //Senza ubicazione non ci sono trasferimenti in uscita da mostrare
        BOutboundTransfersInternalEnabled := Rec."Internal Location" <> '';
        BOutboundTransfersExternalEnabled := Rec."External Location" <> '';
    end;

    ///<summary>Mostra le righe degli ordini di trasferimento in uscita dall'ubicazione indicata con quantità del componente ancora da spedire.</summary>
    local procedure F_ShowOutboundTransferLines(P_FromLocationCode: Code[10])
    var
        L_RTransferLine: Record "Transfer Line";
    begin
        L_RTransferLine.FilterGroup(20);
        L_RTransferLine.SetRange("Transfer-from Code", P_FromLocationCode);
        L_RTransferLine.SetRange("Item No.", Rec."Item No.");
        L_RTransferLine.SetRange("Variant Code", Rec."Variant Code");
        L_RTransferLine.SetFilter("Outstanding Qty. (Base)", '<>%1', 0);
        L_RTransferLine.FilterGroup(0);
        Page.Run(0, L_RTransferLine);
    end;

    #region Funzioni DrillDown
    procedure EnableDrillDownOnInventoryUsedByOther()
    begin
        BDrillDownDisabledForDueDateChange := false;
    end;

    procedure DisableDrillDownOnInventoryUsedByOther()
    begin
        BDrillDownDisabledForDueDateChange := true;
    end;

    local procedure F_DrillDownInternalInventory()
    begin
        F_DrillDownLocationInventory(Rec."Internal Location", Rec."Item No.", Rec."Variant Code");
    end;

    local procedure F_DrillDownExternalInventory()
    begin
        F_DrillDownLocationInventory(Rec."External Location", Rec."Item No.", Rec."Variant Code");
    end;

    ///<summary>Mostra i movimenti contabili articolo del componente nell'ubicazione indicata, la cui somma è la giacenza fisica.</summary>
    local procedure F_DrillDownLocationInventory(P_LocationCode: Code[10]; P_ItemNo: Code[20]; P_VariantCode: Code[10])
    var
        L_RItemLedgerEntry: Record "Item Ledger Entry";
    begin
        L_RItemLedgerEntry.FilterGroup(20);
        L_RItemLedgerEntry.SetRange("Item No.", P_ItemNo);
        L_RItemLedgerEntry.SetRange("Variant Code", P_VariantCode);
        L_RItemLedgerEntry.SetRange("Location Code", P_LocationCode);
        L_RItemLedgerEntry.FilterGroup(0);
        Page.Run(0, L_RItemLedgerEntry);
    end;

    local procedure F_DrillDownInternalQtyAlreadyUsed()
    begin
        F_DrillDownProdOrderComponentsReservingInventory(0); //0: Internal
    end;

    local procedure F_DrillDownExternalQtyAlreadyUsed()
    begin
        F_DrillDownProdOrderComponentsReservingInventory(1); //1: External
    end;

    ///<summary>Mostra le righe componente degli ordini elaborati prima della riga che hanno riservato giacenza del componente.</summary>
    local procedure F_DrillDownProdOrderComponentsReservingInventory(P_InventoryType: Option Internal,External)
    var
        L_RProdOrderComponent: Record "Prod. Order Component";
        L_NoProdOrderFoundMsg: Label 'No production orders were found that reserve the inventory of component %1 before production order %2.';
    begin
        if BDrillDownDisabledForDueDateChange then
            exit;
        //Senza righe marcate, MarkedOnly mostrerebbe una pagina vuota: avviso l'utente
        if not Rec.MarkPrevProdOrderComponentsReservingInventory(P_InventoryType, L_RProdOrderComponent) then begin
            Message(L_NoProdOrderFoundMsg, Rec."Item No.", Rec."Prod. Order No.");
            exit;
        end;
        L_RProdOrderComponent.MarkedOnly(true);
        Page.Run(0, L_RProdOrderComponent);
    end;

    local procedure F_DrillDownInternalInventoryOtherLoc()
    var
        L_RItemLedgerEntry: Record "Item Ledger Entry";
    begin
        L_RItemLedgerEntry.FilterGroup(20);
        L_RItemLedgerEntry.SetRange("Item No.", Rec."Item No.");
        L_RItemLedgerEntry.SetRange("Variant Code", Rec."Variant Code");
        //L'ubicazione passata come parametro viene trattata come valore letterale
        L_RItemLedgerEntry.SetFilter("Location Code", '(' + InternalLocationFilter + ')&<>%1', Rec."Internal Location");
        Page.Run(0, L_RItemLedgerEntry);
    end;

    local procedure F_DrillDownTotalSubcRemQty()
    var
        L_RProdOrderComponent: Record "Prod. Order Component";
    begin
        L_RProdOrderComponent.FilterGroup(20);
        L_RProdOrderComponent.SetRange("Item No.", Rec."Item No.");
        L_RProdOrderComponent.SetRange("Variant Code", Rec."Variant Code");
        L_RProdOrderComponent.SetRange("Location Code", Rec."External Location");
        L_RProdOrderComponent.SetRange(Status, L_RProdOrderComponent.Status::Released);
        L_RProdOrderComponent.FilterGroup(0);
        Page.Run(0, L_RProdOrderComponent);
    end;

    local procedure F_DrillDownQtyOnIntComponentLines()
    var
        L_RProdOrderComponent: Record "Prod. Order Component";
    begin
        L_RProdOrderComponent.FilterGroup(20);
        L_RProdOrderComponent.SetRange("Item No.", Rec."Item No.");
        L_RProdOrderComponent.SetRange("Variant Code", Rec."Variant Code");
        L_RProdOrderComponent.SetRange("Location Code", Rec."Internal Location");
        L_RProdOrderComponent.SetRange(Status, L_RProdOrderComponent.Status::Released);
        L_RProdOrderComponent.FilterGroup(0);
        Page.Run(0, L_RProdOrderComponent);
    end;

    local procedure F_DrillDownQtyInTransferOrder()
    var
        L_RTransferLine: Record "Transfer Line";
        L_FProdOrdersFeasibility: Page "Prod. Orders Feasibility PTE";
    begin
        //Stesso filtro del calcolo del campo, così il dettaglio coincide con il valore
        L_RTransferLine.FilterGroup(20);
        L_FProdOrdersFeasibility.FilterTransferLineToSubcontractor(L_RTransferLine, Rec."External Location", Rec."Item No.", Rec."Variant Code");
        L_RTransferLine.SetFilter("Outstanding Qty. (Base)", '<>%1', 0);
        L_RTransferLine.FilterGroup(0);
        Page.Run(0, L_RTransferLine);
    end;

    local procedure F_DrillDownQtyInTransit()
    var
        L_RTransferLine: Record "Transfer Line";
        L_FProdOrdersFeasibility: Page "Prod. Orders Feasibility PTE";
    begin
        //Stesso filtro del calcolo del campo, così il dettaglio coincide con il valore
        L_RTransferLine.FilterGroup(20);
        L_FProdOrdersFeasibility.FilterTransferLineToSubcontractor(L_RTransferLine, Rec."External Location", Rec."Item No.", Rec."Variant Code");
        L_RTransferLine.SetFilter("Qty. in Transit (Base)", '<>%1', 0);
        L_RTransferLine.FilterGroup(0);
        Page.Run(0, L_RTransferLine);
    end;

    local procedure F_DrillDownExpectedReceiptQty()
    var
        L_RAssemblyHeader: Record "Assembly Header";
        L_RProdOrderLine: Record "Prod. Order Line";
        L_RPurchaseLine: Record "Purchase Line";
        L_FSubcontactorFeasibility: Page "Prod. Orders Feasibility PTE";
    begin
        //Ordini di produzione
        L_FSubcontactorFeasibility.FilterProdOrderLineForExpectedReceiptQty(L_RProdOrderLine, Rec."Item No.", Rec."Variant Code", Rec."Internal Location");
        if not L_RProdOrderLine.IsEmpty() then
            Page.Run(Page::"Prod. Order Line List", L_RProdOrderLine);

        //Ordini di acquisto
        L_FSubcontactorFeasibility.FilterPurchaseLineForExpectedReceiptQty(L_RPurchaseLine, Rec."Item No.", Rec."Variant Code", Rec."Internal Location");
        if not L_RPurchaseLine.IsEmpty() then
            Page.Run(Page::"Purchase Lines", L_RPurchaseLine);

        //Ordini di assemblaggio
        L_FSubcontactorFeasibility.FilterProdOrderLineForExpectedReceiptQty(L_RAssemblyHeader, Rec."Item No.", Rec."Variant Code", Rec."Internal Location");
        if not L_RAssemblyHeader.IsEmpty() then
            Page.Run(Page::"Assembly List", L_RAssemblyHeader);
    end;
    #endregion

    procedure GetRecComponent(var V_ItemNo: Code[20]; var V_VariantCode: Code[10])
    begin
        V_ItemNo := Rec."Item No.";
        V_VariantCode := Rec."Variant Code";
    end;

    procedure GetRecLocation(var V_InternalLocation: Code[10]; var V_ExternalLocation: Code[10])
    begin
        V_InternalLocation := Rec."Internal Location";
        V_ExternalLocation := Rec."External Location";
    end;

    ///<summary>Disattiva la vista dei soli componenti non completamente fattibili. Da chiamare a ogni nuovo calcolo, perché le marche si riferiscono alle righe precedenti.</summary>
    procedure ResetNotFullyFeasibleView()
    begin
        Rec.MarkedOnly(false);
        Rec.ClearMarks();
    end;

    procedure SetFiltersOnComponent(P_ItemNoFilter: Text; P_VariantCodeFilter: Text)
    begin
        Rec.FilterGroup(20);
        if P_ItemNoFilter = '' then
            Rec.SetRange("Item No.")
        else
            Rec.SetFilter("Item No.", P_ItemNoFilter);

        if P_VariantCodeFilter = '' then
            Rec.SetRange("Variant Code")
        else
            Rec.SetFilter("Variant Code", P_VariantCodeFilter);
        Rec.FilterGroup(0);
    end;

    procedure DeleteComponentForProdOrder(P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary)
    var
        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
    begin
        L_RTempProdOrderFeasibility1.Copy(Rec, true);
        L_RTempProdOrderFeasibility1.Reset();
        L_RTempProdOrderFeasibility1.SetRange(Status, P_RTempProdOrderFeasibility.Status);
        L_RTempProdOrderFeasibility1.SetRange("Prod. Order No.", P_RTempProdOrderFeasibility."Prod. Order No.");
        L_RTempProdOrderFeasibility1.SetRange("Feasibility Line No.", P_RTempProdOrderFeasibility."Feasibility Line No.");
        L_RTempProdOrderFeasibility1.DeleteAll(false);
    end;
}