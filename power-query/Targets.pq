let
    Source = Excel.Workbook(File.Contents("C:\Users\HP\Desktop\Makola_Mart_Dirty_Data_PowerBI_.xlsx"), null, true),
    Monthly_Targets_Sheet = Source{[Item="Monthly_Targets",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Monthly_Targets_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Region", type text}, {"Jan", Int64.Type}, {"Feb", Int64.Type}, {"Mar", Int64.Type}, {"Apr", Int64.Type}, {"May", Int64.Type}, {"Jun", Int64.Type}, {"Jul", Int64.Type}, {"Aug", Int64.Type}, {"Sep", Int64.Type}, {"Oct", Int64.Type}, {"Nov", Int64.Type}, {"Dec", Int64.Type}, {"Annual Total", Int64.Type}}),
    #"Trimmed Text" = Table.TransformColumns(#"Changed Type",{{"Region", Text.Trim, type text}}),
    #"Replaced Value" = Table.ReplaceValue(#"Trimmed Text","G. Accra","Greater Accra",Replacer.ReplaceValue,{"Region"}),
    #"Replaced Value1" = Table.ReplaceValue(#"Replaced Value","Ashanti Region","Ashanti",Replacer.ReplaceValue,{"Region"}),
    #"Replaced Value2" = Table.ReplaceValue(#"Replaced Value1","WR","Western",Replacer.ReplaceValue,{"Region"}),
    #"Replaced Value3" = Table.ReplaceValue(#"Replaced Value2","Central Region","Central",Replacer.ReplaceValue,{"Region"}),
    #"Replaced Value4" = Table.ReplaceValue(#"Replaced Value3","eastern","Eastern",Replacer.ReplaceValue,{"Region"}),
    #"Removed Columns" = Table.RemoveColumns(#"Replaced Value4",{"Annual Total"}),
    #"Unpivoted Other Columns" = Table.UnpivotOtherColumns(#"Removed Columns", {"Region"}, "Attribute", "Value"),
    #"Renamed Columns" = Table.RenameColumns(#"Unpivoted Other Columns",{{"Attribute", "Month"}, {"Value", "Target"}}),
    #"Added Custom" = Table.AddColumn(#"Renamed Columns", "Month Start", each Date.FromText("1 " & [Month] & " 2025", [Culture = "en-GB"])),
    #"Changed Type1" = Table.TransformColumnTypes(#"Added Custom",{{"Target", type number}, {"Month Start", type date}})
in
    #"Changed Type1"
