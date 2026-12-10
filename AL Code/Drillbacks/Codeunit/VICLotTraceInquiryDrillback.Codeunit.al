codeunit 50489 "VIC Lot Trce Inquiry Drillback"
{
    trigger OnRun()
    var
        DrillbackMgt: Codeunit "VIC Drillback Management";
    begin
        DrillbackMgt.OpenDrillback(8);
    end;
}