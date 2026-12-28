let
    Source = Excel.Workbook(File.Contents("C:\Users\HP\Desktop\Makola_Mart_Dirty_Data_PowerBI_.xlsx"), null, true),
    Branch_Profile_Sheet = Source{[Item="Branch_Profile",Kind="Sheet"]}[Data],
    #"Transposed Table" = Table.Transpose(Branch_Profile_Sheet),
    #"Promoted Headers" = Table.PromoteHeaders(#"Transposed Table", [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Branch", type text}, {"Branch Code", type text}, {"City", type text}, {"Region", type text}, {"Branch Manager", type text}, {"Opening Year", Int64.Type}, {"Floor Area (sq m)", Int64.Type}, {"Staff Count", Int64.Type}}),
    #"Trimmed Text" = Table.TransformColumns(#"Changed Type",{{"Branch Manager", Text.Trim, type text}}),
    #"Changed Type1" = Table.TransformColumnTypes(#"Trimmed Text",{{"Opening Year", Int64.Type}, {"Floor Area (sq m)", Int64.Type}, {"Staff Count", Int64.Type}})
in
    #"Changed Type1"
