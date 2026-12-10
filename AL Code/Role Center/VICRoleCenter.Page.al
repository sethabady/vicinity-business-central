page 50422 VICRoleCenter
{
    PageType = RoleCenter;
    Caption = 'Vicinity';

    layout
    {
        area(rolecenter)
        {
            part(Control51; "Headline RC Whse. Basic")
            {
                ApplicationArea = All;
            }
            part(Control1906245608; "Whse Ship & Receive Activities")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(Sections)
        {
            group(ProductionControl)
            {
                Caption = 'Production Control';
                Action(BatchEntry)
                {
                    ApplicationArea = All;
                    Caption = 'Batch Entry';
                    RunObject = codeunit "VIC Batch Entry Drillback";
                }
                Action(CreateBatches)
                {
                    ApplicationArea = All;
                    Caption = 'Create Batches';
                    RunObject = codeunit "VIC Create Batches Drillback";
                }
                Action(EndItemCompletions)
                {
                    ApplicationArea = All;
                    Caption = 'End-Item Completions';
                    RunObject = page VICBatchList;
                }
            }
            group(ProductionPlanning)
            {
                Caption = 'Production Planning';
                Action(ProductionSchedule)
                {
                    ApplicationArea = All;
                    Caption = 'Production Schedule';
                    RunObject = codeunit "VIC Prod Schedule Drillback";
                }
                Action(ProductionCalendar)
                {
                    ApplicationArea = All;
                    Caption = 'Production Calendar';
                    RunObject = codeunit "VIC Prod Calendar Drillback";
                }
                Action(PlanningWorkbench)
                {
                    ApplicationArea = All;
                    Caption = 'Planning Workbench';
                    RunObject = codeunit "VIC Plan Workbench Drillback";
                }
            }
            group(Quality)
            {
                Caption = 'Quality';
                Action(QualitySampleEntry)
                {
                    ApplicationArea = All;
                    Caption = 'Quality Sample Entry';
                    RunObject = codeunit "VIC Quality Sample Drillback";
                }
                Action(BatchQualityInquiry)
                {
                    ApplicationArea = All;
                    Caption = 'Batch Quality Inquiry';
                    RunObject = codeunit "VIC Batch Quality Drillback";
                }
            }
            group(Inquiry)
            {
                Action(LotTraceInquiry)
                {
                    ApplicationArea = All;                 
                    Caption = 'Lot Trace';
                    RunObject = codeunit "VIC Lot Trce Inquiry Drillback";
                }
                Action(VicinityView)
                {
                    ApplicationArea = All;
                    Caption = 'VicinityView';
                    RunObject = codeunit "VIC VicinityView Drillback";
                }
            }
        }

        area(Creation)
        {
            Action(ConvertPlannedOrdersToBatches)
            {
                ApplicationArea = All;
                Caption = 'Create Batches';
                RunObject = codeunit "VIC Create Batches Drillback";
            }
        }
    }
}

profile VICINITY
{
    ProfileDescription = 'Vicinity Profile';
    RoleCenter = VICRoleCenter;
    Caption = 'Vicinity';
}
