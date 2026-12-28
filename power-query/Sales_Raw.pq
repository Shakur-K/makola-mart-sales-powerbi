let
    Source = Excel.Workbook(File.Contents("C:\Users\HP\Desktop\Makola_Mart_Dirty_Data_PowerBI_.xlsx"), null, true),
    Sales_Raw_Sheet = Source{[Item="Sales_Raw",Kind="Sheet"]}[Data],
    #"Removed Top Rows" = Table.Skip(Sales_Raw_Sheet,3),
    #"Promoted Headers" = Table.PromoteHeaders(#"Removed Top Rows", [PromoteAllScalars=true]),
    #"Removed Blank Rows" = Table.SelectRows(#"Promoted Headers", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null}))),
    #"Filtered Rows" = Table.SelectRows(#"Removed Blank Rows", each ([Order ID] <> "TOTAL")),
    #"Removed Duplicates" = Table.Distinct(#"Filtered Rows")
in
    #"Removed Duplicates"
