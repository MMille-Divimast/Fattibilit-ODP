table 50029 "Prod. Order Feasibility 1 PTE"
{
    Caption = 'Prod. Order Feasibility 1';
    DataClassification = CustomerContent;
    TableType = Temporary;

    fields
    {
        field(1; Status; Enum "Production Order Status")
        {
            Caption = 'Status';
            ToolTip = 'Specifies the status of the production order.';
        }
        field(2; "Prod. Order No."; Code[20])
        {
            Caption = 'Prod. Order No.';
            TableRelation = "Production Order"."No." where(Status = field(Status));
            ToolTip = 'Specifies the number of the production order.';
        }
        field(3; "Prod. Order Line No."; Integer)
        {
            Caption = 'Prod. Order Line No.';
            Editable = false;
            TableRelation = "Prod. Order Line"."Line No." where(Status = field(Status),
                                                                 "Prod. Order No." = field("Prod. Order No."));
            ToolTip = 'Specifies the line number of the production order.';
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the line number of the component.';
        }
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the number of the item that is a component in the production order component list.';
        }
        field(13; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the unit of measure of the production order component line. The Quantity, Expected Quantity and Remaining Quantity fields are expressed in this unit, the quantities with (Base) in the name are expressed in the base unit of measure of the component.';
        }
        field(14; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity of the component required to produce the item in the production order, in the unit of measure of the production order component line.';
        }
        field(19; "Routing Link Code"; Code[10])
        {
            Caption = 'Routing Link Code';
            TableRelation = "Routing Link";
            ToolTip = 'Specifies the routing link code when you calculate the production order.';
        }
        field(21; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the variant of the item on the line.';
        }
        field(23; "Qty. Rounding Precision (Base)"; Decimal)
        {
            Caption = 'Qty. Rounding Precision (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the rounding precision of the base unit of measure of the component, used to round up the component quantity needed for the feasible quantity.';
        }
        field(25; "Expected Quantity"; Decimal)
        {
            Caption = 'Expected Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity of the component expected to be consumed during the production of the quantity on this line, in the unit of measure of the production order component line.';
        }
        field(26; "Remaining Quantity"; Decimal)
        {
            Caption = 'Remaining Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity of the component still to be consumed, in the unit of measure of the production order component line.';
        }
        field(30; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the location where the component is stored.';
        }
        field(44; "Calculation Formula"; Enum "Quantity Calculation Formula")
        {
            Caption = 'Calculation Formula';
            Editable = false;
            ToolTip = 'Specifies how the quantity of the component is calculated. If it is Fixed Quantity, the quantity does not depend on the quantity to produce and is consumed entirely with the first output: the operation is feasible only if the whole remaining quantity of the component is available, otherwise nothing can be produced.';
        }
        field(45; "Quantity per"; Decimal)
        {
            Caption = 'Quantity per';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how many units of the component are required to produce the parent item.';
        }
        field(60; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies how many of the base unit of measure are contained in one unit of the item.';
        }
        field(61; "Remaining Qty. (Base)"; Decimal)
        {
            Caption = 'Remaining Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the difference between the finished and planned quantities, or zero if the finished quantity is greater than the remaining quantity.';
        }
        field(62; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of the component required to produce the item in the production order.';
        }
        field(73; "Expected Qty. (Base)"; Decimal)
        {
            Caption = 'Expected Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity of the component expected to be consumed during the production of the quantity on this line.';
        }
        field(1000; "Component Description"; Text[100])
        {
            Caption = 'Component Description';
            Editable = false;
            ToolTip = 'Specifies a description of the item on the line.';
        }
        field(1020; "Planning Group"; Code[10])
        {
            Caption = 'Planning Group';
            TableRelation = "Planning Groups FLE".Code;
        }
        field(1025; "External Location"; Code[10])
        {
            Caption = 'External Location';
            Editable = false;
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the external location where the component inventory is available at the subcontractor. It is the subcontracting location of the vendor linked to the subcontractor work center. If the operation is external and this field is blank, the vendor has no subcontracting location: the external inventory is not calculated and no transfer can be proposed.';
        }
        field(1030; "External Inventory"; Decimal)
        {
            Caption = 'External Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the physical inventory of the component at the subcontracting location. It does not include the quantities in transfer orders not yet received (see Qty. in Transfer Order and Qty. in Transit). It is calculated only for external operations whose subcontractor has a subcontracting location.';
        }
        field(1035; "Internal Location"; Code[10])
        {
            Caption = 'Internal Location';
            Editable = false;
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the internal location where the component inventory is available. It is the location of the component, if it is an internal location (not a subcontracting, third party, excluded from MRP or in-transit location); otherwise it is the location of the production order line. If it is blank, neither the component nor the production order line has a location and the internal inventory is the inventory posted without a location.';
        }
        field(1040; "Internal Inventory"; Decimal)
        {
            Caption = 'Internal Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the physical inventory of the component at the internal location.';
        }
        field(1045; "Internal Inventory Other Loc."; Decimal)
        {
            Caption = 'Internal Inventory Other Loc.';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the internal inventory of the component available in other internal locations than the one specified on the line.';
        }
        field(1050; "Qty. in Transfer Order"; Decimal)
        {
            Caption = 'Qty. in Transfer Order';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of the component still to be shipped in the transfer orders to the subcontracting location, from any location. It is still physically at the location of departure: it is not external inventory, but it can cover the component as Reserved from Transfers.';
        }
        field(1055; "Qty. in Transit"; Decimal)
        {
            Caption = 'Qty. in Transit';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity of the component shipped and not yet received in the transfer orders to the subcontracting location, from any location. It is not available yet at the subcontractor: it is not external inventory, but it can cover the component as Reserved from Transfers.';
        }
        field(1060; "Global Inventory"; Decimal)
        {
            Caption = 'Global Inventory';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the inventory of the component that can be used now: the physical internal inventory of the internal location plus the physical external inventory of the subcontractor of the operation. It does not include the quantities in transfer orders and in transit.';
        }
        field(1065; "Expected Inbound Qty. (Base)"; Decimal)
        {
            Caption = 'Expected Inbound Quantity (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the expected inbound quantity for the component in the internal location. Includes the outstanding quantity of purchase orders, firm planned and released production orders, and assembly orders for the component. Simulated and planned production orders are not included.';
        }
        field(1070; "Ext. Reserved Quantity (Base)"; Decimal)
        {
            Caption = 'Ext. Reserved Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how much external inventory of the component, physically at the subcontracting location, is reserved to the production order. Material in transfer orders not yet received is not included (see Reserved from Transfers). The material still to be shipped in transfer orders from the subcontractor, to any destination, is not reserved even if it is still physically there, because it is already destined to another location (see the Outbound Transfers from Subcontractor action).';
        }
        field(1072; "Reserved from Transfers (Base)"; Decimal)
        {
            Caption = 'Reserved from Transfers (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity of the component covered by material in transfer orders to the subcontractor not yet received (Qty. in Transfer Order and Qty. in Transit). It is reserved after the external inventory and before the internal inventory, in the order of the feasibility calculation, so the same material is not proposed again for a transfer. It is not linked to a specific transfer order.';
        }
        field(1075; "Int. Reserved Quantity (Base)"; Decimal)
        {
            Caption = 'Int. Reserved Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how much internal inventory of the component is reserved to the production order. For external operations it is the quantity not covered by the external inventory and by the material in transfer orders, so it has to be transferred to the subcontractor. The material still to be shipped in transfer orders from the internal location, to any destination, is not reserved even if it is still physically there, because it is already destined to another location (see the Outbound Transfers from Internal Location action).';
        }
        field(1080; "Ext. Qty. Already Used (Base)"; Decimal)
        {
            Caption = 'Ext. Quantity Already Used (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how much external inventory of the component, at the subcontracting location of the line, is already reserved by the production order lines processed before this line in the feasibility calculation (lower Calculation Sequence), including the previous lines of the same component in the same production order line. The drill-down shows the component lines that reserve the inventory: the quantities shown are those of the production orders, not the reserved quantities, so their total can differ from this field.';
        }
        field(1085; "Int. Qty. Already Used (Base)"; Decimal)
        {
            Caption = 'Int. Quantity Already Used (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies how much internal inventory of the component, at the internal location of the line, is already reserved by the production order lines processed before this line in the feasibility calculation (lower Calculation Sequence), including the previous lines of the same component in the same production order line. The drill-down shows the component lines that reserve the inventory: the quantities shown are those of the production orders, not the reserved quantities, so their total can differ from this field.';
        }
        field(1086; "Base Unit of Measure"; Code[10])
        {
            Caption = 'Base Unit of Measure';
            Editable = false;
            TableRelation = "Unit of Measure";
            ToolTip = 'Specifies the base unit of measure of the component. The quantities with (Base) in the name, the inventories and the reserved quantities are expressed in this unit.';
            ValidateTableRelation = false;
        }
        field(1090; "Total Ext. Rem. Qty. (Base)"; Decimal)
        {
            Caption = 'Total External Remaining Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the quantity of the component still to be consumed (remaining quantity) in all released production orders at the subcontracting location of the subcontractor on the line, that is the demand already certain on the subcontractor inventory. Firm planned production orders are not included, even if they are included in the feasibility calculation. It is not calculated if the subcontractor has no subcontracting location. The field is for information only and is not used in the feasibility calculation.';
        }
        field(1091; "Qty. on Int. Component Lines"; Decimal)
        {
            BlankZero = true;
            Caption = 'Qty. on Int. Component Lines';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of the component still to be consumed (remaining quantity) in all released production orders at the internal location of the line, that is the demand already certain on the internal inventory. Firm planned production orders are not included, even if they are included in the feasibility calculation. The field is for information only and is not used in the feasibility calculation.';
        }
        field(1095; "Partially Feasible"; Boolean)
        {
            Caption = 'Partially Feasible';
            Editable = false;
            ToolTip = 'Specifies whether the component is only partially covered: the external, internal and transfer order reserved quantities together are less than the remaining quantity. With Limit Reservation by Min. Comp. Avail. enabled, the field refers to the quantities that could be reserved before the limitation, so it shows the components that limit the production order line.';
        }
        field(1096; "Not Feasible"; Boolean)
        {
            Caption = 'Not Feasible';
            Editable = false;
            ToolTip = 'Specifies whether the component is not covered: nothing is reserved from the external inventory, the internal inventory or the material in transfer orders (for components with fixed quantity, the reserved quantities do not cover the whole remaining quantity). With Limit Reservation by Min. Comp. Avail. enabled, the field refers to the quantities that could be reserved before the limitation, so it shows the components that limit the production order line.';
        }
        field(1100; "Calculation Sequence"; Integer)
        {
            Caption = 'Calculation Sequence';
            Editable = false;
            ToolTip = 'Specifies the order in which the production order line of the component was processed in the feasibility calculation. Lines with a lower value reserve the component inventory first.';
        }
        field(1110; "Feasibility Line No."; Integer)
        {
            Caption = 'Feasibility Line No.';
            Editable = false;
            ToolTip = 'Specifies the internal line number of the line to which the component belongs. It is not the production order line number, which is in the Prod. Order Line No. field.';
        }
    }

    keys
    {
        key(Key1; "Feasibility Line No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Variant Code")
        {
        }
        key(Key3; Status, "Prod. Order No.", "Feasibility Line No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    ///<summary>Copia nella riga i dati della riga componente dell'ordine di produzione.</summary>
    procedure CopyFromProdOrderComponent(P_RProdOrderComponent: Record "Prod. Order Component")
    begin
        //Copia campo per campo e non con TransferFields, per non dipendere dai numeri di campo delle estensioni della "Prod. Order Component"
        Rec.Status := P_RProdOrderComponent.Status;
        Rec."Prod. Order No." := P_RProdOrderComponent."Prod. Order No.";
        Rec."Prod. Order Line No." := P_RProdOrderComponent."Prod. Order Line No.";
        Rec."Line No." := P_RProdOrderComponent."Line No.";
        Rec."Item No." := P_RProdOrderComponent."Item No.";
        Rec."Variant Code" := P_RProdOrderComponent."Variant Code";
        Rec."Location Code" := P_RProdOrderComponent."Location Code";
        Rec."Routing Link Code" := P_RProdOrderComponent."Routing Link Code";
        Rec."Calculation Formula" := P_RProdOrderComponent."Calculation Formula";
        Rec."Quantity per" := P_RProdOrderComponent."Quantity per";
        Rec."Unit of Measure Code" := P_RProdOrderComponent."Unit of Measure Code";
        Rec."Qty. per Unit of Measure" := P_RProdOrderComponent."Qty. per Unit of Measure";
        Rec."Qty. Rounding Precision (Base)" := P_RProdOrderComponent."Qty. Rounding Precision (Base)";
        Rec.Quantity := P_RProdOrderComponent.Quantity;
        Rec."Quantity (Base)" := P_RProdOrderComponent."Quantity (Base)";
        Rec."Expected Quantity" := P_RProdOrderComponent."Expected Quantity";
        Rec."Expected Qty. (Base)" := P_RProdOrderComponent."Expected Qty. (Base)";
        Rec."Remaining Quantity" := P_RProdOrderComponent."Remaining Quantity";
        Rec."Remaining Qty. (Base)" := P_RProdOrderComponent."Remaining Qty. (Base)";
        OnAfterCopyFromProdOrderComponent(Rec, P_RProdOrderComponent);
    end;

    procedure FilterComponentByProdOrder(P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary)
    begin
        FilterComponentByProdOrder(P_RTempProdOrderFeasibility, Rec);
    end;

    procedure FilterComponentByProdOrder(P_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE")
    begin
        V_RTempProdOrderFeasibility1.SetRange(Status, P_RTempProdOrderFeasibility.Status);
        V_RTempProdOrderFeasibility1.SetRange("Prod. Order No.", P_RTempProdOrderFeasibility."Prod. Order No.");
        V_RTempProdOrderFeasibility1.SetRange("Feasibility Line No.", P_RTempProdOrderFeasibility."Feasibility Line No.");
    end;

    ///<summary>Restituisce il filtro degli ordini di produzione elaborati prima della riga corrente che hanno riservato giacenza del suo componente.</summary>
    procedure GetPrevProdOrdersReservingInventoryFilter(P_InventoryType: Option Internal,External): Text
    var
        L_LocationCode: Code[10];
    begin
        case P_InventoryType of
            P_InventoryType::Internal:
                L_LocationCode := Rec."Internal Location";
            P_InventoryType::External:
                L_LocationCode := Rec."External Location";
        end;
        //Con il "Line No." vengono considerati anche i componenti uguali della stessa riga elaborati prima
        exit(F_GetPrevProdOrdersReservingInventoryFilter(Rec."Item No.", Rec."Variant Code", L_LocationCode, P_InventoryType, Rec."Calculation Sequence", Rec."Line No."));
    end;

    ///<summary>Restituisce il filtro degli ordini di produzione elaborati prima della sequenza indicata che hanno riservato giacenza del componente nell'ubicazione indicata.</summary>
    procedure GetPrevProdOrdersReservingInventoryFilter(P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_LocationCode: Code[10]; P_InventoryType: Option Internal,External; P_CalculationSequence: Integer): Text
    begin
        //Con "Line No." = 0 vengono considerate solo le sequenze minori
        exit(F_GetPrevProdOrdersReservingInventoryFilter(P_ItemNo, P_VariantCode, P_LocationCode, P_InventoryType, P_CalculationSequence, 0));
    end;

    local procedure F_GetPrevProdOrdersReservingInventoryFilter(P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_LocationCode: Code[10]; P_InventoryType: Option Internal,External; P_CalculationSequence: Integer; P_LineNo: Integer): Text
    var
        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
        L_ProdOrderNoList: List of [Code[20]];
        L_ProdOrderNoFilter: Text;
    begin
        //Senza ubicazione del terzista non c'è giacenza esterna; per l'interna l'ubicazione vuota è valida
        if (P_InventoryType = P_InventoryType::External) and (P_LocationCode = '') then
            exit('');

        F_FilterPrevRowsReservingInventory(L_RTempProdOrderFeasibility1, P_ItemNo, P_VariantCode, P_LocationCode, P_InventoryType, P_CalculationSequence);
        if L_RTempProdOrderFeasibility1.FindSet() then
            repeat
                if F_IsProcessedBefore(L_RTempProdOrderFeasibility1, P_CalculationSequence, P_LineNo) and
                   not L_ProdOrderNoList.Contains(L_RTempProdOrderFeasibility1."Prod. Order No.")
                then begin
                    L_ProdOrderNoList.Add(L_RTempProdOrderFeasibility1."Prod. Order No.");
                    if L_ProdOrderNoFilter = '' then
                        L_ProdOrderNoFilter := L_RTempProdOrderFeasibility1."Prod. Order No."
                    else
                        L_ProdOrderNoFilter += '|' + L_RTempProdOrderFeasibility1."Prod. Order No.";
                end;
            until L_RTempProdOrderFeasibility1.Next() = 0;
        exit(L_ProdOrderNoFilter);
    end;

    ///<summary>Marca le righe "Prod. Order Component" elaborate prima della riga corrente che hanno riservato giacenza del suo componente. Restituisce false se non ne marca nessuna.</summary>
    procedure MarkPrevProdOrderComponentsReservingInventory(P_InventoryType: Option Internal,External; var V_RProdOrderComponent: Record "Prod. Order Component"): Boolean
    var
        L_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary;
        L_Marked: Boolean;
        L_LocationCode: Code[10];
    begin
        case P_InventoryType of
            P_InventoryType::Internal:
                L_LocationCode := Rec."Internal Location";
            P_InventoryType::External:
                L_LocationCode := Rec."External Location";
        end;
        //Senza ubicazione del terzista non c'è giacenza esterna; per l'interna l'ubicazione vuota è valida
        if (P_InventoryType = P_InventoryType::External) and (L_LocationCode = '') then
            exit(false);

        F_FilterPrevRowsReservingInventory(L_RTempProdOrderFeasibility1, Rec."Item No.", Rec."Variant Code", L_LocationCode, P_InventoryType, Rec."Calculation Sequence");
        if L_RTempProdOrderFeasibility1.FindSet() then
            repeat
                //Uso la riga ODP reale ("Prod. Order Line No."); le righe componente eliminate nel frattempo vengono ignorate
                if F_IsProcessedBefore(L_RTempProdOrderFeasibility1, Rec."Calculation Sequence", Rec."Line No.") then
                    if V_RProdOrderComponent.Get(L_RTempProdOrderFeasibility1.Status, L_RTempProdOrderFeasibility1."Prod. Order No.",
                                                 L_RTempProdOrderFeasibility1."Prod. Order Line No.", L_RTempProdOrderFeasibility1."Line No.") then begin
                        V_RProdOrderComponent.Mark(true);
                        L_Marked := true;
                    end;
            until L_RTempProdOrderFeasibility1.Next() = 0;
        exit(L_Marked);
    end;

    ///<summary>Specifica se la riga è stata elaborata nel calcolo prima della riga con la sequenza e il "Line No." indicati.</summary>
    local procedure F_IsProcessedBefore(P_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_CalculationSequence: Integer; P_LineNo: Integer): Boolean
    begin
        if P_RTempProdOrderFeasibility1."Calculation Sequence" < P_CalculationSequence then
            exit(true);
        //A parità di sequenza i componenti vengono elaborati in ordine di "Line No."
        exit((P_RTempProdOrderFeasibility1."Calculation Sequence" = P_CalculationSequence) and (P_RTempProdOrderFeasibility1."Line No." < P_LineNo));
    end;

    ///<summary>Filtra, su una copia senza filtri della tabella, le righe fino alla sequenza indicata che hanno riservato giacenza del componente nell'ubicazione indicata.</summary>
    local procedure F_FilterPrevRowsReservingInventory(var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_ItemNo: Code[20]; P_VariantCode: Code[10]; P_LocationCode: Code[10]; P_InventoryType: Option Internal,External; P_CalculationSequence: Integer)
    begin
        V_RTempProdOrderFeasibility1.Copy(Rec, true);
        V_RTempProdOrderFeasibility1.Reset();
        V_RTempProdOrderFeasibility1.SetCurrentKey("Item No.", "Variant Code");
        V_RTempProdOrderFeasibility1.SetRange("Item No.", P_ItemNo);
        V_RTempProdOrderFeasibility1.SetRange("Variant Code", P_VariantCode);
        //Sequenza corrente compresa: a parità di sequenza le righe elaborate prima si individuano con F_IsProcessedBefore
        V_RTempProdOrderFeasibility1.SetFilter("Calculation Sequence", '<=%1', P_CalculationSequence);
        case P_InventoryType of
            P_InventoryType::Internal:
                begin
                    V_RTempProdOrderFeasibility1.SetRange("Internal Location", P_LocationCode);
                    V_RTempProdOrderFeasibility1.SetFilter("Int. Reserved Quantity (Base)", '>%1', 0);
                end;
            P_InventoryType::External:
                begin
                    V_RTempProdOrderFeasibility1.SetRange("External Location", P_LocationCode);
                    V_RTempProdOrderFeasibility1.SetFilter("Ext. Reserved Quantity (Base)", '>%1', 0);
                end;
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCopyFromProdOrderComponent(var V_RTempProdOrderFeasibility1: Record "Prod. Order Feasibility 1 PTE" temporary; P_RProdOrderComponent: Record "Prod. Order Component")
    begin
    end;
}
