table 50028 "Prod. Order Feasibility PTE"
{
    Caption = 'Prod. Order Feasibility';
    DataCaptionFields = "Prod. Order No.";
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
        field(11; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the item no. to be produced through the production order.';
        }
        field(12; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."),
                                                       Code = field("Variant Code"));
            ToolTip = 'Specifies the variant code for production order item.';
        }
        field(20; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the location code to which you want to post the finished product from this production order.';
        }
        field(47; "Due Date"; Date)
        {
            Caption = 'Due Date';
            ToolTip = 'Specifies the due date of the production order.';
        }
        field(48; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the starting date of the production order.';
        }
        field(49; "Starting Time"; Time)
        {
            Caption = 'Starting Time';
            ToolTip = 'Specifies the starting time of the production order.';
        }
        field(50; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            ToolTip = 'Specifies the ending date of the production order.';
        }
        field(51; "Ending Time"; Time)
        {
            Caption = 'Ending Time';
            ToolTip = 'Specifies the ending time of the production order.';
        }
        field(74; "Qty. Rounding Precision (Base)"; Decimal)
        {
            Caption = 'Qty. Rounding Precision (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the rounding precision of the base unit of measure of the item, used to round down the feasible quantities. It is 0 (no rounding) on the lines with the Pending Consumption Only field selected.';
        }
        field(80; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Item Unit of Measure".Code where("Item No." = field("Item No."));
            ToolTip = 'Specifies the unit of measure of the production order line. The quantities of the page are not expressed in this unit, but in the base unit of measure of the item.';
        }
        field(1000; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            Editable = false;
            ToolTip = 'Specifies the item description.';
        }
        field(1005; "Base Unit of Measure"; Code[10])
        {
            Caption = 'Base Unit of Measure';
            Editable = false;
            TableRelation = "Unit of Measure";
            ToolTip = 'Specifies the base unit of measure of the item. The quantities with (Base) in the name are expressed in this unit.';
            ValidateTableRelation = false;
        }
        field(1010; "Planning Group"; Code[10])
        {
            Caption = 'Planning Group';
            TableRelation = "Planning Groups FLE";
        }
        field(1030; Subcontractor; Code[10])
        {
            Caption = 'Subcontractor';
            TableRelation = "Work Center"."No." where("Subcontractor No." = filter(<> ''));
        }
        field(1040; "Subcontractor Name"; Text[50])
        {
            Caption = 'Subcontractor Name';
        }
        field(1050; "Subcontracting Location Code"; Code[10])
        {
            Caption = 'Subcontracting Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the subcontracting location of the vendor linked to the subcontractor work center. If the operation is external and this field is blank, the vendor has no subcontracting location: the external inventory of the components is not calculated and no feasible quantity with transfer is proposed.';
        }
        field(1990; "Feasibility Line No."; Integer)
        {
            Caption = 'Feasibility Line No.';
            Editable = false;
            ToolTip = 'Specifies the internal line number. It is not the production order line number, which is in the Prod. Order Line No. field: it is the progressive number of the line in the feasibility calculation, unique for each line (a production order line is split into several lines, one for each routing operation).';
        }
        field(1991; "Operation Quantity (Base)"; Decimal)
        {
            Caption = 'Operation Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity to produce for the routing operation specified on the line. It is the quantity (base) of the production order line: the scrap is already included in the expected quantity of the components.';
        }
        field(1992; "Operation Finished Qty. (Base)"; Decimal)
        {
            Caption = 'Operation Finished Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the finished quantity for the routing operation specified on the line. If it is negative (more output reversed than posted), it is highlighted and it is considered as 0 in the feasibility calculation.';
        }
        field(1993; "Operation Rem. Qty. (Base)"; Decimal)
        {
            Caption = 'Operation Remaining Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the remaining quantity for the routing operation specified on the line. If the expected output has already been posted (the operation has produced the quantity of the production order line but is not finished, or the production order line has posted all its output but the production order is not finished) and the components still have a quantity to consume, it is the quantity equivalent to the material still to be consumed and the Pending Consumption Only field is selected. In this case the quantity is not rounded and can have decimals, because it is calculated from the remaining quantity of the components. A negative finished quantity is considered as 0, so the remaining quantity never exceeds the operation quantity.';
        }
        field(1998; "Operation No."; Code[10])
        {
            Caption = 'Operation No.';
            Editable = false;
            ToolTip = 'Specifies the routing operation whose components are shown on the line. If blank, the line contains the components without a routing link code: they are not linked to an operation, they are consumed at production order level (at release if forward flushed, when the order is finished if backward flushed, or manually) and always from the internal location. The quantities of this line are those of the production order line.';
        }
        field(1999; "Standard Task Code"; Code[10])
        {
            Caption = 'Standard Task Code';
            TableRelation = "Standard Task";
            ToolTip = 'Specifies the standard task.';
        }
        field(2000; "Ext. Feasible Quantity (Base)"; Decimal)
        {
            Caption = 'Ext. Feasible Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of the item that can be produced externally now in the production order, based on the external inventory of the components physically at the subcontractor (material in transfer orders not yet received is not included). It is rounded down to the rounding precision of the base unit of measure of the item, except on the lines with the Pending Consumption Only field selected.';
        }
        field(2001; "Int. Feasible Quantity (Base)"; Decimal)
        {
            Caption = 'Int. Feasible Quantity (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of the item that can be produced internally in the production order, based on the internal inventory of the components. It is rounded down to the rounding precision of the base unit of measure of the item, except on the lines with the Pending Consumption Only field selected.';
        }
        field(2003; "Incoming Feasible Qty. (Base)"; Decimal)
        {
            Caption = 'Incoming Feasible Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            ToolTip = 'Specifies the additional quantity of the item that can be produced externally when the material in transfer orders to the subcontractor (to be shipped or in transit) is received. It is included in the Feasible Quantity With Transfer.';
        }
        field(2004; "TS Feasible Quantity (Base)"; Decimal)
        {
            Caption = 'Feasible Quantity With Transfer (Base)';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity that can be produced externally including the material in transfer orders to the subcontractor not yet received and the internal inventory to be transferred with a new transfer order. It is not calculated if the subcontractor has no subcontracting location.';
        }
        field(2010; "Order Status"; Code[1])
        {
            Caption = 'Order Status';
            ToolTip = 'Specifies the status of the production order.';
        }
        field(2020; "Full Feasible Externally"; Boolean)
        {
            Caption = 'Full Feasible Externally';
            ToolTip = 'Specifies whether the production order can be fully produced externally now, with the component inventory physically at the subcontractor.';
        }
        field(2030; "Full Feasible"; Boolean)
        {
            Caption = 'Full Feasible';
            ToolTip = 'Specifies whether the production order can be fully produced.';
        }
        field(2031; "Full Feasible Transfer"; Boolean)
        {
            Caption = 'Full Feasible with Transfer';
            ToolTip = 'Specifies whether the production order can be fully produced externally with the material in transfer orders not yet received and, if needed, with a new transfer order of internal inventory.';
        }
        field(2032; "Waiting for Transfers"; Boolean)
        {
            Caption = 'Waiting for Transfers';
            Editable = false;
            ToolTip = 'Specifies that at least one component of the line is covered by material in transfer orders to the subcontractor not yet received (to be shipped or in transit): the line is waiting for the transfer. When the material is received, it becomes external inventory and the field is cleared at the next calculation.';
        }
        field(2040; "Partially Feasible"; Boolean)
        {
            Caption = 'Partially Feasible';
            ToolTip = 'Specifies whether the production order can be produced only partially.';
        }
        field(2050; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            ToolTip = 'Specifies the customer no. for whom the production order was created. If the field is blank, the order was not created for a sales order.';

            trigger OnValidate()
            var
                L_RCustomer: Record Customer;
            begin
                if L_RCustomer.Get(Rec."Customer No.") then
                    Rec."Customer Name" := L_RCustomer.Name;
            end;
        }
        field(2051; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            ToolTip = 'Specifies the customer name for whom the production order was created. If the field is blank, the order was not created for a sales order.';
        }
        field(2060; "Calculation Sequence"; Integer)
        {
            Caption = 'Calculation Sequence';
            Editable = false;
            ToolTip = 'Specifies the order in which the line was processed in the feasibility calculation. Lines with a lower value reserve the component inventory first.';
        }
        field(2070; "Component Filter Match"; Boolean)
        {
            Caption = 'Component Filter Match';
            Editable = false;
            ToolTip = 'Specifies whether the line has, among its components, the component set in the page filter with a remaining quantity still to be consumed.';
        }
        field(2080; "Pending Consumption Only"; Boolean)
        {
            Caption = 'Pending Consumption Only';
            Editable = false;
            ToolTip = 'Specifies that the expected output has already been posted, but some components still have a quantity to consume, for example manual consumptions not yet posted or components without routing link code with backward flushing, which are consumed when the production order is finished. The line shows whether the inventory is enough for these consumptions and reserves it, so that it is not proposed to the next production orders. The remaining quantity of the line is the quantity equivalent to the material still to be consumed.';
        }
    }

    keys
    {
        key(Key1; "Feasibility Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Order Status", "Due Date", "Prod. Order No.", "Feasibility Line No.")
        {
        }
    }

    fieldgroups
    {
    }

    ///<summary>Copia nella riga i dati della riga dell'ordine di produzione.</summary>
    procedure CopyFromProdOrderLine(P_RProdOrderLine: Record "Prod. Order Line")
    begin
        //Copia campo per campo e non con TransferFields, per non dipendere dai numeri di campo delle estensioni della "Prod. Order Line"
        Rec.Status := P_RProdOrderLine.Status;
        Rec."Prod. Order No." := P_RProdOrderLine."Prod. Order No.";
        Rec."Prod. Order Line No." := P_RProdOrderLine."Line No.";
        Rec."Item No." := P_RProdOrderLine."Item No.";
        Rec."Variant Code" := P_RProdOrderLine."Variant Code";
        Rec."Location Code" := P_RProdOrderLine."Location Code";
        Rec."Due Date" := P_RProdOrderLine."Due Date";
        Rec."Starting Date" := P_RProdOrderLine."Starting Date";
        Rec."Starting Time" := P_RProdOrderLine."Starting Time";
        Rec."Ending Date" := P_RProdOrderLine."Ending Date";
        Rec."Ending Time" := P_RProdOrderLine."Ending Time";
        Rec."Qty. Rounding Precision (Base)" := P_RProdOrderLine."Qty. Rounding Precision (Base)";
        Rec."Unit of Measure Code" := P_RProdOrderLine."Unit of Measure Code";
        OnAfterCopyFromProdOrderLine(Rec, P_RProdOrderLine);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCopyFromProdOrderLine(var V_RTempProdOrderFeasibility: Record "Prod. Order Feasibility PTE" temporary; P_RProdOrderLine: Record "Prod. Order Line")
    begin
    end;
}
