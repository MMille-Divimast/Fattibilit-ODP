page 50080 "Prod. Orders Feasibility PTE"
{
    ApplicationArea = All;
    Caption = 'Prod. Orders Feasibility';
    DeleteAllowed = false;
    InsertAllowed = false;
    MultipleNewLines = true;
    PageType = ListPlus;
    SourceTable = "Prod. Order Feasibility PTE";
    SourceTableTemporary = true;
    SourceTableView = sorting("Order Status", "Due Date", "Prod. Order No.", "Feasibility Line No.") order(ascending);
    UsageCategory = Tasks;

    layout
    {
        area(Content)
        {
            group(FiltersGroup)
            {
                Caption = 'Filters';
                grid(Grid0000001)
                {
                    ShowCaption = false;
                    group(ProdOrdersFiltersGroup)
                    {
                        Caption = 'Production Orders';
                        grid(Grid0000002)
                        {
                            ShowCaption = false;
                            field(SubcontractorNoFilter; SubcontractorNoFilter)
                            {
                                Caption = 'Subcontractor No.';

                                trigger OnValidate()
                                begin
                                    F_SetFilters();
                                    CurrPage.Update(false);
                                end;

                                trigger OnLookup(var Text: Text): Boolean
                                begin
                                    exit(F_LookupSubcontractorNo(Text));
                                end;
                            }
                            field(ItemNoFilter; ItemNoFilter)
                            {
                                Caption = 'Item No.';

                                trigger OnValidate()
                                begin
                                    F_SetFilters();
                                    CurrPage.Update(false);
                                end;

                                trigger OnLookup(var Text: Text): Boolean
                                begin
                                    exit(F_LookupItemNo(Text));
                                end;
                            }
                            field(StandardTaskCodeFilter; StandardTaskCodeFilter)
                            {
                                Caption = 'Standard Task Code';

                                trigger OnValidate()
                                begin
                                    F_SetFilters();
                                    CurrPage.Update(false);
                                end;

                                trigger OnLookup(var Text: Text): Boolean
                                begin
                                    exit(F_LookupStandardTaskCode(Text));
                                end;
                            }
                        }
                        grid(Grid0000003)
                        {
                            field(DueDateToFilter; DueDateToFilter)
                            {
                                Caption = 'Up To Due Date';

                                trigger OnValidate()
                                begin
                                    F_SetFilters();
                                    CurrPage.Update(false);
                                end;
                            }
                            field(IncludeFirmPlanned; BIncludeFirmPlanned)
                            {
                                Caption = 'Include Firm Planned Orders';
                                ToolTip = 'Specifies whether firm planned production orders are included in the feasibility calculation.';

                                trigger OnValidate()
                                begin
                                    F_ReloadPageToApplyOption();
                                end;
                            }
                            field(BCalcReservationBasedOnMaxFeasibleQty; BCalcReservationBasedOnMaxFeasibleQty)
                            {
                                Caption = 'Limit Reservation by Min. Comp. Avail.';
                                ToolTip = 'Specifies whether component reservation is limited by the lowest feasible quantity in the production order, instead of reserving the maximum possible quantity.';

                                trigger OnValidate()
                                begin
                                    F_ReloadPageToApplyOption();
                                end;
                            }
                        }
                    }
                    group(ComponentsFiltersGroup)
                    {
                        Caption = 'Components';
                        grid(Grid0000004)
                        {
                            ShowCaption = false;
                            field(ItemNoComponentFilter; ItemNoComponentFilter)
                            {
                                Caption = 'Item No.';

                                trigger OnValidate()
                                var
                                    L_RItem: Record Item;
                                    L_RItemVariant: Record "Item Variant";
                                begin
                                    IsComponentFilterSet := ItemNoComponentFilter <> '';
                                    VariantCodeComponentFilter := '';
                                    BEnableComponentVariantCodeFilter := false;
                                    if IsComponentFilterSet then begin
                                        L_RItem.Get(ItemNoComponentFilter);
                                        L_RItemVariant.SetRange("Item No.", ItemNoComponentFilter);
                                        BEnableComponentVariantCodeFilter := not L_RItemVariant.IsEmpty;
                                    end;
                                    F_ApplyComponentFilter();
                                end;

                                trigger OnLookup(var Text: Text): Boolean
                                begin
                                    exit(F_LookupComponentItemNo(Text));
                                end;
                            }
                            field(VariantCodeComponentFilter; VariantCodeComponentFilter)
                            {
                                Caption = 'Variant Code';
                                Editable = BEnableComponentVariantCodeFilter;
                                Enabled = BEnableComponentVariantCodeFilter;

                                trigger OnValidate()
                                var
                                    L_RItemVariant: Record "Item Variant";
                                begin
                                    if VariantCodeComponentFilter <> '' then
                                        L_RItemVariant.Get(ItemNoComponentFilter, VariantCodeComponentFilter);
                                    F_ApplyComponentFilter();
                                end;

                                trigger OnLookup(var Text: Text): Boolean
                                begin
                                    exit(F_LookupVariantCode(Text, ItemNoComponentFilter));
                                end;
                            }
                        }
                    }
                }
            }
            group(ProdOrderLines)
            {
                Caption = 'Prod. Order Lines';

                repeater(FieldList)
                {
                    IndentationColumn = Rec."Feasibility Line No."; //Proprietà definita solo per impedire l'ordinamento

                    field(Status; Rec.Status)
                    {
                        Editable = false;
                        StyleExpr = RecStyle;
                    }
                    field("Prod. Order No."; Rec."Prod. Order No.")
                    {
                        AssistEdit = false;
                        DrillDown = false;
                        Editable = false;
                        Lookup = false;
                        StyleExpr = RecStyle;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        AssistEdit = false;
                        DrillDown = false;
                        Editable = false;
                        Lookup = false;
                        StyleExpr = RecStyle;
                    }
                    field("Variant Code"; Rec."Variant Code")
                    {
                        Editable = false;
                        StyleExpr = RecStyle;
                    }
                    field("Item Description"; Rec."Item Description")
                    {
                        Editable = false;
                        StyleExpr = RecStyle;
                    }
                    field("Operation No."; Rec."Operation No.")
                    {
                        Editable = false;
                    }
                    field(Subcontractor; Rec.Subcontractor)
                    {
                        AssistEdit = false;
                        DrillDown = false;
                        Editable = false;
                        Lookup = false;
                    }
                    field("Subcontractor Name"; Rec."Subcontractor Name")
                    {
                        Editable = false;
                    }
                    field("Subcontracting Location Code"; Rec."Subcontracting Location Code")
                    {
                        Editable = false;
                    }
                    field("Feasibility Line No."; Rec."Feasibility Line No.")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("Prod. Order Line No."; Rec."Prod. Order Line No.")
                    {
                        Visible = false;
                    }
                    field("Planning Group"; Rec."Planning Group")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("Due Date"; Rec."Due Date")
                    {
                        trigger OnValidate()
                        var
                            L_RProductionOrder: Record "Production Order";
                            L_ProdOrderNotExistErr: Label 'Unable to proceed with the modification of the due date. Production order %1 %2 does not exist.';
                            L_ReloadToDueDateChangesConfirm: Label 'The page must be reloaded to recalculate the feasibility of production orders. Alternatively, you can do this later, but component inventory commitments may be inaccurate and most of the page''s functionality will be disabled. Do you want to continue?';
                        begin
                            if xRec."Due Date" = Rec."Due Date" then
                                exit;
                            if not L_RProductionOrder.Get(Rec.Status, Rec."Prod. Order No.") then
                                Error(L_ProdOrderNotExistErr, Rec.Status, Rec."Prod. Order No.");

                            L_RProductionOrder.SetUpdateEndDate();
                            L_RProductionOrder.Validate("Due Date", Rec."Due Date");
                            L_RProductionOrder.Modify(true);

                            if CConfirmManagement.GetResponseOrDefault(L_ReloadToDueDateChangesConfirm, false) then
                                F_LoadData()
                            else
                                F_DisableActionAndDrillDownAtDueDateChange();
                            CurrPage.Update(false);
                        end;
                    }
                    field("Starting Date"; Rec."Starting Date")
                    {
                        Editable = false;
                    }
                    field("Starting Time"; Rec."Starting Time")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("Ending Date"; Rec."Ending Date")
                    {
                        Editable = false;
                    }
                    field("Ending Time"; Rec."Ending Time")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("Base Unit of Measure"; Rec."Base Unit of Measure")
                    {
                        AssistEdit = false;
                        DrillDown = false;
                        Editable = false;
                        Lookup = false;
                    }
                    field("Unit of Measure Code"; Rec."Unit of Measure Code")
                    {
                        AssistEdit = false;
                        DrillDown = false;
                        Editable = false;
                        Lookup = false;
                        Visible = false;
                    }
                    field("Quantity (Base)"; Rec."Operation Quantity (Base)")
                    {
                        BlankZero = true;
                        Editable = false;
                    }
                    field("Remaining Qty. (Base)"; Rec."Operation Rem. Qty. (Base)")
                    {
                        BlankZero = true;
                        Editable = false;
                    }
                    field("Finished Qty. (Base)"; Rec."Operation Finished Qty. (Base)")
                    {
                        BlankZero = true;
                        Editable = false;
                        //Evidenzio il finito negativo: è un dato da correggere (nel calcolo viene considerato 0)
                        StyleExpr = FinishedQtyStyle;
                    }
                    field("Pending Consumption Only"; Rec."Pending Consumption Only")
                    {
                        Editable = false;
                    }
                    field("Int. Feasible Quantity (Base)"; Rec."Int. Feasible Quantity (Base)")
                    {
                        BlankZero = true;
                        Editable = false;
                    }
                    field("Subc. Feasible Quantity (Base)"; Rec."Ext. Feasible Quantity (Base)")
                    {
                        BlankZero = true;
                        Editable = false;
                    }
                    field("Incoming Feasible Qty. (Base)"; Rec."Incoming Feasible Qty. (Base)")
                    {
                        BlankZero = true;
                        Visible = false;
                    }
                    field("TS Feasible Quantity (Base)"; Rec."TS Feasible Quantity (Base)")
                    {
                        BlankZero = true;
                        Editable = false;
                    }
                    field("Full Feasible"; Rec."Full Feasible")
                    {
                        Editable = false;
                    }
                    field("Full Feasible SubC"; Rec."Full Feasible Externally")
                    {
                        Editable = false;
                    }
                    field("Full Feasible Transfer"; Rec."Full Feasible Transfer")
                    {
                        Editable = false;
                    }
                    field("Waiting for Transfers"; Rec."Waiting for Transfers")
                    {
                    }
                    field("Partially Feasible"; Rec."Partially Feasible")
                    {
                        Editable = false;
                    }
                }
            }
            part(ComponentsPart; "Prod. Orders Feasibility 1 PTE")
            {
                Caption = 'Prod. Order Components';
                SubPageLink = "Feasibility Line No." = field("Feasibility Line No.");
                UpdatePropagation = Both;
            }
            part(ConflictPart; "Prod. Orders Feasibility 2 PTE")
            {
                Caption = 'Prod. Orders With Component';
                Provider = ComponentsPart;
                SubPageLink = "Item No." = field("Item No."),
                                  "Variant Code" = field("Variant Code");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(LoadData)
            {
                Caption = 'Load';
                Ellipsis = true;
                Image = Start;
                ShortcutKey = 'Ctrl+F7';
                ToolTip = 'Starts the feasibility calculation for the production orders.';

                trigger OnAction()
                var
                    L_LoadPageConfirm: Label 'Proceed with the feasibility calculation for the production orders?';
                begin
                    if not CConfirmManagement.GetResponseOrDefault(L_LoadPageConfirm, false) then
                        exit;
                    F_LoadData();
                end;
            }
            group(Filters)
            {
                Caption = 'Filters';
                action(ViewAllOrders)
                {
                    Caption = 'View All Orders';
                    Enabled = BFeasibleOnly and BFeasibleFilterEnabled;
                    Image = OrderList;
                    ToolTip = 'Allows you to view all production orders, both feasible and non-feasible.';
                    Visible = BFeasibleOnly;

                    trigger OnAction()
                    begin
                        BFeasibleOnly := false;
                        F_SetFilters();
                        CurrPage.Update();
                    end;
                }
                action(ViewOnlyFeasibleOrders)
                {
                    Caption = 'View Only Feasible Orders';
                    Enabled = not BFeasibleOnly and BFeasibleFilterEnabled;
                    Image = RegisterPick;
                    ToolTip = 'Allows you to view only feasible production orders.';
                    Visible = not BFeasibleOnly;

                    trigger OnAction()
                    begin
                        BFeasibleOnly := true;
                        F_SetFilters();
                        CurrPage.Update();
                    end;
                }
                group(InventoryComponentsFilters)
                {
                    Caption = 'Components Filters';
                    action(FilterProdOrdersForComponentUsingInternalInventory)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Prod. Ord. Reserving Internal Inventory Of The Component';
                        Enabled = BInternalInventoryComponentsFilterEnabled;
                        Image = FilterLines;
                        ToolTip = 'Allows you to identify the production orders that use the internal inventory related to the currently selected component.';
                        Visible = (not BComponentUsingInventoryFilterApplied);

                        trigger OnAction()
                        var
                            L_NoProdThatReserveInventory: Label 'For the selected component there are no production orders that reserve internal inventory.';
                        begin
                            if not F_FilterProdOrdersForComponentUsingInventory(0) then begin //0: Internal
                                Message(L_NoProdThatReserveInventory);
                                exit;
                            end;
                            BComponentUsingInventoryFilterApplied := true;
                        end;
                    }
                    action(FilterProdOrdersForComponentUsingExternalInventory)
                    {
                        ApplicationArea = All;
                        Caption = 'Filter Prod. Ord. Reserving External Inventory Of The Component';
                        Enabled = BExternalInventoryComponentsFilterEnabled;
                        Image = FilterLines;
                        ToolTip = 'Allows you to identify the production orders that use the external inventory related to the currently selected component.';
                        Visible = (not BComponentUsingInventoryFilterApplied);

                        trigger OnAction()
                        var
                            L_NoProdThatReserveInventory: Label 'For the selected component there are no production orders that reserve external inventory.';
                        begin
                            if not F_FilterProdOrdersForComponentUsingInventory(1) then begin //1: External
                                Message(L_NoProdThatReserveInventory);
                                exit;
                            end;
                            BComponentUsingInventoryFilterApplied := true;
                        end;
                    }
                    action(RemoveFilterOnProdOrderComponent)
                    {
                        ApplicationArea = All;
                        Caption = 'Remove Filter on Prod. Ord. Component';
                        Image = ClearFilter;
                        ToolTip = 'Removes the filters currently applied that limit the view to production orders using the internal or external inventory of the selected component, in order to display all production orders.';
                        Visible = BComponentUsingInventoryFilterApplied;

                        trigger OnAction()
                        begin
                            //Il filtro sugli ordini che riservano la giacenza esegue un Reset: riapplico tutti i filtri di vista (compreso il filtro componente)
                            F_ResetRec();
                            F_SetFilters();
                            CurrPage.ComponentsPart.Page.SetFiltersOnComponent('', '');
                            BComponentUsingInventoryFilterApplied := false;
                        end;
                    }
                }
            }
            group(TransferOrders)
            {
                Caption = 'Transfer Orders';
                action(CreateTransferOrderForSelectedComponents)
                {
                    ApplicationArea = All;
                    Caption = 'Create Transfer Order For Selected Components';
                    Enabled = BTransferOrderActionEnabled;
                    Image = NewTransferOrder;
                    ToolTip = 'It allows you to create a transfer order from the internal location to the subcontractor''s location for selected components.';

                    trigger OnAction()
                    var
                        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
                    begin
                        F_CheckThatProdOrderIsExternal(Rec);
                        L_RTempProdOrderFeasibility1.Copy(RTempProdOrderFeasibility1, true);
                        CurrPage.ComponentsPart.Page.SetSelectionFilter(L_RTempProdOrderFeasibility1);
                        F_CreateTransferOrder(L_RTempProdOrderFeasibility1);
                    end;
                }
                action(CreateTransferOrderForMissingComponents)
                {
                    ApplicationArea = All;
                    Caption = 'Create Transfer Order for Missing Components';
                    Enabled = BTransferOrderActionEnabled;
                    Image = NewTransferOrder;
                    ToolTip = 'It allows you to create a transfer order from the internal location to the subcontractor''s location for components with external inventory that is insufficient to cover the remaining quantity.';

                    trigger OnAction()
                    var
                        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
                    begin
                        F_CheckThatProdOrderIsExternal(Rec);
                        L_RTempProdOrderFeasibility1.Copy(RTempProdOrderFeasibility1, true);
                        L_RTempProdOrderFeasibility1.Reset();
                        L_RTempProdOrderFeasibility1.SetRange(Status, Rec.Status);
                        L_RTempProdOrderFeasibility1.SetRange("Prod. Order No.", Rec."Prod. Order No.");
                        L_RTempProdOrderFeasibility1.SetRange("Feasibility Line No.", Rec."Feasibility Line No.");
                        L_RTempProdOrderFeasibility1.SetFilter("External Location", '<>%1', '');
                        L_RTempProdOrderFeasibility1.SetFilter("Int. Reserved Quantity (Base)", '>%1', 0);
                        //Se nessun componente ha giacenza interna da trasferire tolgo il filtro: F_CreateTransferOrder mostra per ogni componente perché non viene trasferito
                        if L_RTempProdOrderFeasibility1.IsEmpty() then
                            L_RTempProdOrderFeasibility1.SetRange("Int. Reserved Quantity (Base)");
                        F_CreateTransferOrder(L_RTempProdOrderFeasibility1);
                    end;
                }
            }
        }
        area(Navigation)
        {
            group(ViewCard)
            {
                action(ViewItem)
                {
                    Caption = 'Item';
                    Enabled = BViewItemActionEnabled;
                    Image = EditLines;
                    RunObject = page "Item Card";
                    RunPageLink = "No." = field("Item No.");
                    RunPageMode = View;
                    RunPageOnRec = false;
                    ShortcutKey = 'Shift+Ctrl+C';
                    ToolTip = 'View or edit detailed information about the item.';
                }
                action(ViewProdOrder)
                {
                    Caption = 'Prod. Order';
                    Enabled = BViewProdOrderActionEnabled;
                    Image = SetupList;
                    ToolTip = 'View or edit detailed information about the prod. order.';

                    trigger OnAction()
                    begin
                        CProduction.ShowProductionOrder(Rec."Prod. Order No.", true, false);
                    end;
                }
                action(ViewSubcontractorOrders)
                {
                    Caption = 'Subcontractor Orders';
                    Enabled = BViewSubcontractorOrderActionEnabled;
                    Image = OrderTracking;
                    ToolTip = 'Shows all subcontracting orders that have not yet been completed.';

                    trigger OnAction()
                    var
                        L_RPurchLine: Record "Purchase Line";
                        L_RWorkCenter: Record "Work Center";
                        L_WorkCenterCode: Code[20];
                    begin
                        L_RPurchLine.Reset();
                        L_RPurchLine.SetCurrentKey("Document Type", "Buy-from Vendor No.");
                        L_RPurchLine.FilterGroup(20);
                        L_RPurchLine.SetRange("Document Type", L_RPurchLine."Document Type"::Order);
                        L_RPurchLine.SetFilter("Prod. Order No.", '<>%1', '');
                        L_RPurchLine.SetFilter("Outstanding Quantity", '>0');
                        L_RPurchLine.FilterGroup(0);
                        L_WorkCenterCode := Rec.Subcontractor;
                        if L_WorkCenterCode <> '' then
                            if L_RWorkCenter.Get(L_WorkCenterCode) then
                                L_RPurchLine.SetRange("Buy-from Vendor No.", L_RWorkCenter."Subcontractor No.");
                        Page.Run(Page::"Purchase Lines", L_RPurchLine);
                    end;
                }
            }
            action(Availability)
            {
                Caption = 'Availability';
                Enabled = BAvailabilityActionEnabled;
                Image = Trace;
                ToolTip = 'Allows you to view the availability of the item produced by the production order.';

                trigger OnAction()
                var
                    L_CProduction: Codeunit "Production Codeunit FLE";
                begin
                    //l'ubicazione non la passo, così vengono mostrate tutte le ubicazioni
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
                    ToolTip = 'Allows you to view the inventory of the item in the bins of the internal location.';

                    trigger OnAction()
                    begin
                        ShowBinContent(Rec."Item No.", Rec."Variant Code", Rec."Location Code");
                    end;
                }
                action(BinContentExternalLocation)
                {
                    Caption = 'Bin Content External Location';
                    Enabled = BBinContentExternalLocationEnabled;
                    Image = GetBinContent;
                    ToolTip = 'Allows you to view the inventory of the item in the bins of the external location.';

                    trigger OnAction()
                    begin
                        ShowBinContent(Rec."Item No.", Rec."Variant Code", Rec."Subcontracting Location Code");
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(LoadData_Promoted; LoadData)
                {
                }
                actionref(AllOrders_Promoted; ViewAllOrders)
                {
                }
                actionref(OnlyFeasibleOrders_Promoted; ViewOnlyFeasibleOrders)
                {
                }
                group(InventoryComponentsFilters_Promoted)
                {
                    Caption = 'Components Filters';
                    Visible = (not BComponentUsingInventoryFilterApplied);
                    actionref(FilterProdOrdersForComponentUsingInternalInventory_Promoted; FilterProdOrdersForComponentUsingInternalInventory)
                    {
                    }
                    actionref(FilterProdOrdersForComponentUsingExternalInventory_Promoted; FilterProdOrdersForComponentUsingExternalInventory)
                    {
                    }
                }
                actionref(RemoveFilterOnProdOrderComponent_Promoted; RemoveFilterOnProdOrderComponent)
                {
                }
                group(TransferOrders_Promoted)
                {
                    Caption = 'Transfer Orders';
                    actionref(CreateTransferOrderForSelectedComponents_Promoted; CreateTransferOrderForSelectedComponents)
                    {
                    }
                    actionref(CreateTransferOrderForMissingComponents_Promoted; CreateTransferOrderForMissingComponents)
                    {
                    }
                }
            }
            group(Category4)
            {
                Caption = 'View';
                actionref(ViewItem_Promoted; ViewItem)
                {
                }
                actionref(ViewProdOrder_Promoted; ViewProdOrder)
                {
                }
                actionref(ViewSubcontractorOrders_Promoted; ViewSubcontractorOrders)
                {
                }
                actionref(Availability_Promoted; Availability)
                {
                }
                group(BinContent_Promoted)
                {
                    Caption = 'Bin Content';
                    actionref(BinContentInternalLocation_Promoted; BinContentInternalLocation)
                    {
                    }
                    actionref(BinContentExternalLocation_Promoted; BinContentExternalLocation)
                    {
                    }
                }
            }
            // group(Category5)
            // {
            //     Caption = 'Production Order';
            //     actionref(QtyUpdateDate_Promoted; QtyUpdateDate)
            //     {
            //     }
            //     actionref(SubcontractionOrder_Promoted; SubcontractionOrder)
            //     {
            //     }
            // }
        }
    }

    trigger OnAfterGetRecord()
    begin
        F_SetStyle();
    end;

    trigger OnOpenPage()
    begin
        SubcontractorNoFilter := '';
        CurrPage.ComponentsPart.Page.GetTmpRec(Rec, RTempProdOrderFeasibility1);
        CurrPage.ConflictPart.Page.GetTmpRec(Rec, RTempProdOrderFeasibility1);
        RTempProdOrderFeasibility1_2.Copy(RTempProdOrderFeasibility1, true);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        F_SetControls();
    end;

    var
        RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
        RTempProdOrderFeasibility1_2: Record "Prod. Order Feasibility 1 PTE" temporary;
        TempRSubcFeas2: Record "TMP Subc. Feasibility 2 FLE" temporary;
        CConfirmManagement: Codeunit "Confirm Management";
        CGeneralManufacturing: Codeunit "General Manufacturing FLE";
        CProduction: Codeunit "Production Codeunit FLE";
        CSelectionFilterMgt: Codeunit SelectionFilterManagement;
        CUOMMgt: Codeunit "Unit of Measure Management";
        BAvailabilityActionEnabled, BViewItemActionEnabled, BViewProdOrderActionEnabled, BViewSubcontractorOrderActionEnabled : Boolean;
        BBinContentExternalLocationEnabled, BBinContentInternalLocationEnabled, BExternalInventoryComponentsFilterEnabled, BFeasibleFilterEnabled, BInternalInventoryComponentsFilterEnabled, BTransferOrderActionEnabled : Boolean;
        BCalcReservationBasedOnMaxFeasibleQty: Boolean;
        BComponentUsingInventoryFilterApplied: Boolean;
        BDisableActionAndDrillDownAtDueDateChange: Boolean;
        BEnableComponentVariantCodeFilter: Boolean;
        BFeasibleOnly: Boolean;
        BIncludeFirmPlanned: Boolean;
        IsComponentFilterSet: Boolean;
        VariantCodeComponentFilter: Code[10];
        ItemNoComponentFilter: Code[20];
        DueDateToFilter: Date;
        IsInternalLocationCache: Dictionary of [Code[10], Boolean]; // Cod. ubicazione, indica se l'ubicazione è interna (F_FilterInternalLocations)
        ExpectedReceiptQtyForComponent: Dictionary of [Code[10], Dictionary of [Text, Decimal]]; // Cod. ubicazione interna, Nr. articolo + Cod. variante, Qtà prevista in entrata
        GlobalQtyInTransferOrderPerInternalLocationAndComponent: Dictionary of [Code[10], Dictionary of [Text, Decimal]]; // Cod. ubicazione di partenza (interna o del terzista), Nr. articolo + Cod. variante, Qtà ancora da spedire negli ordini di trasferimento in uscita
        TotalExternalInventoryAlreadyUsed: Dictionary of [Code[10], Dictionary of [Text, Decimal]]; // Cod. ubicazione esterna (conto lavoro del terzista), Nr. articolo + Cod. variante, Giacenza esterna già utilizzata
        TotalIncomingInventoryAlreadyUsed: Dictionary of [Code[10], Dictionary of [Text, Decimal]]; // Cod. ubicazione esterna (conto lavoro del terzista), Nr. articolo + Cod. variante, Merce in arrivo già utilizzata
        TotalInternalInventoryAlreadyUsed: Dictionary of [Code[10], Dictionary of [Text, Decimal]]; // Cod. ubicazione interna, Nr. articolo + Cod. variante, Giacenza interna già utilizzata
        ComponentQtyCache: Dictionary of [Text, Decimal]; // Chiave F_GetComponentQtyCacheKey, giacenze e totali del componente letti dal database
        CalculationSequence: Integer; // Progressivo che indica l'ordine di elaborazione delle righe nel calcolo della fattibilità
        FinishedQtyStyle: Text;
        InternalLocationFilter: Text;
        ItemNoFilter, StandardTaskCodeFilter, SubcontractorNoFilter : Text;
        RecStyle: Text;

    local procedure F_LoadData()
    begin
        //Il calcolo ricrea tutte le righe: azzero i filtri e le viste legati alle righe del calcolo precedente
        BComponentUsingInventoryFilterApplied := false;
        CurrPage.ComponentsPart.Page.SetFiltersOnComponent('', '');
        CurrPage.ComponentsPart.Page.ResetNotFullyFeasibleView();
        F_FillTable();
        F_ResetRec();
        F_SetFilters();
        if Rec.FindFirst() then;
    end;

    local procedure F_SetFilters()
    begin
        Rec.FilterGroup(20);
        if SubcontractorNoFilter <> '' then
            Rec.SetFilter(Subcontractor, SubcontractorNoFilter)
        else
            Rec.SetRange(Subcontractor);
        if ItemNoFilter <> '' then
            Rec.SetFilter("Item No.", ItemNoFilter)
        else
            Rec.SetRange("Item No.");
        if StandardTaskCodeFilter <> '' then
            Rec.SetFilter("Standard Task Code", StandardTaskCodeFilter)
        else
            Rec.SetRange("Standard Task Code");
        if BFeasibleOnly then
            Rec.SetRange("Full Feasible", true)
        else
            Rec.SetRange("Full Feasible");
        //Filtro data di scadenza di sola vista: il calcolo della fattibilità viene sempre eseguito su tutti gli ordini
        if DueDateToFilter <> 0D then
            Rec.SetRange("Due Date", 0D, DueDateToFilter)
        else
            Rec.SetRange("Due Date");
        //Filtro componente di sola vista: il calcolo della fattibilità viene sempre eseguito su tutti gli ordini
        if IsComponentFilterSet then begin
            F_UpdateComponentFilterMatch();
            Rec.SetRange("Component Filter Match", true);
        end else
            Rec.SetRange("Component Filter Match");
        Rec.FilterGroup(0);
    end;

    ///<summary>Imposta "Component Filter Match" sulle righe di testata che hanno, tra i componenti calcolati, quello indicato nel filtro con un rimanente ancora da consumare.</summary>
    local procedure F_UpdateComponentFilterMatch()
    var
        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
        L_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary;
    begin
        //Uso una copia condivisa per non spostare il record corrente della pagina
        L_RTempProdOrderFeasibility.Copy(Rec, true);
        L_RTempProdOrderFeasibility.Reset();
        L_RTempProdOrderFeasibility.ModifyAll("Component Filter Match", false, false);

        L_RTempProdOrderFeasibility1.Copy(RTempProdOrderFeasibility1, true);
        L_RTempProdOrderFeasibility1.Reset();
        L_RTempProdOrderFeasibility1.SetCurrentKey("Item No.", "Variant Code");
        L_RTempProdOrderFeasibility1.SetRange("Item No.", ItemNoComponentFilter);
        if VariantCodeComponentFilter <> '' then
            L_RTempProdOrderFeasibility1.SetRange("Variant Code", VariantCodeComponentFilter);
        L_RTempProdOrderFeasibility1.SetFilter("Remaining Qty. (Base)", '>0');
        if L_RTempProdOrderFeasibility1.FindSet() then
            repeat
                //"Feasibility Line No." del componente corrisponde al "Feasibility Line No." della riga di testata
                if L_RTempProdOrderFeasibility.Get(L_RTempProdOrderFeasibility1."Feasibility Line No.") then
                    if not L_RTempProdOrderFeasibility."Component Filter Match" then begin
                        L_RTempProdOrderFeasibility."Component Filter Match" := true;
                        L_RTempProdOrderFeasibility.Modify(false);
                    end;
            until L_RTempProdOrderFeasibility1.Next() = 0;
    end;

    local procedure F_ApplyComponentFilter()
    begin
        CurrPage.ComponentsPart.Page.SetComponentToHighlight(ItemNoComponentFilter, VariantCodeComponentFilter);
        F_SetFilters();
        CurrPage.Update(false);
    end;

    local procedure F_SetStyle()
    begin
        case true of
            Rec."Full Feasible":
                RecStyle := 'Favorable';
            Rec."Partially Feasible":
                RecStyle := 'StrongAccent';
            else
                RecStyle := '';
        end;
        FinishedQtyStyle := '';
        if Rec."Operation Finished Qty. (Base)" < 0 then
            FinishedQtyStyle := 'Unfavorable';
    end;

    local procedure F_DisableAction()
    begin
        BBinContentInternalLocationEnabled := false;
        BBinContentExternalLocationEnabled := false;
        BTransferOrderActionEnabled := false;
        BFeasibleFilterEnabled := false;
        BViewItemActionEnabled := false;
        BViewProdOrderActionEnabled := false;
        BViewSubcontractorOrderActionEnabled := false;
        BAvailabilityActionEnabled := false;
        BInternalInventoryComponentsFilterEnabled := false;
        BExternalInventoryComponentsFilterEnabled := false;
    end;

    local procedure F_SetControls()
    var
        L_BIsProdOrderExternal: Boolean;
    begin
        F_SetStyle();
        F_DisableAction();

        if Rec.IsEmpty then
            exit;

        BViewItemActionEnabled := true;
        BViewProdOrderActionEnabled := true;
        BAvailabilityActionEnabled := true;

        if BDisableActionAndDrillDownAtDueDateChange then
            exit;

        BBinContentInternalLocationEnabled := Rec."Location Code" <> '';
        BBinContentExternalLocationEnabled := Rec."Subcontracting Location Code" <> '';
        L_BIsProdOrderExternal := F_CheckThatProdOrderIsExternal(Rec);
        if L_BIsProdOrderExternal then begin
            BTransferOrderActionEnabled := true;
            BViewSubcontractorOrderActionEnabled := true;
        end;
        BFeasibleFilterEnabled := true;

        RTempProdOrderFeasibility1_2.Reset();
        RTempProdOrderFeasibility1_2.FilterComponentByProdOrder(Rec);
        if not RTempProdOrderFeasibility1_2.IsEmpty then begin
            BInternalInventoryComponentsFilterEnabled := true;
            if L_BIsProdOrderExternal then
                BExternalInventoryComponentsFilterEnabled := true;
        end;
    end;

    local procedure F_ClearGlobalVar()
    begin
        Clear(TotalInternalInventoryAlreadyUsed);
        Clear(TotalExternalInventoryAlreadyUsed);
        Clear(TotalIncomingInventoryAlreadyUsed);
        Clear(GlobalQtyInTransferOrderPerInternalLocationAndComponent);
        //Le cache valgono solo per il singolo calcolo: tra un calcolo e l'altro i dati possono cambiare
        Clear(ExpectedReceiptQtyForComponent);
        Clear(IsInternalLocationCache);
        Clear(ComponentQtyCache);
        CalculationSequence := 0;
        BDisableActionAndDrillDownAtDueDateChange := false;
    end;

    local procedure F_FilterProdOrderLineToCalcFeasibility(var V_RProdOrderLine: Record "Prod. Order Line")
    begin
        //I filtri componente e data di scadenza sono solo di vista (F_SetFilters): escludere ordini dal calcolo falserebbe la giacenza già impegnata
        V_RProdOrderLine.SetCurrentKey(Status, "Due Date", "Prod. Order No.", "Line No.");
        //Non filtro il rimanente > 0: una riga con tutto l'output dichiarato può avere ancora componenti da prelevare (F_IsProdOrderLineToCalculate)
    end;

    ///<summary>Specifica se la riga ODP entra nel calcolo: ha ancora quantità da produrre o componenti da prelevare.</summary>
    local procedure F_IsProdOrderLineToCalculate(P_RProdOrderLine: Record "Prod. Order Line"): Boolean
    var
        L_RProdOrderComponent: Record "Prod. Order Component";
    begin
        if P_RProdOrderLine."Remaining Qty. (Base)" > 0 then
            exit(true);
        L_RProdOrderComponent.SetRange(Status, P_RProdOrderLine.Status);
        L_RProdOrderComponent.SetRange("Prod. Order No.", P_RProdOrderLine."Prod. Order No.");
        L_RProdOrderComponent.SetRange("Prod. Order Line No.", P_RProdOrderLine."Line No.");
        L_RProdOrderComponent.SetFilter("Remaining Qty. (Base)", '>0');
        exit(not L_RProdOrderComponent.IsEmpty);
    end;

    local procedure F_CreateInternalLocationFilter()
    var
        L_RLocation: Record Location;
    begin
        if InternalLocationFilter <> '' then
            exit;
        F_FilterInternalLocations(L_RLocation);
        InternalLocationFilter := L_RLocation.FLE_MakeLocationFilter();
        CurrPage.ComponentsPart.Page.SetInternalLocationFilter(InternalLocationFilter);
    end;

    local procedure F_FilterInternalLocations(var V_RLocation: Record Location)
    begin
        //escludo le ubicazioni di conto lavoro
        V_RLocation.SetRange("Vendor Subcontracting FLE", false);
        V_RLocation.SetRange("Customer Subcontracting FLE", false);

        //Escludo le ubicazioni di terze parti
        V_RLocation.SetRange("Third Party Properties FLE", false);

        //Escludo le ubicazioni escluse dal calcolo dell'MRP
        V_RLocation.SetRange("Excluded From MRP FLE", false);

        //Escludo le ubicazioni usate come in transito per gli ordini di trasferimento
        V_RLocation.SetRange("Use As In-Transit", false);
    end;

    local procedure F_FillTable()
    var
        L_RProdOrdL: Record "Prod. Order Line";
    begin
        F_ClearGlobalVar();

        F_CreateInternalLocationFilter();

        Rec.Reset();
        Rec.DeleteAll(false);
        RTempProdOrderFeasibility1.Reset();
        RTempProdOrderFeasibility1.DeleteAll(false);
        TempRSubcFeas2.Reset();
        TempRSubcFeas2.DeleteAll(false);
        Commit();

        L_RProdOrdL.Reset();
        F_FilterProdOrderLineToCalcFeasibility(L_RProdOrdL);

        //Evento per modificare i filtri sulle righe ODP da calcolare (senza IsHandled: non deve poter saltare il calcolo)
        OnBeforeCalcFeasibilityOnAfterSetFilterOnProdOrderLine(Rec,
                                                               L_RProdOrdL,
                                                               RTempProdOrderFeasibility1,
                                                               BIncludeFirmPlanned,
                                                               ItemNoComponentFilter,
                                                               VariantCodeComponentFilter);

        L_RProdOrdL.SetRange(Status, L_RProdOrdL.Status::Released);
        F_CalcFeasibility(L_RProdOrdL, Rec, RTempProdOrderFeasibility1);

        if BIncludeFirmPlanned then begin
            L_RProdOrdL.SetRange(Status, L_RProdOrdL.Status::"Firm Planned");
            F_CalcFeasibility(L_RProdOrdL, Rec, RTempProdOrderFeasibility1);
        end;

        //Abilito il drill down qui in modo che siano disattivati se il caricamento viene bloccato prima
        CurrPage.ComponentsPart.Page.EnableDrillDownOnInventoryUsedByOther();

        Rec.Reset();
    end;

    procedure F_CalcFeasibility(var V_RProdOrderLine: Record "Prod. Order Line"; var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary)
    var
        L_RItem: Record Item;
        L_RTempProdOrderFeasibilityCopy: Record "Prod. Order Feasibility PTE" temporary;
        L_RProdOrdRoutL: Record "Prod. Order Routing Line";
        L_RWorkCenter: Record "Work Center";
        L_CConfigProgressBar: Codeunit "Config. Progress Bar";
        L_SubcontractorLocationCode: Code[20];
        L_Counter, L_Counter2 : Integer;
        L_NoOfRecords: Integer;
        L_WindowsUpdateCount: Integer;
        L_FirmPlannedLbl: Label 'Firm Planned';
        L_ReleasedLbl: Label 'Released';
        L_TextProg01: Label 'Work in progress...';
        L_TextProg03: Label 'Processed %1 of %2';
        L_TextProg05: Label '%1 Production Orders';
        L_OrderStatusText: Text;
    begin
        if V_RProdOrderLine.FindSet() then begin
            //Impostazione parametri per finestra di caricamento in corso
            if GuiAllowed then begin
                L_NoOfRecords := V_RProdOrderLine.Count;
                L_WindowsUpdateCount := Round(((L_NoOfRecords * 2.5) / 100), 1); //Calcolo il 2,5% del totale. Sarà la frequenza di aggiornamento della finestra
                L_CConfigProgressBar.Init(L_NoOfRecords, 1, L_TextProg01);
                case V_RProdOrderLine.Status of
                    V_RProdOrderLine.Status::Released:
                        L_OrderStatusText := L_ReleasedLbl;
                    V_RProdOrderLine.Status::"Firm Planned":
                        L_OrderStatusText := L_FirmPlannedLbl;
                end;
            end;
            repeat
                if GuiAllowed then begin
                    L_Counter += 1;
                    L_Counter2 += 1;
                    if (L_Counter2 = L_WindowsUpdateCount) or (L_Counter = L_NoOfRecords) then begin
                        L_CConfigProgressBar.Update(StrSubstNo('%1 %2', StrSubstNo(L_TextProg03, L_Counter, L_NoOfRecords), StrSubstNo(L_TextProg05, L_OrderStatusText)));
                        L_Counter2 := 0;
                    end;
                end;
                if F_IsProdOrderLineToCalculate(V_RProdOrderLine) then begin
                    V_RTempProdOrderFeasibility.Init();
                    L_RItem.SetLoadFields(Description, "Planning Group FLE", "Item Category Code", "Base Unit of Measure");
                    if not L_RItem.Get(V_RProdOrderLine."Item No.") then
                        Clear(L_RItem);
                    //Il "Feasibility Line No." viene assegnato in F_CalcFeasibilityForRow
                    V_RTempProdOrderFeasibility.CopyFromProdOrderLine(V_RProdOrderLine);
                    V_RTempProdOrderFeasibility."Item Description" := L_RItem.Description;
                    V_RTempProdOrderFeasibility."Planning Group" := L_RItem."Planning Group FLE";
                    V_RTempProdOrderFeasibility."Base Unit of Measure" := L_RItem."Base Unit of Measure";

                    L_RTempProdOrderFeasibilityCopy := V_RTempProdOrderFeasibility;

                    //Riga per i componenti senza codice legame, prelevati a livello di ordine e sempre dall'ubicazione interna (comprende gli ODP senza ciclo).
                    //Viene elaborata prima delle fasi perché la data di scadenza di questi componenti è la data di inizio della riga ODP
                    if F_HasComponentsWithoutRoutingLinkToConsume(V_RProdOrderLine) then begin
                        V_RTempProdOrderFeasibility := L_RTempProdOrderFeasibilityCopy;
                        F_SetProdOrderLineQuantity(V_RTempProdOrderFeasibility, V_RProdOrderLine);
                        //Nessuna fase: la riga è interna
                        Clear(L_RProdOrdRoutL);
                        F_CalcFeasibilityForRow(V_RTempProdOrderFeasibility, V_RTempProdOrderFeasibility1, V_RProdOrderLine, L_RProdOrdRoutL);
                    end;

                    //Una riga per ogni fase del ciclo con codice legame
                    CGeneralManufacturing.FilterProdOrderRoutingLineFromProdOrderLine(L_RProdOrdRoutL, V_RProdOrderLine);
                    L_RProdOrdRoutL.SetFilter("Routing Link Code", '<>%1', '');
                    if L_RProdOrdRoutL.FindSet() then
                        repeat
                            //Riparto sempre dai dati della riga ODP, per non ereditare i valori della fase precedente
                            V_RTempProdOrderFeasibility := L_RTempProdOrderFeasibilityCopy;

                            V_RTempProdOrderFeasibility."Operation No." := L_RProdOrdRoutL."Operation No.";
                            V_RTempProdOrderFeasibility."Standard Task Code" := L_RProdOrdRoutL."Standard Task Code";
                            if L_RProdOrdRoutL."External Operation FLE" then begin
                                if GetSubcontractorLocationFromProdOrderRoutingLine(L_RProdOrdRoutL, L_RWorkCenter, L_SubcontractorLocationCode) then
                                    V_RTempProdOrderFeasibility."Subcontracting Location Code" := L_SubcontractorLocationCode;
                                V_RTempProdOrderFeasibility.Subcontractor := L_RProdOrdRoutL."Work Center No.";
                                V_RTempProdOrderFeasibility."Subcontractor Name" := L_RWorkCenter.Name;
                            end;

                            // Imposto le quantità dell'operazione
                            F_SetOperationQuantity(V_RTempProdOrderFeasibility, V_RProdOrderLine, L_RProdOrdRoutL);

                            F_CalcFeasibilityForRow(V_RTempProdOrderFeasibility, V_RTempProdOrderFeasibility1, V_RProdOrderLine, L_RProdOrdRoutL);
                        until L_RProdOrdRoutL.Next() = 0;
                end;
            until V_RProdOrderLine.Next() = 0;
            if GuiAllowed then
                L_CConfigProgressBar.Close();
        end;
    end;

    ///<summary>Inserisce una riga di testata con i suoi componenti e ne calcola la fattibilità.</summary>
    ///<param name="P_RProdOrderRoutingLine">Fase del ciclo; vuota per la riga dei componenti senza codice legame.</param>
    local procedure F_CalcFeasibilityForRow(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_RProdOrderLine: Record "Prod. Order Line"; P_RProdOrderRoutingLine: Record "Prod. Order Routing Line")
    var
        L_RProdOrdComp: Record "Prod. Order Component";
        L_ComponentIncomingFeasableQty, L_ComponentInternalFeasableQty, L_ComponentSubcontractorFeasableQty : Decimal;
        L_MinExternalFeasibleQty, L_MinExternalWithIncomingFeasibleQty, L_MinTotalFeasibleQty : Decimal;
    begin
        // Procedo con il calcolo della fattibilità solo se c'è della quantità rimanente
        if V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" <= 0 then
            exit;

        //Le quantità fattibili partono dal rimanente e vengono ridotte dai componenti; quella esterna solo per le fasi esterne
        L_MinExternalFeasibleQty := 0;
        if V_RTempProdOrderFeasibility.Subcontractor <> '' then
            L_MinExternalFeasibleQty := V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)";
        L_MinExternalWithIncomingFeasibleQty := L_MinExternalFeasibleQty;
        L_MinTotalFeasibleQty := V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)";

        V_RTempProdOrderFeasibility."Order Status" := Format(9 - P_RProdOrderLine.Status.AsInteger());
        //Progressivo di elaborazione: le righe con progressivo minore impegnano la giacenza per prime
        CalculationSequence += 1;
        V_RTempProdOrderFeasibility."Calculation Sequence" := CalculationSequence;
        //Il progressivo è unico per ogni riga del calcolo, quindi lo uso anche come nr. riga
        V_RTempProdOrderFeasibility."Feasibility Line No." := CalculationSequence;
        V_RTempProdOrderFeasibility.Insert(false);

        // Inserisco i componenti
        F_FilterProdOrderComponentByRoutingLine(L_RProdOrdComp, P_RProdOrderLine, P_RProdOrderRoutingLine."Routing Link Code");
        //Carico solo i campi usati da CopyFromProdOrderComponent e dal calcolo
        L_RProdOrdComp.SetLoadFields("Item No.", "Variant Code", "Location Code", "Routing Link Code", "Calculation Formula", "Quantity per",
                                     "Unit of Measure Code", "Qty. per Unit of Measure", "Qty. Rounding Precision (Base)",
                                     Quantity, "Quantity (Base)", "Expected Quantity", "Expected Qty. (Base)", "Remaining Quantity", "Remaining Qty. (Base)");
        if L_RProdOrdComp.FindSet() then
            repeat
                F_InsertProdOrderComponentPerRoutingLine(V_RTempProdOrderFeasibility, V_RTempProdOrderFeasibility1, L_RProdOrdComp, P_RProdOrderRoutingLine, P_RProdOrderLine."Location Code");

                //Quantità della fase realizzabile con il componente
                F_CalcComponentFeasibleQty(V_RTempProdOrderFeasibility1,
                                           V_RTempProdOrderFeasibility,
                                           L_ComponentInternalFeasableQty,
                                           L_ComponentSubcontractorFeasableQty,
                                           L_ComponentIncomingFeasableQty);
                //Ogni quantità della testata è il minimo tra i componenti, calcolato separatamente: un componente può limitare il fattibile adesso
                //(merce presso il terzista) e un altro il fattibile totale. Prenderle tutte dal componente con il totale minore
                //mostrerebbe come fattibile adesso una quantità per cui un altro componente non ha merce presso il terzista
                if L_ComponentSubcontractorFeasableQty < L_MinExternalFeasibleQty then
                    L_MinExternalFeasibleQty := L_ComponentSubcontractorFeasableQty;
                if (L_ComponentSubcontractorFeasableQty + L_ComponentIncomingFeasableQty) < L_MinExternalWithIncomingFeasibleQty then
                    L_MinExternalWithIncomingFeasibleQty := L_ComponentSubcontractorFeasableQty + L_ComponentIncomingFeasableQty;
                if (L_ComponentInternalFeasableQty + L_ComponentSubcontractorFeasableQty + L_ComponentIncomingFeasableQty) < L_MinTotalFeasibleQty then
                    L_MinTotalFeasibleQty := L_ComponentInternalFeasableQty + L_ComponentSubcontractorFeasableQty + L_ComponentIncomingFeasableQty;
            until L_RProdOrdComp.Next() = 0;
        //In arrivo e interna per differenza: non sono mai negative perché per ogni componente esterna <= esterna + in arrivo <= totale
        F_SetFeasibleQuantitiesOnProdOrder(V_RTempProdOrderFeasibility,
                                           L_MinTotalFeasibleQty - L_MinExternalWithIncomingFeasibleQty,
                                           L_MinExternalFeasibleQty,
                                           L_MinExternalWithIncomingFeasibleQty - L_MinExternalFeasibleQty);
        V_RTempProdOrderFeasibility.Modify(false);
        //"Partially Feasible" viene impostato solo sulle righe non completamente fattibili, quindi basta controllare "Full Feasible"
        if not V_RTempProdOrderFeasibility."Full Feasible" then
            if BCalcReservationBasedOnMaxFeasibleQty then
                F_RecalcUsedAndUsableQuantitiesForComponentForNotFullyFeasbleOrder(V_RTempProdOrderFeasibility1, V_RTempProdOrderFeasibility);
        //Dopo l'eventuale ricalcolo di Limit Reservation, che può ridurre la quantità riservata
        V_RTempProdOrderFeasibility."Waiting for Transfers" := F_HasComponentsReservedFromTransfers(V_RTempProdOrderFeasibility1, V_RTempProdOrderFeasibility);
        V_RTempProdOrderFeasibility.Modify(false);
    end;

    ///<summary>Specifica se almeno un componente della riga di testata è coperto da merce in arrivo al terzista.</summary>
    local procedure F_HasComponentsReservedFromTransfers(var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary): Boolean
    var
        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
    begin
        L_RTempProdOrderFeasibility1.Copy(V_RTempProdOrderFeasibility1, true);
        L_RTempProdOrderFeasibility1.Reset();
        L_RTempProdOrderFeasibility1.SetRange("Feasibility Line No.", P_RTempProdOrderFeasibility."Feasibility Line No.");
        L_RTempProdOrderFeasibility1.SetFilter("Reserved from Transfers (Base)", '>%1', 0);
        exit(not L_RTempProdOrderFeasibility1.IsEmpty());
    end;

    ///<summary>Specifica se la riga ODP ha componenti senza codice legame con quantità ancora da prelevare.</summary>
    local procedure F_HasComponentsWithoutRoutingLinkToConsume(P_RProdOrderLine: Record "Prod. Order Line"): Boolean
    var
        L_RProdOrdComp: Record "Prod. Order Component";
    begin
        F_FilterProdOrderComponentByRoutingLine(L_RProdOrdComp, P_RProdOrderLine, '');
        L_RProdOrdComp.SetFilter("Remaining Qty. (Base)", '>0');
        exit(not L_RProdOrdComp.IsEmpty);
    end;

    ///<summary>Imposta le quantità della riga dei componenti senza codice legame, che seguono la riga ODP e non una fase.</summary>
    local procedure F_SetProdOrderLineQuantity(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; P_RProdOrderLine: Record "Prod. Order Line")
    begin
        V_RTempProdOrderFeasibility."Operation Quantity (Base)" := P_RProdOrderLine."Quantity (Base)";
        V_RTempProdOrderFeasibility."Operation Finished Qty. (Base)" := P_RProdOrderLine."Finished Qty. (Base)";
        V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" := P_RProdOrderLine."Remaining Qty. (Base)";
        //Il rimanente non supera mai la quantità: con finito negativo il finito viene considerato 0
        if V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" > V_RTempProdOrderFeasibility."Operation Quantity (Base)" then
            V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" := V_RTempProdOrderFeasibility."Operation Quantity (Base)";
        //Output già tutto dichiarato: i componenti possono avere ancora quantità da prelevare
        if V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" <= 0 then
            F_SetRemQtyFromComponentsToConsume(V_RTempProdOrderFeasibility, P_RProdOrderLine, '');
    end;

    ///<summary>Imposta come rimanente della riga la quantità equivalente al materiale dei componenti ancora da prelevare e segna la riga come "Pending Consumption Only".</summary>
    local procedure F_SetRemQtyFromComponentsToConsume(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; P_RProdOrderLine: Record "Prod. Order Line"; P_RoutingLinkCode: Code[10])
    begin
        V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" := F_GetOperationRemQtyFromComponentsToConsume(P_RProdOrderLine, P_RoutingLinkCode, V_RTempProdOrderFeasibility."Operation Quantity (Base)");
        V_RTempProdOrderFeasibility."Pending Consumption Only" := V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" > 0;
        //Non c'è nulla da produrre, solo materiale da consumare: azzero la precisione della riga per non arrotondare le quantità fattibili a quella del prodotto
        if V_RTempProdOrderFeasibility."Pending Consumption Only" then
            V_RTempProdOrderFeasibility."Qty. Rounding Precision (Base)" := 0;
    end;

    ///<summary>Imposta quantità, finito e rimanente della fase, su cui si basa il calcolo della fattibilità.</summary>
    local procedure F_SetOperationQuantity(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; P_ProdOrderLine: Record "Prod. Order Line"; P_RProdOrderRoutingLine: Record "Prod. Order Routing Line")
    var
        L_RCapacityLedgerEntry: Record "Capacity Ledger Entry";
    begin
        //Uso la quantità della riga ODP e non la "Input Quantity" della fase, che negli ordini Family è la somma delle righe che condividono il ciclo
        //e dopo il "Replan Production Order" è già il rimanente
        V_RTempProdOrderFeasibility."Operation Quantity (Base)" := P_ProdOrderLine."Quantity (Base)";
        L_RCapacityLedgerEntry.SetFilterByProdOrderRoutingLine(P_ProdOrderLine."Prod. Order No.", P_ProdOrderLine."Line No.",
                                                               P_RProdOrderRoutingLine."Routing No.", P_RProdOrderRoutingLine."Routing Reference No.");
        L_RCapacityLedgerEntry.SetRange("Operation No.", P_RProdOrderRoutingLine."Operation No.");
        L_RCapacityLedgerEntry.CalcSums("Output Quantity", "Scrap Quantity");
        V_RTempProdOrderFeasibility."Operation Finished Qty. (Base)" := L_RCapacityLedgerEntry."Output Quantity";
        if P_RProdOrderRoutingLine."Routing Status" = P_RProdOrderRoutingLine."Routing Status"::Finished then
            V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" := 0
        else begin
            //Il finito negativo viene considerato 0, così il rimanente non supera mai la quantità della fase
            if V_RTempProdOrderFeasibility."Operation Finished Qty. (Base)" > 0 then
                V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" := V_RTempProdOrderFeasibility."Operation Quantity (Base)" - V_RTempProdOrderFeasibility."Operation Finished Qty. (Base)"
            else
                V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" := V_RTempProdOrderFeasibility."Operation Quantity (Base)";
            //Output già tutto dichiarato ma fase non chiusa: i componenti possono avere ancora quantità da prelevare
            if V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" <= 0 then
                F_SetRemQtyFromComponentsToConsume(V_RTempProdOrderFeasibility, P_ProdOrderLine, P_RProdOrderRoutingLine."Routing Link Code");
        end;
    end;

    ///<summary>Restituisce la quantità della fase equivalente al materiale dei componenti ancora da prelevare (0 se non c'è nulla da prelevare).</summary>
    ///<param name="P_RoutingLinkCode">Codice legame della fase; vuoto per i componenti senza codice legame.</param>
    local procedure F_GetOperationRemQtyFromComponentsToConsume(P_ProdOrderLine: Record "Prod. Order Line"; P_RoutingLinkCode: Code[10]; P_OperationQty: Decimal) O_RemQty: Decimal
    var
        L_RProdOrderComponent: Record "Prod. Order Component";
        L_ComponentRemQty: Decimal;
        L_CompQtyPerOperationUnit: Decimal;
    begin
        if P_OperationQty <= 0 then
            exit;
        O_RemQty := 0;
        F_FilterProdOrderComponentByRoutingLine(L_RProdOrderComponent, P_ProdOrderLine, P_RoutingLinkCode);
        L_RProdOrderComponent.SetFilter("Remaining Qty. (Base)", '>0');
        L_RProdOrderComponent.SetFilter("Expected Qty. (Base)", '>0');
        L_RProdOrderComponent.SetLoadFields("Remaining Qty. (Base)", "Expected Qty. (Base)");
        if L_RProdOrderComponent.FindSet() then
            repeat
                //Quantità del componente necessaria per ogni unità della fase (comprensiva degli scarti previsti)
                L_CompQtyPerOperationUnit := L_RProdOrderComponent."Expected Qty. (Base)" / P_OperationQty;
                //Quantità della fase a cui corrisponde il materiale ancora da prelevare
                L_ComponentRemQty := L_RProdOrderComponent."Remaining Qty. (Base)" / L_CompQtyPerOperationUnit;
                //Tengo il massimo così il rimanente di ogni componente viene controllato: per gli altri la differenza risulta già coperta
                if L_ComponentRemQty > O_RemQty then
                    O_RemQty := L_ComponentRemQty;
            until L_RProdOrderComponent.Next() = 0;
    end;

    ///<summary>Restituisce l'ubicazione interna da cui il componente viene prelevato: quella del componente se è interna, altrimenti quella della riga ODP.</summary>
    local procedure F_GetComponentInternalLocation(P_ComponentLocationCode: Code[10]; P_ProdOrderLineLocationCode: Code[10]): Code[10]
    begin
        if P_ComponentLocationCode = '' then
            exit(P_ProdOrderLineLocationCode);

        if F_IsInternalLocation(P_ComponentLocationCode) then
            exit(P_ComponentLocationCode);
        exit(P_ProdOrderLineLocationCode);
    end;

    ///<summary>Specifica se l'ubicazione è interna (criteri di F_FilterInternalLocations). L'esito viene memorizzato per ubicazione.</summary>
    local procedure F_IsInternalLocation(P_LocationCode: Code[10]) O_IsInternal: Boolean
    var
        L_RLocation: Record Location;
    begin
        if IsInternalLocationCache.Get(P_LocationCode, O_IsInternal) then
            exit;
        F_FilterInternalLocations(L_RLocation);
        L_RLocation.SetRange(Code, P_LocationCode);
        O_IsInternal := not L_RLocation.IsEmpty();
        IsInternalLocationCache.Add(P_LocationCode, O_IsInternal);
    end;

    local procedure F_FilterProdOrderComponentByRoutingLine(var V_RProdOrderComponent: Record "Prod. Order Component"; P_RProdOrderLine: Record "Prod. Order Line"; P_RoutingLinkCode: Code[10])
    begin
        V_RProdOrderComponent.SetRange(Status, P_RProdOrderLine.Status);
        V_RProdOrderComponent.SetRange("Prod. Order No.", P_RProdOrderLine."Prod. Order No.");
        V_RProdOrderComponent.SetRange("Prod. Order Line No.", P_RProdOrderLine."Line No.");
        V_RProdOrderComponent.SetRange("Routing Link Code", P_RoutingLinkCode);
    end;

    ///<summary>Inserisce il componente della riga di testata e ne calcola giacenze, quantità riservate e fattibilità.</summary>
    local procedure F_InsertProdOrderComponentPerRoutingLine(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; var V_RProdOrderComponent: Record "Prod. Order Component"; P_RProdOrderRoutingLine: Record "Prod. Order Routing Line"; P_ProdOrderLineLocationCode: Code[10])
    var
        L_RItem: Record Item;
    begin
        L_RItem.SetLoadFields(Description, "Planning Group FLE", "Base Unit of Measure");
        if not L_RItem.Get(V_RProdOrderComponent."Item No.") then
            Clear(L_RItem);
        V_RTempProdOrderFeasibility1.Init();
        V_RTempProdOrderFeasibility1.CopyFromProdOrderComponent(V_RProdOrderComponent);
        //Collego il componente alla riga di testata
        V_RTempProdOrderFeasibility1."Feasibility Line No." := V_RTempProdOrderFeasibility."Feasibility Line No.";
        V_RTempProdOrderFeasibility1."Calculation Sequence" := V_RTempProdOrderFeasibility."Calculation Sequence";
        V_RTempProdOrderFeasibility1."Component Description" := L_RItem.Description;
        V_RTempProdOrderFeasibility1."Planning Group" := L_RItem."Planning Group FLE";
        V_RTempProdOrderFeasibility1."Base Unit of Measure" := L_RItem."Base Unit of Measure";
        V_RTempProdOrderFeasibility1."Internal Location" := F_GetComponentInternalLocation(V_RProdOrderComponent."Location Code", P_ProdOrderLineLocationCode);
        V_RTempProdOrderFeasibility1."External Location" := V_RTempProdOrderFeasibility."Subcontracting Location Code";
        V_RTempProdOrderFeasibility1."Expected Inbound Qty. (Base)" := F_GetExpectedInboundQty(V_RTempProdOrderFeasibility1."Item No.", V_RTempProdOrderFeasibility1."Variant Code", V_RTempProdOrderFeasibility1."Internal Location");

        // Calcolo la giacenza interna ed esterna per il componente
        F_CalcTotalInternalAndExternalComponentInventory(V_RTempProdOrderFeasibility, V_RTempProdOrderFeasibility1);
        // Calcolo le quantità già utilizzate dagli ordini precedenti e quelle riservate al componente
        F_CalculateUsedAndUsableQuantitiesForComponent(V_RTempProdOrderFeasibility1, P_RProdOrderRoutingLine);

        V_RTempProdOrderFeasibility1."Not Feasible" := F_IsComponentNotFeasible(V_RTempProdOrderFeasibility1);
        if not V_RTempProdOrderFeasibility1."Not Feasible" then
            V_RTempProdOrderFeasibility1."Partially Feasible" := F_IsComponentReservedQtyPartial(V_RTempProdOrderFeasibility1);
        V_RTempProdOrderFeasibility1.Insert(false);
    end;

    ///<summary>Specifica se il componente ha quantità da prelevare ma nessuna quantità riservata utile a produrre.</summary>
    local procedure F_IsComponentNotFeasible(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary): Boolean
    begin
        if P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" <= 0 then
            exit(false);
        //Quantità fissa: senza tutto il rimanente non si può produrre nulla
        if F_IsFixedQuantityComponent(P_RTempProdOrderFeasibility1) then
            exit(F_GetComponentTotalReservedQty(P_RTempProdOrderFeasibility1) < P_RTempProdOrderFeasibility1."Remaining Qty. (Base)");
        exit(F_GetComponentTotalReservedQty(P_RTempProdOrderFeasibility1) = 0);
    end;

    ///<summary>Restituisce la quantità riservata complessiva del componente: esterna, da trasferimenti e interna.</summary>
    local procedure F_GetComponentTotalReservedQty(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary): Decimal
    begin
        exit(P_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" + P_RTempProdOrderFeasibility1."Reserved from Transfers (Base)" + P_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)");
    end;

    ///<summary>Specifica se il componente ha quantità fissa ("Calculation Formula" = Fixed Quantity), quindi una fattibilità "tutto o niente".</summary>
    local procedure F_IsFixedQuantityComponent(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary): Boolean
    begin
        exit(P_RTempProdOrderFeasibility1."Calculation Formula" = P_RTempProdOrderFeasibility1."Calculation Formula"::"Fixed Quantity");
    end;

    ///<summary>Specifica se il componente ha una quantità riservata maggiore di 0 ma minore del rimanente.</summary>
    local procedure F_IsComponentReservedQtyPartial(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary): Boolean
    begin
        exit((F_GetComponentTotalReservedQty(P_RTempProdOrderFeasibility1) > 0) and
             (F_GetComponentTotalReservedQty(P_RTempProdOrderFeasibility1) < P_RTempProdOrderFeasibility1."Remaining Qty. (Base)"));
    end;

    ///<summary>Imposta sulla riga di testata le quantità fattibili e gli indicatori di fattibilità.</summary>
    local procedure F_SetFeasibleQuantitiesOnProdOrder(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; P_ProdOrderInternalFeasibleQty: Decimal; P_ProdOrderExternalFeasibleQty: Decimal; P_ProdOrderIncomingFeasibleQty: Decimal)
    begin
        V_RTempProdOrderFeasibility."Int. Feasible Quantity (Base)" := P_ProdOrderInternalFeasibleQty;
        V_RTempProdOrderFeasibility."Ext. Feasible Quantity (Base)" := P_ProdOrderExternalFeasibleQty;
        V_RTempProdOrderFeasibility."Incoming Feasible Qty. (Base)" := P_ProdOrderIncomingFeasibleQty;
        V_RTempProdOrderFeasibility."Full Feasible Externally" := V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" <= V_RTempProdOrderFeasibility."Ext. Feasible Quantity (Base)";
        //La quantità fattibile con trasferimento (merce in arrivo + giacenza interna da trasferire) ha senso solo se il terzista ha l'ubicazione di conto lavoro
        if (V_RTempProdOrderFeasibility.Subcontractor <> '') and
           (V_RTempProdOrderFeasibility."Subcontracting Location Code" <> '') and
           (not V_RTempProdOrderFeasibility."Full Feasible Externally") and
           ((V_RTempProdOrderFeasibility."Int. Feasible Quantity (Base)" > 0) or (V_RTempProdOrderFeasibility."Incoming Feasible Qty. (Base)" > 0)) then
            V_RTempProdOrderFeasibility."TS Feasible Quantity (Base)" := V_RTempProdOrderFeasibility."Ext. Feasible Quantity (Base)" + V_RTempProdOrderFeasibility."Incoming Feasible Qty. (Base)" +
                                                                         V_RTempProdOrderFeasibility."Int. Feasible Quantity (Base)";
        V_RTempProdOrderFeasibility."Full Feasible Transfer" := V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" <= V_RTempProdOrderFeasibility."TS Feasible Quantity (Base)";
        V_RTempProdOrderFeasibility."Full Feasible" := (V_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" <= V_RTempProdOrderFeasibility."Int. Feasible Quantity (Base)") or
                                                       (V_RTempProdOrderFeasibility."Full Feasible Externally") or
                                                       (V_RTempProdOrderFeasibility."Full Feasible Transfer");
        if not V_RTempProdOrderFeasibility."Full Feasible" then
            if (V_RTempProdOrderFeasibility."Int. Feasible Quantity (Base)" > 0) or (V_RTempProdOrderFeasibility."Ext. Feasible Quantity (Base)" > 0) or
               (V_RTempProdOrderFeasibility."Incoming Feasible Qty. (Base)" > 0)
            then
                V_RTempProdOrderFeasibility."Partially Feasible" := true;
    end;

    ///<summary>Riserva al componente la giacenza ancora disponibile e imposta le quantità già utilizzate dagli ordini elaborati prima.</summary>
    local procedure F_CalculateUsedAndUsableQuantitiesForComponent(var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_RProdOrderRoutingLine: Record "Prod. Order Routing Line")
    var
        L_PoolFound: Boolean;
        L_ExternalAvailableInventory, L_IncomingAvailableInventory, L_InternalAvailableInventory : Decimal;
        L_ExternalInventoryAlreadyUsed, L_ExternalInventoryCanBeUsed : Decimal;
        L_IncomingInventoryAlreadyUsed, L_IncomingInventoryCanBeUsed : Decimal;
        L_InternalInventoryAlreadyUsed, L_InternalInventoryCanBeUsed : Decimal;
        L_QtyToCoverInternally: Decimal; //Quantità rimanente del componente da coprire con la giacenza interna
        L_ExternalComponentInventoryAlreadyUsed, L_InternalComponentInventoryAlreadyUsed : Dictionary of [Text, Decimal]; //Giacenza esterna o interna del componente già impegnata dagli ordini di produzione elaborati prima
        L_IncomingComponentInventoryAlreadyUsed: Dictionary of [Text, Decimal]; //Merce in arrivo al terzista del componente già impegnata dagli ordini di produzione elaborati prima
        L_ComponentKey: Text;
    begin
        L_ComponentKey := F_GetComponentKey(V_RTempProdOrderFeasibility1."Item No.", V_RTempProdOrderFeasibility1."Variant Code");
        L_QtyToCoverInternally := V_RTempProdOrderFeasibility1."Remaining Qty. (Base)";
        F_GetComponentAvailableInventories(V_RTempProdOrderFeasibility1, L_ExternalAvailableInventory, L_IncomingAvailableInventory, L_InternalAvailableInventory);

        //Fase esterna: uso prima la giacenza del terzista, poi la merce in arrivo e per il resto quella interna.
        //La giacenza già utilizzata è suddivisa per ubicazione esterna, quindi terzisti con la stessa ubicazione la condividono
        if P_RProdOrderRoutingLine."External Operation FLE" then begin
            L_PoolFound := TotalExternalInventoryAlreadyUsed.Get(V_RTempProdOrderFeasibility1."External Location", L_ExternalComponentInventoryAlreadyUsed);
            F_ReserveComponentInventory(L_ExternalComponentInventoryAlreadyUsed, L_ComponentKey, L_ExternalAvailableInventory, L_QtyToCoverInternally,
                                        L_ExternalInventoryAlreadyUsed, L_ExternalInventoryCanBeUsed);
            if L_PoolFound then
                TotalExternalInventoryAlreadyUsed.Set(V_RTempProdOrderFeasibility1."External Location", L_ExternalComponentInventoryAlreadyUsed)
            else
                TotalExternalInventoryAlreadyUsed.Add(V_RTempProdOrderFeasibility1."External Location", L_ExternalComponentInventoryAlreadyUsed);

            V_RTempProdOrderFeasibility1."Ext. Qty. Already Used (Base)" := L_ExternalInventoryAlreadyUsed;
            V_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" := L_ExternalInventoryCanBeUsed;
            L_QtyToCoverInternally -= L_ExternalInventoryCanBeUsed;

            //Merce in arrivo al terzista: copre il fabbisogno, così non viene proposta di nuovo per un trasferimento
            L_PoolFound := TotalIncomingInventoryAlreadyUsed.Get(V_RTempProdOrderFeasibility1."External Location", L_IncomingComponentInventoryAlreadyUsed);
            F_ReserveComponentInventory(L_IncomingComponentInventoryAlreadyUsed, L_ComponentKey, L_IncomingAvailableInventory, L_QtyToCoverInternally,
                                        L_IncomingInventoryAlreadyUsed, L_IncomingInventoryCanBeUsed);
            if L_PoolFound then
                TotalIncomingInventoryAlreadyUsed.Set(V_RTempProdOrderFeasibility1."External Location", L_IncomingComponentInventoryAlreadyUsed)
            else
                TotalIncomingInventoryAlreadyUsed.Add(V_RTempProdOrderFeasibility1."External Location", L_IncomingComponentInventoryAlreadyUsed);

            V_RTempProdOrderFeasibility1."Reserved from Transfers (Base)" := L_IncomingInventoryCanBeUsed;

            L_QtyToCoverInternally -= L_IncomingInventoryCanBeUsed;
        end;

        //Giacenza interna, suddivisa per ubicazione
        L_PoolFound := TotalInternalInventoryAlreadyUsed.Get(V_RTempProdOrderFeasibility1."Internal Location", L_InternalComponentInventoryAlreadyUsed);
        F_ReserveComponentInventory(L_InternalComponentInventoryAlreadyUsed, L_ComponentKey, L_InternalAvailableInventory, L_QtyToCoverInternally,
                                    L_InternalInventoryAlreadyUsed, L_InternalInventoryCanBeUsed);
        if L_PoolFound then
            TotalInternalInventoryAlreadyUsed.Set(V_RTempProdOrderFeasibility1."Internal Location", L_InternalComponentInventoryAlreadyUsed)
        else
            TotalInternalInventoryAlreadyUsed.Add(V_RTempProdOrderFeasibility1."Internal Location", L_InternalComponentInventoryAlreadyUsed);

        V_RTempProdOrderFeasibility1."Int. Qty. Already Used (Base)" := L_InternalInventoryAlreadyUsed;
        V_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)" := L_InternalInventoryCanBeUsed;
    end;

    ///<summary>Restituisce le giacenze del componente su cui viene fatta la riserva, al netto della merce già destinata ad altri trasferimenti.</summary>
    ///<param name="V_ExternalAvailableInventory">Giacenza presso il terzista meno quella ancora da spedire in uscita dal terzista.</param>
    ///<param name="V_IncomingAvailableInventory">Merce negli ordini di trasferimento verso il terzista non ancora ricevuta.</param>
    ///<param name="V_InternalAvailableInventory">Giacenza interna meno quella ancora da spedire in uscita dall'ubicazione interna.</param>
    local procedure F_GetComponentAvailableInventories(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; var V_ExternalAvailableInventory: Decimal; var V_IncomingAvailableInventory: Decimal; var V_InternalAvailableInventory: Decimal)
    begin
        V_ExternalAvailableInventory := 0;
        V_IncomingAvailableInventory := 0;
        if P_RTempProdOrderFeasibility1."External Location" <> '' then begin
            V_ExternalAvailableInventory := P_RTempProdOrderFeasibility1."External Inventory" -
                                            F_GetQtyInTransferOrder(P_RTempProdOrderFeasibility1."External Location", P_RTempProdOrderFeasibility1."Item No.", P_RTempProdOrderFeasibility1."Variant Code");
            V_IncomingAvailableInventory := P_RTempProdOrderFeasibility1."Qty. in Transit" + P_RTempProdOrderFeasibility1."Qty. in Transfer Order";
            //Se le uscite superano la giacenza del terzista tolgo la differenza dalla merce in arrivo: la posizione finale del terzista non cambia
            if V_ExternalAvailableInventory < 0 then begin
                V_IncomingAvailableInventory += V_ExternalAvailableInventory;
                V_ExternalAvailableInventory := 0;
            end;
        end;

        V_InternalAvailableInventory := P_RTempProdOrderFeasibility1."Internal Inventory" -
                                        F_GetQtyInTransferOrder(P_RTempProdOrderFeasibility1."Internal Location", P_RTempProdOrderFeasibility1."Item No.", P_RTempProdOrderFeasibility1."Variant Code");
        if V_InternalAvailableInventory < 0 then
            V_InternalAvailableInventory := 0;
    end;

    ///<summary>Riserva la giacenza ancora disponibile, al massimo per la quantità richiesta, e aggiorna la giacenza già utilizzata nel dizionario.</summary>
    ///<param name="V_InventoryAlreadyUsed">Giacenza già utilizzata prima di questa riga.</param>
    ///<param name="V_InventoryCanBeUsed">Quantità riservata, mai negativa.</param>
    local procedure F_ReserveComponentInventory(var V_ComponentInventoryAlreadyUsed: Dictionary of [Text, Decimal]; P_ComponentKey: Text; P_Inventory: Decimal; P_QtyToReserve: Decimal; var V_InventoryAlreadyUsed: Decimal; var V_InventoryCanBeUsed: Decimal)
    begin
        if not V_ComponentInventoryAlreadyUsed.Get(P_ComponentKey, V_InventoryAlreadyUsed) then
            V_InventoryAlreadyUsed := 0;

        V_InventoryCanBeUsed := P_Inventory - V_InventoryAlreadyUsed;
        if V_InventoryCanBeUsed > P_QtyToReserve then
            V_InventoryCanBeUsed := P_QtyToReserve;
        if V_InventoryCanBeUsed < 0 then
            V_InventoryCanBeUsed := 0;

        if V_ComponentInventoryAlreadyUsed.ContainsKey(P_ComponentKey) then
            V_ComponentInventoryAlreadyUsed.Set(P_ComponentKey, V_InventoryAlreadyUsed + V_InventoryCanBeUsed)
        else
            V_ComponentInventoryAlreadyUsed.Add(P_ComponentKey, V_InventoryAlreadyUsed + V_InventoryCanBeUsed);
    end;

    ///<summary>Calcola il rapporto tra quantità del componente e quantità della fase, e la quantità della fase già coperta dal materiale prelevato.</summary>
    ///<param name="V_OutputQtyToSupply">Quantità della fase per cui il componente non è ancora stato prelevato.</param>
    ///<param name="V_CompQtyPerOutputUnit">Quantità del componente per unità della fase, scarto compreso.</param>
    ///<param name="V_CoveredOutputQty">Quantità della fase già coperta dal materiale prelevato.</param>
    local procedure F_GetComponentOutputCoverage(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; var V_OutputQtyToSupply: Decimal; var V_CompQtyPerOutputUnit: Decimal; var V_CoveredOutputQty: Decimal)
    var
        L_ExpectedCompQtyPerOutputUnit: Decimal;
        L_OperationRemQty: Decimal;
    begin
        L_OperationRemQty := P_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)";
        V_OutputQtyToSupply := 0;
        V_CompQtyPerOutputUnit := 0;
        V_CoveredOutputQty := L_OperationRemQty;
        //Componente già prelevato completamente (o non più necessario): tutto il rimanente della fase è coperto
        if (P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" <= 0) or (L_OperationRemQty <= 0) then
            exit;

        //Se il rimanente del componente basta per meno del rimanente della fase, il materiale per la differenza è già stato prelevato
        //(prelievi forward, manuali o in eccesso). Il rapporto si ricava dalla Expected, che comprende unità di misura, formula di calcolo e scarti.
        //Se non è calcolabile considero il rimanente del componente distribuito su tutto il rimanente della fase
        V_OutputQtyToSupply := L_OperationRemQty;
        if (P_RTempProdOrderFeasibility1."Expected Qty. (Base)" > 0) and (P_RTempProdOrderFeasibility."Operation Quantity (Base)" > 0) then begin
            L_ExpectedCompQtyPerOutputUnit := P_RTempProdOrderFeasibility1."Expected Qty. (Base)" / P_RTempProdOrderFeasibility."Operation Quantity (Base)";
            if (P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" / L_ExpectedCompQtyPerOutputUnit) < L_OperationRemQty then
                V_OutputQtyToSupply := P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" / L_ExpectedCompQtyPerOutputUnit;
        end;

        V_CompQtyPerOutputUnit := P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" / V_OutputQtyToSupply;
        V_CoveredOutputQty := L_OperationRemQty - V_OutputQtyToSupply;
    end;

    ///<summary>Calcola la quantità della fase realizzabile con le quantità riservate del componente.</summary>
    ///<param name="V_InternalFeasibleQty">Realizzabile con la giacenza interna.</param>
    ///<param name="V_ExternalFeasibleQty">Realizzabile adesso con la giacenza presso il terzista.</param>
    ///<param name="V_IncomingFeasibleQty">Realizzabile in più con la merce in arrivo al terzista.</param>
    local procedure F_CalcComponentFeasibleQty(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; var V_InternalFeasibleQty: Decimal; var V_ExternalFeasibleQty: Decimal; var V_IncomingFeasibleQty: Decimal)
    var
        L_CompQtyPerOutputUnit, L_CoveredOutputQty, L_OutputQtyToSupply : Decimal;
        L_ExternalWithIncomingFeasibleQty: Decimal;
    begin
        V_InternalFeasibleQty := 0;
        V_ExternalFeasibleQty := 0;
        V_IncomingFeasibleQty := 0;

        //Quantità fissa: la fase è realizzabile per intero solo se la quantità riservata copre tutto il rimanente, altrimenti per nulla
        if F_IsFixedQuantityComponent(P_RTempProdOrderFeasibility1) and (P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" > 0) then begin
            if P_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" >= P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" then
                //La giacenza presso il terzista basta da sola
                V_ExternalFeasibleQty := P_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)"
            else
                if (P_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" + P_RTempProdOrderFeasibility1."Reserved from Transfers (Base)") >= P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" then
                    //Basta con la merce in arrivo al terzista
                    V_IncomingFeasibleQty := P_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)"
                else
                    if F_GetComponentTotalReservedQty(P_RTempProdOrderFeasibility1) >= P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" then
                        //Serve anche la giacenza interna (per le fasi esterne la parte interna va trasferita al terzista)
                        V_InternalFeasibleQty := P_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)";
            exit;
        end;

        F_GetComponentOutputCoverage(P_RTempProdOrderFeasibility1, P_RTempProdOrderFeasibility, L_OutputQtyToSupply, L_CompQtyPerOutputUnit, L_CoveredOutputQty);

        //Ogni quantità comprende la parte già coperta dal materiale prelevato, attribuita all'esterna se la fase è esterna
        //(il materiale già prelevato non va trasferito al terzista), altrimenti all'interna.
        //Moltiplico prima di dividere invece di dividere per L_CompQtyPerOutputUnit: con un rapporto periodico (es. 10/6 = 1,666...7)
        //la divisione dà 5,999...9 invece di 6 e l'arrotondamento per difetto toglierebbe un'unità intera
        if L_CompQtyPerOutputUnit > 0 then begin
            V_InternalFeasibleQty := P_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)" * L_OutputQtyToSupply / P_RTempProdOrderFeasibility1."Remaining Qty. (Base)";
            V_ExternalFeasibleQty := P_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" * L_OutputQtyToSupply / P_RTempProdOrderFeasibility1."Remaining Qty. (Base)";
            L_ExternalWithIncomingFeasibleQty := (P_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" + P_RTempProdOrderFeasibility1."Reserved from Transfers (Base)") *
                                                 L_OutputQtyToSupply / P_RTempProdOrderFeasibility1."Remaining Qty. (Base)";
        end;
        if P_RTempProdOrderFeasibility.Subcontractor <> '' then begin
            V_ExternalFeasibleQty += L_CoveredOutputQty;
            L_ExternalWithIncomingFeasibleQty += L_CoveredOutputQty;
        end else
            V_InternalFeasibleQty += L_CoveredOutputQty;

        //Arrotondo per difetto alla precisione del prodotto: una quantità è realizzabile solo se c'è tutto il materiale necessario
        V_InternalFeasibleQty := CUOMMgt.RoundQty(V_InternalFeasibleQty, P_RTempProdOrderFeasibility."Qty. Rounding Precision (Base)", '<');
        V_ExternalFeasibleQty := CUOMMgt.RoundQty(V_ExternalFeasibleQty, P_RTempProdOrderFeasibility."Qty. Rounding Precision (Base)", '<');
        //La quantità con la merce in arrivo è calcolata per differenza tra valori arrotondati: arrotondandola da sola la somma potrebbe risultare inferiore
        L_ExternalWithIncomingFeasibleQty := CUOMMgt.RoundQty(L_ExternalWithIncomingFeasibleQty, P_RTempProdOrderFeasibility."Qty. Rounding Precision (Base)", '<');
        //Fase esterna con il componente riservato per tutto il rimanente: il fattibile è esattamente il rimanente della fase.
        //Sommando parte coperta e parte riservata il residuo delle divisioni può dare 7,49999 invece di 7,5
        if P_RTempProdOrderFeasibility.Subcontractor <> '' then begin
            if P_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" >= P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" then
                V_ExternalFeasibleQty := P_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)";
            if (P_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" + P_RTempProdOrderFeasibility1."Reserved from Transfers (Base)") >= P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" then
                L_ExternalWithIncomingFeasibleQty := P_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)";
        end;
        V_IncomingFeasibleQty := L_ExternalWithIncomingFeasibleQty - V_ExternalFeasibleQty;

        //Componente riservato per tutto il rimanente: imposto l'interna per differenza, così gli arrotondamenti non rendono la fase parzialmente fattibile
        if F_GetComponentTotalReservedQty(P_RTempProdOrderFeasibility1) >= P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" then
            V_InternalFeasibleQty := P_RTempProdOrderFeasibility."Operation Rem. Qty. (Base)" - L_ExternalWithIncomingFeasibleQty;
    end;

    ///<summary>Restituisce la quantità del componente necessaria per realizzare la quantità P_FeasibleQty della fase, al netto del materiale già prelevato.</summary>
    local procedure F_CalcComponentQtyForFeasibleQty(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; P_FeasibleQty: Decimal): Decimal
    var
        L_CompQtyPerOutputUnit, L_CoveredOutputQty, L_OutputQtyToSupply : Decimal;
    begin
        //Quantità fissa: per realizzare anche solo una parte della fase serve tutto il rimanente del componente
        if F_IsFixedQuantityComponent(P_RTempProdOrderFeasibility1) then begin
            if (P_FeasibleQty <= 0) or (P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" <= 0) then
                exit(0);
            exit(P_RTempProdOrderFeasibility1."Remaining Qty. (Base)");
        end;

        F_GetComponentOutputCoverage(P_RTempProdOrderFeasibility1, P_RTempProdOrderFeasibility, L_OutputQtyToSupply, L_CompQtyPerOutputUnit, L_CoveredOutputQty);
        if P_FeasibleQty <= L_CoveredOutputQty then
            exit(0);
        //Arrotondo per eccesso alla precisione del componente per riservare tutto il materiale necessario.
        //Moltiplico prima di dividere invece di usare L_CompQtyPerOutputUnit: con un rapporto periodico (es. 3 x 1,666...7 = 5,000...1)
        //l'arrotondamento per eccesso riserverebbe un'unità in più. Il chiamante limita comunque il risultato alla quantità riservata
        exit(CUOMMgt.RoundQty((P_FeasibleQty - L_CoveredOutputQty) * P_RTempProdOrderFeasibility1."Remaining Qty. (Base)" / L_OutputQtyToSupply,
                              P_RTempProdOrderFeasibility1."Qty. Rounding Precision (Base)", '>'));
    end;

    ///<summary>Riduce la quantità riservata dei componenti a quella necessaria per la quantità fattibile della riga e libera l'eccesso per gli ordini successivi.</summary>
    local procedure F_RecalcUsedAndUsableQuantitiesForComponentForNotFullyFeasbleOrder(var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary)
    var
        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
        L_ComponentQtyNeeded: Decimal;
        L_ExternalQtyToRemove, L_IncomingQtyToRemove, L_InternalQtyToRemove : Decimal;
        L_FeasibleQty: Decimal;
        L_OriginalReservedExternalQty, L_OriginalReservedIncomingQty, L_OriginalReservedInternalQty : Decimal;
        L_ReleasedQty: Decimal;
        L_ExternalQtyReleased, L_InternalQtyReleased : Dictionary of [Text, Decimal]; //Ubicazione + Nr. articolo + Cod. variante, quantità liberata dai componenti precedenti della riga
        L_ExternalReleasedKey, L_InternalReleasedKey : Text;
    begin
        L_FeasibleQty := P_RTempProdOrderFeasibility."Int. Feasible Quantity (Base)" + P_RTempProdOrderFeasibility."Ext. Feasible Quantity (Base)" + P_RTempProdOrderFeasibility."Incoming Feasible Qty. (Base)";
        L_RTempProdOrderFeasibility1.Copy(V_RTempProdOrderFeasibility1, true);
        L_RTempProdOrderFeasibility1.Reset();
        L_RTempProdOrderFeasibility1.SetRange(Status, P_RTempProdOrderFeasibility.Status);
        L_RTempProdOrderFeasibility1.SetRange("Prod. Order No.", P_RTempProdOrderFeasibility."Prod. Order No.");
        L_RTempProdOrderFeasibility1.SetRange("Feasibility Line No.", P_RTempProdOrderFeasibility."Feasibility Line No.");
        //Chiave primaria: i componenti vengono letti in ordine di "Line No.", lo stesso ordine in cui hanno riservato la giacenza
        if L_RTempProdOrderFeasibility1.FindSet() then
            repeat
                //Lo stesso componente può comparire più volte nella riga: la giacenza liberata dalle righe precedenti non è più "già usata"
                L_InternalReleasedKey := PadStr(L_RTempProdOrderFeasibility1."Internal Location", MaxStrLen(L_RTempProdOrderFeasibility1."Internal Location")) +
                                         F_GetComponentKey(L_RTempProdOrderFeasibility1."Item No.", L_RTempProdOrderFeasibility1."Variant Code");
                L_ExternalReleasedKey := PadStr(L_RTempProdOrderFeasibility1."External Location", MaxStrLen(L_RTempProdOrderFeasibility1."External Location")) +
                                         F_GetComponentKey(L_RTempProdOrderFeasibility1."Item No.", L_RTempProdOrderFeasibility1."Variant Code");
                if L_InternalQtyReleased.Get(L_InternalReleasedKey, L_ReleasedQty) then
                    L_RTempProdOrderFeasibility1."Int. Qty. Already Used (Base)" -= L_ReleasedQty;
                if L_ExternalQtyReleased.Get(L_ExternalReleasedKey, L_ReleasedQty) then
                    L_RTempProdOrderFeasibility1."Ext. Qty. Already Used (Base)" -= L_ReleasedQty;

                L_OriginalReservedInternalQty := L_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)";
                L_OriginalReservedExternalQty := L_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)";
                L_OriginalReservedIncomingQty := L_RTempProdOrderFeasibility1."Reserved from Transfers (Base)";

                //Con quantità fattibile 0 tutta la quantità riservata viene liberata
                L_ComponentQtyNeeded := 0;
                if L_FeasibleQty > 0 then
                    L_ComponentQtyNeeded := F_CalcComponentQtyForFeasibleQty(L_RTempProdOrderFeasibility1, P_RTempProdOrderFeasibility, L_FeasibleQty);
                //Il ricalcolo può solo ridurre la quantità riservata, mai aumentarla
                if L_ComponentQtyNeeded > (L_OriginalReservedInternalQty + L_OriginalReservedExternalQty + L_OriginalReservedIncomingQty) then
                    L_ComponentQtyNeeded := L_OriginalReservedInternalQty + L_OriginalReservedExternalQty + L_OriginalReservedIncomingQty;

                //Copro la quantità necessaria nello stesso ordine della riserva (esterna, in arrivo, interna): si libera prima l'interna
                L_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" := L_ComponentQtyNeeded;
                if L_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" > L_OriginalReservedExternalQty then
                    L_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" := L_OriginalReservedExternalQty;
                L_RTempProdOrderFeasibility1."Reserved from Transfers (Base)" := L_ComponentQtyNeeded - L_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)";
                if L_RTempProdOrderFeasibility1."Reserved from Transfers (Base)" > L_OriginalReservedIncomingQty then
                    L_RTempProdOrderFeasibility1."Reserved from Transfers (Base)" := L_OriginalReservedIncomingQty;
                L_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)" := L_ComponentQtyNeeded - L_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" -
                                                                                L_RTempProdOrderFeasibility1."Reserved from Transfers (Base)";

                //Libero dagli impegnati la quantità riservata in eccesso
                L_ExternalQtyToRemove := L_OriginalReservedExternalQty - L_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)";
                L_IncomingQtyToRemove := L_OriginalReservedIncomingQty - L_RTempProdOrderFeasibility1."Reserved from Transfers (Base)";
                L_InternalQtyToRemove := L_OriginalReservedInternalQty - L_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)";
                F_UpdateInventoryAlreadyUsedDictionary(L_RTempProdOrderFeasibility1."External Location",
                                                       L_RTempProdOrderFeasibility1."Internal Location",
                                                       L_RTempProdOrderFeasibility1."Item No.",
                                                       L_RTempProdOrderFeasibility1."Variant Code",
                                                       L_InternalQtyToRemove,
                                                       L_ExternalQtyToRemove,
                                                       L_IncomingQtyToRemove);
                if not L_InternalQtyReleased.Get(L_InternalReleasedKey, L_ReleasedQty) then
                    L_ReleasedQty := 0;
                L_InternalQtyReleased.Set(L_InternalReleasedKey, L_ReleasedQty + L_InternalQtyToRemove);
                if not L_ExternalQtyReleased.Get(L_ExternalReleasedKey, L_ReleasedQty) then
                    L_ReleasedQty := 0;
                L_ExternalQtyReleased.Set(L_ExternalReleasedKey, L_ReleasedQty + L_ExternalQtyToRemove);
                L_RTempProdOrderFeasibility1.Modify(false);
            until L_RTempProdOrderFeasibility1.Next() = 0;
    end;

    ///<summary>Toglie dalle giacenze già utilizzate del componente (esterna, in arrivo e interna) le quantità riservate liberate.</summary>
    local procedure F_UpdateInventoryAlreadyUsedDictionary(P_ExternalLocation: Code[10]; P_InternalLocation: Code[10]; P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_InternalQtyToRemove: Decimal; P_ExternalQtyToRemove: Decimal; P_IncomingQtyToRemove: Decimal)
    var
        L_ExternalInventoryAlreadyUsed, L_IncomingInventoryAlreadyUsed, L_InternalInventoryAlreadyUsed : Decimal;
        L_ExternalComponentInventoryAlreadyUsed, L_IncomingComponentInventoryAlreadyUsed, L_InternalComponentInventoryAlreadyUsed : Dictionary of [Text, Decimal];
        L_ComponentKey: Text;
    begin
        L_ComponentKey := F_GetComponentKey(P_ItemNo, P_VariantCode);
        if P_ExternalLocation <> '' then begin
            if TotalExternalInventoryAlreadyUsed.Get(P_ExternalLocation, L_ExternalComponentInventoryAlreadyUsed) then
                if L_ExternalComponentInventoryAlreadyUsed.Get(L_ComponentKey, L_ExternalInventoryAlreadyUsed) then begin
                    L_ExternalComponentInventoryAlreadyUsed.Set(L_ComponentKey, L_ExternalInventoryAlreadyUsed - P_ExternalQtyToRemove);
                    TotalExternalInventoryAlreadyUsed.Set(P_ExternalLocation, L_ExternalComponentInventoryAlreadyUsed);
                end;
            //Merce in arrivo al terzista
            if TotalIncomingInventoryAlreadyUsed.Get(P_ExternalLocation, L_IncomingComponentInventoryAlreadyUsed) then
                if L_IncomingComponentInventoryAlreadyUsed.Get(L_ComponentKey, L_IncomingInventoryAlreadyUsed) then begin
                    L_IncomingComponentInventoryAlreadyUsed.Set(L_ComponentKey, L_IncomingInventoryAlreadyUsed - P_IncomingQtyToRemove);
                    TotalIncomingInventoryAlreadyUsed.Set(P_ExternalLocation, L_IncomingComponentInventoryAlreadyUsed);
                end;
        end;
        if TotalInternalInventoryAlreadyUsed.Get(P_InternalLocation, L_InternalComponentInventoryAlreadyUsed) then
            if L_InternalComponentInventoryAlreadyUsed.Get(L_ComponentKey, L_InternalInventoryAlreadyUsed) then begin
                L_InternalComponentInventoryAlreadyUsed.Set(L_ComponentKey, L_InternalInventoryAlreadyUsed - P_InternalQtyToRemove);
                TotalInternalInventoryAlreadyUsed.Set(P_InternalLocation, L_InternalComponentInventoryAlreadyUsed);
            end;
    end;

    local procedure F_GetVendorFromProdOrderRoutingLine(P_RProdOrderRoutingLine: Record "Prod. Order Routing Line"; var V_RWorkCenter: Record "Work Center"; var V_RVendor: Record Vendor): Boolean
    var
    begin
        Clear(V_RVendor);
        Clear(V_RWorkCenter);
        if not V_RWorkCenter.Get(P_RProdOrderRoutingLine."Work Center No.") then
            exit(false);
        if not V_RVendor.Get(V_RWorkCenter."Subcontractor No.") then
            exit(false);
        exit(true);
    end;

    procedure GetSubcontractorLocationFromProdOrderRoutingLine(P_RProdOrderRoutingLine: Record "Prod. Order Routing Line"; var V_LocationCode: Code[10]): Boolean
    var
        L_RWorkCenter: Record "Work Center";
    begin
        exit(GetSubcontractorLocationFromProdOrderRoutingLine(P_RProdOrderRoutingLine, L_RWorkCenter, V_LocationCode));
    end;

    //TODO spostare in una codeunit
    procedure GetSubcontractorLocationFromProdOrderRoutingLine(P_RProdOrderRoutingLine: Record "Prod. Order Routing Line"; var V_RWorkCenter: Record "Work Center"; var V_LocationCode: Code[10]): Boolean
    var
        L_RVendor: Record Vendor;
    begin
        if not F_GetVendorFromProdOrderRoutingLine(P_RProdOrderRoutingLine, V_RWorkCenter, L_RVendor) then
            exit(false);
        V_LocationCode := L_RVendor."Subcontracting Location Code";
        exit(true);
    end;

    local procedure F_AddEntryInDictionary(var V_ProdOrderDictionary: Dictionary of [Code[20], Dictionary of [Text, Decimal]]; P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_Qty: Decimal)
    begin
        F_AddEntryInDictionary(V_ProdOrderDictionary, P_RTempProdOrderFeasibility1."Prod. Order No.", P_RTempProdOrderFeasibility1."Item No.", P_RTempProdOrderFeasibility1."Variant Code", P_Qty);
    end;

    local procedure F_AddEntryInDictionary(var V_ProdOrderDictionary: Dictionary of [Code[20], Dictionary of [Text, Decimal]]; P_ProdOrderNo: Code[20]; P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_Qty: Decimal)
    var
        L_Qty: Decimal;
        L_ProdOrderComponentDictionary: Dictionary of [Text, Decimal];
        L_ProdOrderComponentKey: Text;
    begin
        //Uso il codice articolo concatenato con la variante come chiave del dizionario in modo che il calcolo delle qtà comprenda anche la variante
        L_ProdOrderComponentKey := F_GetComponentKey(P_ItemNo, P_VariantCode);

        if V_ProdOrderDictionary.ContainsKey(P_ProdOrderNo) then begin
            L_ProdOrderComponentDictionary := V_ProdOrderDictionary.Get(P_ProdOrderNo);
            if L_ProdOrderComponentDictionary.ContainsKey(L_ProdOrderComponentKey) then begin
                L_Qty := L_ProdOrderComponentDictionary.Get(L_ProdOrderComponentKey);
                P_Qty += L_Qty;
                L_ProdOrderComponentDictionary.Set(L_ProdOrderComponentKey, P_Qty);
            end else
                L_ProdOrderComponentDictionary.Add(L_ProdOrderComponentKey, P_Qty);
            V_ProdOrderDictionary.Set(P_ProdOrderNo, L_ProdOrderComponentDictionary);
        end else begin
            L_ProdOrderComponentDictionary.Add(L_ProdOrderComponentKey, P_Qty);
            V_ProdOrderDictionary.Add(P_ProdOrderNo, L_ProdOrderComponentDictionary);
        end;
    end;

    local procedure F_GetEntryFromDictionary(P_ProdOrderDictionary: Dictionary of [Code[20], Dictionary of [Text, Decimal]]; P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; var V_Qty: Decimal): Boolean
    begin
        exit(F_GetEntryFromDictionary(P_ProdOrderDictionary, P_RTempProdOrderFeasibility1."Prod. Order No.", P_RTempProdOrderFeasibility1."Item No.", P_RTempProdOrderFeasibility1."Variant Code", V_Qty));
    end;

    local procedure F_GetEntryFromDictionary(P_ProdOrderDictionary: Dictionary of [Code[20], Dictionary of [Text, Decimal]]; P_ProdOrderNo: Code[20]; P_ItemNo: Code[20]; P_VariantCode: Code[10]; var V_Qty: Decimal): Boolean
    var
        L_ProdOrderComponentDictionary: Dictionary of [Text, Decimal];
        L_ProdOrderComponentKey: Text;
    begin
        V_Qty := 0;
        L_ProdOrderComponentKey := F_GetComponentKey(P_ItemNo, P_VariantCode);

        if not P_ProdOrderDictionary.Get(P_ProdOrderNo, L_ProdOrderComponentDictionary) then
            exit(false);
        if not L_ProdOrderComponentDictionary.Get(L_ProdOrderComponentKey, V_Qty) then
            exit(false);
        exit(true);
    end;

    ///<summary>Restituisce la chiave univoca del componente (articolo + variante) da usare in tutti i dizionari della pagina.</summary>
    local procedure F_GetComponentKey(P_ItemNo: Code[20]; P_VariantCode: Code[10]): Text
    begin
        //Articolo a lunghezza fissa: con la semplice concatenazione "AB1" senza variante e "AB" con variante "1" darebbero la stessa chiave
        exit(PadStr(P_ItemNo, MaxStrLen(P_ItemNo)) + P_VariantCode);
    end;

    ///<summary>Calcola le giacenze fisiche, le quantità in trasferimento verso il terzista e i totali informativi del componente.</summary>
    local procedure F_CalcTotalInternalAndExternalComponentInventory(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE"; var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE")
    var
        L_QtyInTransitToSubcontractor, L_QtyToShipToSubcontractor : Decimal;
        L_InventoryType: Option Internal,OtherInternal,External;
    begin
        //Ordini di trasferimento verso il terzista: quantità da spedire e in transito
        if V_RTempProdOrderFeasibility."Subcontracting Location Code" <> '' then begin
            F_GetQtyInTransferOrderToSubcontractor(V_RTempProdOrderFeasibility1."Item No.", V_RTempProdOrderFeasibility1."Variant Code",
                                                   V_RTempProdOrderFeasibility."Subcontracting Location Code", L_QtyToShipToSubcontractor, L_QtyInTransitToSubcontractor);
            V_RTempProdOrderFeasibility1."Qty. in Transfer Order" := L_QtyToShipToSubcontractor;
            V_RTempProdOrderFeasibility1."Qty. in Transit" := L_QtyInTransitToSubcontractor;
        end;

        //Giacenza interna fisica
        V_RTempProdOrderFeasibility1."Internal Inventory" := F_GetComponentInventory(L_InventoryType::Internal, V_RTempProdOrderFeasibility1."Item No.", V_RTempProdOrderFeasibility1."Variant Code",
                                                                                     V_RTempProdOrderFeasibility1."Internal Location");

        //Giacenza interna altre ubicazioni
        V_RTempProdOrderFeasibility1."Internal Inventory Other Loc." := F_GetComponentInventory(L_InventoryType::OtherInternal, V_RTempProdOrderFeasibility1."Item No.", V_RTempProdOrderFeasibility1."Variant Code",
                                                                                                V_RTempProdOrderFeasibility1."Internal Location");

        //Giacenza esterna fisica, solo se il terzista ha l'ubicazione di conto lavoro: con il filtro vuoto verrebbe letta la giacenza senza ubicazione
        if (V_RTempProdOrderFeasibility.Subcontractor <> '') and (V_RTempProdOrderFeasibility."Subcontracting Location Code" <> '') then
            V_RTempProdOrderFeasibility1."External Inventory" := F_GetComponentInventory(L_InventoryType::External, V_RTempProdOrderFeasibility1."Item No.", V_RTempProdOrderFeasibility1."Variant Code",
                                                                                         V_RTempProdOrderFeasibility."Subcontracting Location Code");

        //Giacenza utilizzabile adesso: interna + esterna fisiche
        V_RTempProdOrderFeasibility1."Global Inventory" := V_RTempProdOrderFeasibility1."Internal Inventory" + V_RTempProdOrderFeasibility1."External Inventory";

        //Rimanente del componente negli ordini rilasciati presso il terzista (senza ubicazione verrebbero sommati i componenti senza ubicazione)
        if V_RTempProdOrderFeasibility."Subcontracting Location Code" <> '' then
            V_RTempProdOrderFeasibility1."Total Ext. Rem. Qty. (Base)" := F_GetComponentRemQtyOnReleasedLines(V_RTempProdOrderFeasibility1."Item No.", V_RTempProdOrderFeasibility1."Variant Code",
                                                                                                             V_RTempProdOrderFeasibility."Subcontracting Location Code");

        //Rimanente del componente negli ordini rilasciati nell'ubicazione interna
        V_RTempProdOrderFeasibility1."Qty. on Int. Component Lines" := F_GetComponentRemQtyOnReleasedLines(V_RTempProdOrderFeasibility1."Item No.", V_RTempProdOrderFeasibility1."Variant Code",
                                                                                                          V_RTempProdOrderFeasibility1."Internal Location");
    end;

    ///<summary>Restituisce la quantità del componente negli ordini di trasferimento verso il terzista, da qualsiasi ubicazione di partenza.</summary>
    ///<param name="V_QtyToShip">Quantità ancora da spedire.</param>
    ///<param name="V_QtyInTransit">Quantità spedita e non ancora ricevuta.</param>
    local procedure F_GetQtyInTransferOrderToSubcontractor(P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_SubcontractingLocationCode: Code[10]; var V_QtyToShip: Decimal; var V_QtyInTransit: Decimal)
    var
        L_RTransferLine: Record "Transfer Line";
        L_CacheKeyInTransit, L_CacheKeyToShip : Text;
    begin
        L_CacheKeyToShip := F_GetComponentQtyCacheKey('TRS', P_SubcontractingLocationCode, '', P_ItemNo, P_VariantCode);
        L_CacheKeyInTransit := F_GetComponentQtyCacheKey('TRT', P_SubcontractingLocationCode, '', P_ItemNo, P_VariantCode);
        if ComponentQtyCache.Get(L_CacheKeyToShip, V_QtyToShip) and ComponentQtyCache.Get(L_CacheKeyInTransit, V_QtyInTransit) then
            exit;

        V_QtyToShip := 0;
        V_QtyInTransit := 0;
        FilterTransferLineToSubcontractor(L_RTransferLine, P_SubcontractingLocationCode, P_ItemNo, P_VariantCode);
        if not L_RTransferLine.IsEmpty then begin
            L_RTransferLine.CalcSums("Outstanding Qty. (Base)", "Qty. in Transit (Base)");
            V_QtyToShip := L_RTransferLine."Outstanding Qty. (Base)";
            V_QtyInTransit := L_RTransferLine."Qty. in Transit (Base)";
        end;
        //Le due chiavi vengono sempre memorizzate insieme
        ComponentQtyCache.Add(L_CacheKeyToShip, V_QtyToShip);
        ComponentQtyCache.Add(L_CacheKeyInTransit, V_QtyInTransit);
    end;

    ///<summary>Filtra le righe degli ordini di trasferimento del componente verso il terzista, da qualsiasi ubicazione di partenza. Usata anche dai drill-down dei componenti.</summary>
    procedure FilterTransferLineToSubcontractor(var V_RTransferLine: Record "Transfer Line"; P_SubcontractingLocationCode: Code[10]; P_ItemNo: Code[20]; P_VariantCode: Code[10])
    begin
        V_RTransferLine.SetCurrentKey("Item No.", "Variant Code");
        V_RTransferLine.SetRange("Item No.", P_ItemNo);
        V_RTransferLine.SetRange("Variant Code", P_VariantCode);
        V_RTransferLine.SetRange("Transfer-to Code", P_SubcontractingLocationCode);
        //Escludo le righe derivate create alla spedizione: la loro quantità è già compresa nella riga originale
        V_RTransferLine.SetRange("Derived From Line No.", 0);
    end;

    ///<summary>Restituisce la giacenza del componente nell'ubicazione indicata o nelle altre ubicazioni interne.</summary>
    ///<param name="P_InventoryType">Internal ed External: nell'ubicazione indicata; OtherInternal: nelle altre ubicazioni interne.</param>
    local procedure F_GetComponentInventory(P_InventoryType: Option Internal,OtherInternal,External; P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_LocationCode: Code[10]) O_Qty: Decimal
    var
        L_RItem: Record Item;
        L_CacheKey: Text;
    begin
        case P_InventoryType of
            P_InventoryType::Internal:
                L_CacheKey := F_GetComponentQtyCacheKey('INT', P_LocationCode, '', P_ItemNo, P_VariantCode);
            P_InventoryType::OtherInternal:
                L_CacheKey := F_GetComponentQtyCacheKey('OTH', P_LocationCode, '', P_ItemNo, P_VariantCode);
            P_InventoryType::External:
                L_CacheKey := F_GetComponentQtyCacheKey('EXT', P_LocationCode, '', P_ItemNo, P_VariantCode);
        end;
        if ComponentQtyCache.Get(L_CacheKey, O_Qty) then
            exit;

        //Serve solo per calcolare il campo Inventory: non carico gli altri campi dell'articolo
        L_RItem.SetLoadFields("No.");
        if not L_RItem.Get(P_ItemNo) then
            Clear(L_RItem);
        L_RItem.SetRange("Variant Filter", P_VariantCode);
        case P_InventoryType of
            P_InventoryType::Internal,
            P_InventoryType::External:
                L_RItem.SetRange("Location Filter", P_LocationCode);
            P_InventoryType::OtherInternal:
                //L'ubicazione passata come parametro viene trattata come valore letterale, anche se vuota o con caratteri speciali
                L_RItem.SetFilter("Location Filter", '(' + InternalLocationFilter + ')&<>%1', P_LocationCode);
        end;
        L_RItem.CalcFields(Inventory);
        O_Qty := L_RItem.Inventory;
        ComponentQtyCache.Add(L_CacheKey, O_Qty);
    end;

    ///<summary>Restituisce il rimanente del componente negli ordini di produzione rilasciati nell'ubicazione indicata.</summary>
    local procedure F_GetComponentRemQtyOnReleasedLines(P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_LocationCode: Code[10]) O_Qty: Decimal
    var
        L_RProdOrderComponent: Record "Prod. Order Component";
        L_CacheKey: Text;
    begin
        L_CacheKey := F_GetComponentQtyCacheKey('REM', P_LocationCode, '', P_ItemNo, P_VariantCode);
        if ComponentQtyCache.Get(L_CacheKey, O_Qty) then
            exit;

        L_RProdOrderComponent.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date");
        L_RProdOrderComponent.SetRange("Item No.", P_ItemNo);
        L_RProdOrderComponent.SetRange("Variant Code", P_VariantCode);
        L_RProdOrderComponent.SetRange(Status, L_RProdOrderComponent.Status::Released);
        L_RProdOrderComponent.SetRange("Location Code", P_LocationCode);
        L_RProdOrderComponent.CalcSums("Remaining Qty. (Base)");
        O_Qty := L_RProdOrderComponent."Remaining Qty. (Base)";
        ComponentQtyCache.Add(L_CacheKey, O_Qty);
    end;

    ///<summary>Restituisce la chiave di ComponentQtyCache: tipo di quantità, ubicazioni e componente.</summary>
    local procedure F_GetComponentQtyCacheKey(P_QtyType: Text[3]; P_LocationCode1: Code[10]; P_LocationCode2: Code[10]; P_ItemNo: Code[20]; P_VariantCode: Code[10]): Text
    begin
        //Ubicazioni a lunghezza fissa: combinazioni diverse non possono generare la stessa chiave
        exit(P_QtyType + PadStr(P_LocationCode1, MaxStrLen(P_LocationCode1)) + PadStr(P_LocationCode2, MaxStrLen(P_LocationCode2)) + F_GetComponentKey(P_ItemNo, P_VariantCode));
    end;

    procedure F_SetCurrentKeyOnRec()
    begin
        Rec.SetCurrentKey("Order Status", "Due Date", "Prod. Order No.", "Feasibility Line No.");
    end;

    local procedure F_ResetRec()
    begin
        Rec.Reset();
        F_SetCurrentKeyOnRec();
    end;

    ///<summary>Filtra gli ordini di produzione che, prima di quello corrente, hanno riservato giacenza interna o esterna del componente selezionato.</summary>
    local procedure F_FilterProdOrdersForComponentUsingInventory(P_InventoryType: Option Internal,External): Boolean
    var
        L_ExternalLocation, L_InternalLocation, L_LocationCode, L_VariantCode : Code[10];
        L_ItemNo: Code[20];
        L_ProdOrderFilter: Text;
    begin
        CurrPage.ComponentsPart.Page.GetRecComponent(L_ItemNo, L_VariantCode);
        CurrPage.ComponentsPart.Page.GetRecLocation(L_InternalLocation, L_ExternalLocation);

        case P_InventoryType of
            P_InventoryType::Internal:
                L_LocationCode := L_InternalLocation;
            P_InventoryType::External:
                L_LocationCode := L_ExternalLocation;
        end;

        L_ProdOrderFilter := RTempProdOrderFeasibility1.GetPrevProdOrdersReservingInventoryFilter(L_ItemNo,
                                                                                                  L_VariantCode,
                                                                                                  L_LocationCode,
                                                                                                  P_InventoryType,
                                                                                                  Rec."Calculation Sequence");
        if L_ProdOrderFilter = '' then
            exit(false);
        L_ProdOrderFilter += '|' + Rec."Prod. Order No.";
        F_ResetRec();
        Rec.FilterGroup(20);
        Rec.SetFilter("Prod. Order No.", L_ProdOrderFilter);
        Rec.FilterGroup(0);
        CurrPage.ComponentsPart.Page.SetFiltersOnComponent(L_ItemNo, L_VariantCode);
        exit(true);
    end;

    local procedure F_CreateTransferOrder(var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary)
    var
        L_RLocation: Record Location;
        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
        L_RTransferHeader: Record "Transfer Header";
        L_RTransferLine: Record "Transfer Line";
        L_InTransitLocationCode: Code[10];
        L_LineNo: Integer;
        L_NoComponentForTransferOrderErr: Label 'No suitable components are available in production order %1 to create a transfer order.';
        L_PartialTransferOrderLineInsertConfirm: Label 'For one or more selected components, available internal inventory is insufficient to fully cover the remaining quantity. Do you still want to create the transfer order?';
        L_TransferOrderCreationConfirm: Label 'Do you confirm transfer order creation?';
        L_LastLineNoByLocations: Dictionary of [Text, Integer]; //Ubicazione interna + ubicazione esterna, ultimo nr. riga dell'ordine di trasferimento
        L_TransferHeaderNoByLocations: Dictionary of [Text, Code[20]]; //Ubicazione interna + ubicazione esterna, nr. ordine di trasferimento
        L_TransferHeaderNo: Code[20];
        L_LocationsKey: Text;
    begin
        if V_RTempProdOrderFeasibility1.IsEmpty then
            Error(L_NoComponentForTransferOrderErr, Rec."Prod. Order No.");

        F_DoCheckForTransferLine(V_RTempProdOrderFeasibility1);

        if not Confirm(L_TransferOrderCreationConfirm, false) then
            exit;

        //Chiedo conferma se si vuole continuare con la creazione dell'ordine di transferimento anche se ci sono componenti con giacenza interna che copre solo parzialmente il fabbisogno
        L_RTempProdOrderFeasibility1.Copy(V_RTempProdOrderFeasibility1, true);
        if L_RTempProdOrderFeasibility1.FindSet() then
            repeat
                if F_GetComponentTotalReservedQty(L_RTempProdOrderFeasibility1) < L_RTempProdOrderFeasibility1."Remaining Qty. (Base)" then begin
                    if not Confirm(L_PartialTransferOrderLineInsertConfirm, false, L_RTempProdOrderFeasibility1."Item No." + ' ' + L_RTempProdOrderFeasibility1."Component Description") then
                        exit;
                    break;
                end;
            until L_RTempProdOrderFeasibility1.Next() = 0;

        //Se c'è più di un ubicazione da usare come transito la faccio scegliere
        L_RLocation.SetRange("Use As In-Transit", true);
        if L_RLocation.Count = 1 then begin
            if L_RLocation.FindFirst() then
                L_InTransitLocationCode := L_RLocation.Code;
        end else begin
            if Page.RunModal(0, L_RLocation) <> Action::LookupOK then
                exit;
            L_InTransitLocationCode := L_RLocation.Code;
        end;

        L_RTempProdOrderFeasibility1.Copy(V_RTempProdOrderFeasibility1, true);
        if L_RTempProdOrderFeasibility1.FindSet() then
            repeat
                //Un ordine di trasferimento per ogni coppia di ubicazioni (interna, esterna): i componenti possono alternare ubicazioni diverse,
                //quindi la riga va aggiunta all'ordine della sua coppia e non all'ultimo creato
                L_LocationsKey := PadStr(L_RTempProdOrderFeasibility1."Internal Location", MaxStrLen(L_RTempProdOrderFeasibility1."Internal Location")) +
                                  L_RTempProdOrderFeasibility1."External Location";
                if not L_TransferHeaderNoByLocations.Get(L_LocationsKey, L_TransferHeaderNo) then begin
                    L_RTransferHeader.Init();
                    L_RTransferHeader."No." := '';
                    L_RTransferHeader.Insert(true);
                    L_RTransferHeader.Validate("Transfer-from Code", L_RTempProdOrderFeasibility1."Internal Location");
                    L_RTransferHeader.Validate("Transfer-to Code", L_RTempProdOrderFeasibility1."External Location");
                    L_RTransferHeader.Validate("In-Transit Code", L_InTransitLocationCode);
                    L_RTransferHeader.Modify(true);
                    L_TransferHeaderNo := L_RTransferHeader."No.";
                    L_TransferHeaderNoByLocations.Add(L_LocationsKey, L_TransferHeaderNo);
                    L_LastLineNoByLocations.Add(L_LocationsKey, 0);
                end;
                L_LineNo := L_LastLineNoByLocations.Get(L_LocationsKey) + 10000;
                L_LastLineNoByLocations.Set(L_LocationsKey, L_LineNo);
                L_RTransferLine.Init();
                L_RTransferLine."Document No." := L_TransferHeaderNo;
                L_RTransferLine."Line No." := L_LineNo;
                L_RTransferLine.Validate("Item No.", L_RTempProdOrderFeasibility1."Item No.");
                L_RTransferLine.Validate("Variant Code", L_RTempProdOrderFeasibility1."Variant Code");
                L_RTransferLine.Validate("Quantity (Base)", L_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)");
                L_RTransferLine.Validate("Qty. to Ship (Base)", L_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)");
                L_RTransferLine.Insert(true);
            until L_RTempProdOrderFeasibility1.Next() = 0;

        Page.Run(Page::"Transfer Order", L_RTransferHeader);
    end;

    local procedure F_DoCheckForTransferLine(var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary)
    var
        L_RTempErrorMessage: Record "Error Message" temporary;
        L_RLocation: Record Location;
        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
        L_NoInternalInventoryErr: Label 'No internal inventory is available for component %1. It is not possible to create the transfer order.';
        L_NoInTransitLocation: Label 'There are no locations to use for the transit. The transfer order cannot be created.';
        L_NoSubcontractorErr: Label 'Component %1 must not be processed by a subcontractor. Unable to proceed with transfer order creation.';
        L_NoTransferRequiredErr: Label 'No transfer is required for component %1, as the external inventory and the material already in transfer orders to the subcontractor cover the required quantity.';
    begin
        L_RLocation.SetRange("Use As In-Transit", true);
        if not L_RLocation.FindFirst() then
            L_RTempErrorMessage.LogSimpleMessage(L_RTempErrorMessage."Message Type"::Error, L_NoInTransitLocation)
        else begin
            L_RTempProdOrderFeasibility1.Copy(V_RTempProdOrderFeasibility1, true);
            if L_RTempProdOrderFeasibility1.FindSet() then
                repeat
                    if L_RTempProdOrderFeasibility1."External Location" <> '' then begin
                        //Il fabbisogno coperto dalla giacenza esterna e dalla merce già negli ordini di trasferimento verso il terzista non va trasferito di nuovo
                        if (L_RTempProdOrderFeasibility1."Ext. Reserved Quantity (Base)" + L_RTempProdOrderFeasibility1."Reserved from Transfers (Base)") < L_RTempProdOrderFeasibility1."Remaining Qty. (Base)" then begin
                            if L_RTempProdOrderFeasibility1."Int. Reserved Quantity (Base)" = 0 then
                                L_RTempErrorMessage.LogSimpleMessage(L_RTempErrorMessage."Message Type"::Error, StrSubstNo(L_NoInternalInventoryErr, L_RTempProdOrderFeasibility1."Item No." + ' - ' + L_RTempProdOrderFeasibility1."Component Description"));
                        end else
                            L_RTempErrorMessage.LogSimpleMessage(L_RTempErrorMessage."Message Type"::Error, StrSubstNo(L_NoTransferRequiredErr, L_RTempProdOrderFeasibility1."Item No." + ' - ' + L_RTempProdOrderFeasibility1."Component Description"));
                    end else
                        L_RTempErrorMessage.LogSimpleMessage(L_RTempErrorMessage."Message Type"::Error, StrSubstNo(L_NoSubcontractorErr, L_RTempProdOrderFeasibility1."Item No." + ' - ' + L_RTempProdOrderFeasibility1."Component Description"));
                until L_RTempProdOrderFeasibility1.Next() = 0;
        end;

        L_RTempErrorMessage.ShowErrorMessages(true);
    end;

    ///<summary>Restituisce la quantità del componente ancora da spedire negli ordini di trasferimento in uscita dall'ubicazione indicata. Il valore viene memorizzato.</summary>
    local procedure F_GetQtyInTransferOrder(P_FromLocationCode: Code[10]; P_ItemNo: Code[20]; P_VariantCode: Code[10]): Decimal
    var
        L_QtyInTransferOrder: Decimal;
        L_QtyInTransferOrderPerComponent: Dictionary of [Text, Decimal];
        L_ComponentKey: Text;
    begin
        L_ComponentKey := F_GetComponentKey(P_ItemNo, P_VariantCode);
        if GlobalQtyInTransferOrderPerInternalLocationAndComponent.Get(P_FromLocationCode, L_QtyInTransferOrderPerComponent) then begin
            if L_QtyInTransferOrderPerComponent.Get(L_ComponentKey, L_QtyInTransferOrder) then
                exit(L_QtyInTransferOrder);
            //Memorizzo anche la quantità 0 (il caso più frequente), così la query non viene ripetuta per gli altri ordini con lo stesso componente
            L_QtyInTransferOrder := F_CalcQtyInTransferOrderPerLocationAndComponent(P_FromLocationCode, P_ItemNo, P_VariantCode);
            L_QtyInTransferOrderPerComponent.Add(L_ComponentKey, L_QtyInTransferOrder);
            GlobalQtyInTransferOrderPerInternalLocationAndComponent.Set(P_FromLocationCode, L_QtyInTransferOrderPerComponent);
        end else begin
            L_QtyInTransferOrder := F_CalcQtyInTransferOrderPerLocationAndComponent(P_FromLocationCode, P_ItemNo, P_VariantCode);
            L_QtyInTransferOrderPerComponent.Add(L_ComponentKey, L_QtyInTransferOrder);
            GlobalQtyInTransferOrderPerInternalLocationAndComponent.Add(P_FromLocationCode, L_QtyInTransferOrderPerComponent);
        end;
        exit(L_QtyInTransferOrder);
    end;

    local procedure F_CalcQtyInTransferOrderPerLocationAndComponent(P_FromLocationCode: Code[10]; P_ItemNo: Code[20]; P_VariantCode: Code[10]): Decimal
    begin
        exit(F_CalcQtyInTransferOrderPerLocationAndComponent(P_FromLocationCode, '', P_ItemNo, P_VariantCode));
    end;

    ///<summary>Restituisce la quantità del componente ancora da spedire negli ordini di trasferimento, per ubicazione di partenza ed eventualmente di arrivo.</summary>
    local procedure F_CalcQtyInTransferOrderPerLocationAndComponent(P_FromLocationCode: Code[10]; P_ToLocationCode: Code[10]; P_ItemNo: Code[20]; P_VariantCode: Code[10]): Decimal
    var
        L_RTransferLine: Record "Transfer Line";
    begin
        L_RTransferLine.SetRange("Transfer-from Code", P_FromLocationCode);
        if P_ToLocationCode <> '' then
            L_RTransferLine.SetRange("Transfer-to Code", P_ToLocationCode);
        L_RTransferLine.SetRange("Item No.", P_ItemNo);
        L_RTransferLine.SetRange("Variant Code", P_VariantCode);
        if L_RTransferLine.IsEmpty then
            exit(0);
        //Solo la quantità da spedire: quella spedita è già uscita dalla giacenza dell'ubicazione di partenza
        L_RTransferLine.CalcSums("Outstanding Qty. (Base)");
        exit(L_RTransferLine."Outstanding Qty. (Base)");
    end;

    local procedure F_ReloadPageToApplyOption()
    var
        L_RTempRec: Record "Prod. Order Feasibility PTE" temporary;
        L_ReloadToApplyOptionConfirm: Label 'The page must be reloaded to apply the selected option; you can do this later, but the option will not be active until the page is reloaded. Do you want to proceed?';
    begin
        L_RTempRec.Copy(Rec, true);
        L_RTempRec.Reset();
        if L_RTempRec.IsEmpty then
            exit;
        if not CConfirmManagement.GetResponseOrDefault(L_ReloadToApplyOptionConfirm, true) then
            exit;
        F_LoadData();
    end;

    //TODO Procedure che sarà da spostare in Flex_Manufacturing_Interface perché la pagina è nella starter (sarebbe da mettere in una codeunit)
    procedure ShowBinContent(P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_LocationCode: Code[10])
    var
        L_RBinContentTracking: Record "Bin Content Tracking FLE";
        L_RLocation: Record Location;
    begin
        L_RLocation.Get(P_LocationCode);
        L_RLocation.TestField("Bin Mandatory", true);

        //Non cambio il filtergroup in modo che i filtri possano essere rimossi
        L_RBinContentTracking.SetRange("Item No.", P_ItemNo);
        L_RBinContentTracking.SetRange("Variant Code", P_VariantCode);
        L_RBinContentTracking.SetRange("Location Code", P_LocationCode);
        Page.Run(Page::"Bin Contents Tracking FLE", L_RBinContentTracking);
    end;

    [TryFunction]
    local procedure F_CheckThatProdOrderIsExternal(P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary)
    var
        L_NoExternalOperation: Label 'The production order does not have external operations that consume components inventory.';
    begin
        F_CheckThatProdOrderIsExternal(P_RTempProdOrderFeasibility, L_NoExternalOperation);
    end;

    [TryFunction]
    local procedure F_CheckThatProdOrderIsExternal(P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; P_ErrorText: Text)
    begin
        if P_RTempProdOrderFeasibility.Subcontractor = '' then
            Error(P_ErrorText);
    end;

    local procedure F_DisableActionAndDrillDownAtDueDateChange()
    begin
        BDisableActionAndDrillDownAtDueDateChange := true;
        CurrPage.ComponentsPart.Page.DisableDrillDownOnInventoryUsedByOther();
    end;

    #region Lookup
    local procedure F_LookupItemNo(var V_Text: Text) O_BResult: Boolean
    var
        L_RItem: Record Item;
        L_FItemList: Page "Item List";
        L_BIsHandled: Boolean;
    begin
        L_RItem.FilterGroup(20);
        L_RItem.SetRange(Type, L_RItem.Type::Inventory);
        L_RItem.SetRange("Production Blocked", L_RItem."Production Blocked"::" ");
        L_RItem.SetRange(Blocked, false);
        L_RItem.FilterGroup(0);
        L_RItem.SetFilter("Routing No.", '<>%1', '');
        L_RItem.SetFilter("Production BOM No.", '<>%1', '');
        L_RItem."No." := CopyStr(V_Text, 1, MaxStrLen(L_RItem."No."));
        L_BIsHandled := false;
        OnLookupItemAfterFilter(L_RItem, V_Text, O_BResult, L_BIsHandled);
        if L_BIsHandled then
            exit(O_BResult);
        L_FItemList.SetTableView(L_RItem);
        L_FItemList.SetRecord(L_RItem);
        L_FItemList.LookupMode := true;
        if L_FItemList.RunModal() <> Action::LookupOK then
            exit(false);
        V_Text := L_FItemList.GetSelectionFilter();
        exit(true);
    end;

    local procedure F_LookupSubcontractorNo(var V_Text: Text) O_BResult: Boolean
    var
        L_RWorkCenter: Record "Work Center";
        L_FWorkCenterList: Page "Work Center List";
        L_RecRef: RecordRef;
        L_BIsHandled: Boolean;
    begin
        L_RWorkCenter.FilterGroup(20);
        L_RWorkCenter.SetFilter("Subcontractor No.", '<>%1', '');
        L_RWorkCenter.FilterGroup(0);
        L_RWorkCenter."No." := CopyStr(V_Text, 1, MaxStrLen(L_RWorkCenter."No."));
        L_BIsHandled := false;
        OnLookupSubcontractorAfterFilter(L_RWorkCenter, V_Text, O_BResult, L_BIsHandled);
        if L_BIsHandled then
            exit(O_BResult);
        L_FWorkCenterList.SetTableView(L_RWorkCenter);
        L_FWorkCenterList.SetRecord(L_RWorkCenter);
        L_FWorkCenterList.LookupMode := true;
        if L_FWorkCenterList.RunModal() <> Action::LookupOK then
            exit(false);
        L_FWorkCenterList.SetSelectionFilter(L_RWorkCenter);
        L_RecRef.GetTable(L_RWorkCenter);
        V_Text := CSelectionFilterMgt.GetSelectionFilter(L_RecRef, L_RWorkCenter.FieldNo("No."));
        exit(true);
    end;

    local procedure F_LookupStandardTaskCode(var V_Text: Text) O_BResult: Boolean
    var
        L_RStandardTask: Record "Standard Task";
        L_FStandardTaskList: Page "Standard Tasks";
        L_RecRef: RecordRef;
        L_BIsHandled: Boolean;
    begin
        L_RStandardTask.Code := CopyStr(V_Text, 1, MaxStrLen(L_RStandardTask.Code));
        L_BIsHandled := false;
        OnLookupStandardTaskCodeOnBeforeRunPage(L_RStandardTask, V_Text, O_BResult, L_BIsHandled);
        if L_BIsHandled then
            exit(O_BResult);
        L_FStandardTaskList.SetTableView(L_RStandardTask);
        L_FStandardTaskList.SetRecord(L_RStandardTask);
        L_FStandardTaskList.LookupMode := true;
        if L_FStandardTaskList.RunModal() <> Action::LookupOK then
            exit(false);
        L_FStandardTaskList.SetSelectionFilter(L_RStandardTask);
        L_RecRef.GetTable(L_RStandardTask);
        V_Text := CSelectionFilterMgt.GetSelectionFilter(L_RecRef, L_RStandardTask.FieldNo(Code));
        exit(true);
    end;

    ///<remarks>Funzione simile a F_LookupItemNo ma fatta in modo da avere un evento a parte e perché non voglio far inserire più di un nr. articolo alla volta come filtro.</remarks>
    local procedure F_LookupComponentItemNo(var V_Text: Text) O_BResult: Boolean
    var
        L_RItem: Record Item;
        L_BIsHandled: Boolean;
    begin
        L_RItem.FilterGroup(20);
        L_RItem.SetRange(Type, L_RItem.Type::Inventory);
        L_RItem.SetRange("Production Blocked", L_RItem."Production Blocked"::" ");
        L_RItem.SetRange(Blocked, false);
        L_RItem.FilterGroup(0);
        L_RItem."No." := CopyStr(V_Text, 1, MaxStrLen(L_RItem."No."));
        L_BIsHandled := false;
        OnLookupComponentItemNoAfterFilter(L_RItem, V_Text, O_BResult, L_BIsHandled);
        if L_BIsHandled then
            exit(O_BResult);
        if Page.RunModal(Page::"Item List", L_RItem) <> Action::LookupOK then
            exit(false);
        V_Text := L_RItem."No.";
        exit(true);
    end;

    local procedure F_LookupVariantCode(var V_Text: Text; P_ItemNo: Code[20]) O_BResult: Boolean
    var
        L_RItemVariant: Record "Item Variant";
        L_BIsHandled: Boolean;
    begin
        if P_ItemNo = '' then
            exit(false);
        L_RItemVariant.SetRange("Item No.", P_ItemNo);
        if L_RItemVariant.IsEmpty then
            exit(false);
        L_RItemVariant.Code := CopyStr(V_Text, 1, MaxStrLen(L_RItemVariant.Code));
        L_RItemVariant."Item No." := CopyStr(P_ItemNo, 1, MaxStrLen(L_RItemVariant."Item No."));
        L_BIsHandled := false;
        OnLookupVariantCodeAfterFilter(L_RItemVariant, V_Text, O_BResult, L_BIsHandled);
        if L_BIsHandled then
            exit(O_BResult);
        if Page.RunModal(Page::"Item Variants", L_RItemVariant) <> Action::LookupOK then
            exit(false);
        V_Text := L_RItemVariant.Code;
        exit(true);
    end;
    #endregion

    procedure FilterProdOrderLineForExpectedReceiptQty(var V_RProdOrderLine: Record "Prod. Order Line"; P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_InternalLocatioCode: Code[10])
    begin
        //Key5
        V_RProdOrderLine.SetCurrentKey(Status, "Item No.", "Variant Code", "Location Code", "Due Date");
        //Escludo i Simulati (sono solo stime) e i Pianificati (proposte non ancora confermate): considero come entrata solo gli ordini confermati e rilasciati
        V_RProdOrderLine.SetRange(Status, V_RProdOrderLine.Status::"Firm Planned", V_RProdOrderLine.Status::Released);
        V_RProdOrderLine.SetRange("Item No.", P_ItemNo);
        V_RProdOrderLine.SetRange("Variant Code", P_VariantCode);
        V_RProdOrderLine.SetRange("Location Code", P_InternalLocatioCode);
        V_RProdOrderLine.SetFilter("Remaining Qty. (Base)", '>%1', 0);
    end;

    procedure FilterPurchaseLineForExpectedReceiptQty(var V_RPurchaseLine: Record "Purchase Line"; P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_InternalLocatioCode: Code[10])
    begin
        //Key3
        V_RPurchaseLine.SetCurrentKey("Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date");
        V_RPurchaseLine.SetRange("Document Type", V_RPurchaseLine."Document Type"::Order);
        V_RPurchaseLine.SetRange(Type, V_RPurchaseLine.Type::Item);
        V_RPurchaseLine.SetRange("No.", P_ItemNo);
        V_RPurchaseLine.SetRange("Variant Code", P_VariantCode);
        V_RPurchaseLine.SetRange("Location Code", P_InternalLocatioCode);
        V_RPurchaseLine.SetFilter("Outstanding Qty. (Base)", '>%1', 0);
        V_RPurchaseLine.SetFilter("Prod. Order No.", '%1', '');
    end;

    procedure FilterProdOrderLineForExpectedReceiptQty(var V_RAssemblyHeader: Record "Assembly Header"; P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_InternalLocatioCode: Code[10])
    begin
        //Key2
        V_RAssemblyHeader.SetCurrentKey("Document Type", "Item No.", "Variant Code", "Location Code", "Due Date");
        V_RAssemblyHeader.SetRange("Document Type", V_RAssemblyHeader."Document Type"::Order);
        V_RAssemblyHeader.SetRange("Item No.", P_ItemNo);
        V_RAssemblyHeader.SetRange("Variant Code", P_VariantCode);
        V_RAssemblyHeader.SetRange("Location Code", P_InternalLocatioCode);
        V_RAssemblyHeader.SetFilter("Remaining Quantity (Base)", '>%1', 0);
    end;

    ///<summary>Calcola la quantità prevista in entrata per il componente specificato. È la somma degli ordini di acquisto, di produzione e di assemblaggio che verseranno giacenza nell'ubicazione specificata.</summary>
    local procedure F_GetExpectedInboundQty(P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_InternalLocatioCode: Code[10]) O_Qty: Decimal
    var
        L_RAssemblyHeader: Record "Assembly Header";
        L_RProdOrderLine: Record "Prod. Order Line";
        L_RPurchaseLine: Record "Purchase Line";
        L_ExpectedReceiptQtyByComponent: Dictionary of [Text, Decimal];
        L_ComponentKey: Text;
    begin
        //La cache è per ubicazione interna perché lo stesso componente può essere prelevato da ubicazioni diverse (vedi F_GetComponentInternalLocation)
        L_ComponentKey := F_GetComponentKey(P_ItemNo, P_VariantCode);
        if ExpectedReceiptQtyForComponent.Get(P_InternalLocatioCode, L_ExpectedReceiptQtyByComponent) then
            if L_ExpectedReceiptQtyByComponent.Get(L_ComponentKey, O_Qty) then
                exit;

        //Ordini di produzione
        FilterProdOrderLineForExpectedReceiptQty(L_RProdOrderLine, P_ItemNo, P_VariantCode, P_InternalLocatioCode);
        if not L_RProdOrderLine.IsEmpty() then
            L_RProdOrderLine.CalcSums("Remaining Qty. (Base)");

        //Ordini di acquisto
        FilterPurchaseLineForExpectedReceiptQty(L_RPurchaseLine, P_ItemNo, P_VariantCode, P_InternalLocatioCode);
        if not L_RPurchaseLine.IsEmpty() then
            L_RPurchaseLine.CalcSums("Outstanding Qty. (Base)");

        //Ordini di assemblaggio
        FilterProdOrderLineForExpectedReceiptQty(L_RAssemblyHeader, P_ItemNo, P_VariantCode, P_InternalLocatioCode);
        if not L_RAssemblyHeader.IsEmpty() then
            L_RAssemblyHeader.CalcSums("Remaining Quantity (Base)");

        O_Qty := (L_RProdOrderLine."Remaining Qty. (Base)" + L_RPurchaseLine."Outstanding Qty. (Base)" + L_RAssemblyHeader."Remaining Quantity (Base)");
        L_ExpectedReceiptQtyByComponent.Set(L_ComponentKey, O_Qty);
        ExpectedReceiptQtyForComponent.Set(P_InternalLocatioCode, L_ExpectedReceiptQtyByComponent);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookupItemAfterFilter(var Item: Record Item; var Text: Text; var LookupResult: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookupSubcontractorAfterFilter(var WorkCenter: Record "Work Center"; var Text: Text; var LookupResult: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookupStandardTaskCodeOnBeforeRunPage(var StandardTask: Record "Standard Task"; var Text: Text; var LookupResult: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookupComponentItemNoAfterFilter(var Item: Record Item; var Text: Text; var LookupResult: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookupVariantCodeAfterFilter(var ItemVariant: Record "Item Variant"; var Text: Text; var LookupResult: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcFeasibilityOnAfterSetFilterOnProdOrderLine(var Rec: Record "Prod. Order Feasibility PTE" temporary; var ProdOrderLine: Record "Prod. Order Line"; var RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; IncludeFirmPlannedProdOrder: Boolean; ItemComponentNoFilter: Code[20]; VariantComponentCode: Code[10])
    begin
    end;
}
