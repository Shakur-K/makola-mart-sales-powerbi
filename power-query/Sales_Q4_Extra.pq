let
    Source = Excel.Workbook(File.Contents("C:\Users\HP\Desktop\Makola_Mart_Dirty_Data_PowerBI_.xlsx"), null, true),
    Sales_Q4_Extra_Sheet = Source{[Item="Sales_Q4_Extra",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Sales_Q4_Extra_Sheet, [PromoteAllScalars=true]),
    #"Renamed Columns" = Table.RenameColumns(#"Promoted Headers",{{"Qty", "Quantity"}})
in
    #"Renamed Columns"
