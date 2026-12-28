let
    Source = Excel.Workbook(File.Contents("C:\Users\HP\Desktop\Makola_Mart_Dirty_Data_PowerBI_.xlsx"), null, true),
    Product_List_Sheet = Source{[Item="Product_List",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Product_List_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Product Code", type text}, {"Product Name", type text}, {"Category", type text}, {"Supplier", type text}, {"Cost Price (GH₵)", Int64.Type}, {"Selling Price (GH₵)", Int64.Type}}),
    #"Trimmed Text" = Table.TransformColumns(#"Changed Type",{{"Product Code", Text.Trim, type text}}),
    #"Uppercased Text" = Table.TransformColumns(#"Trimmed Text",{{"Product Code", Text.Upper, type text}}),
    #"Removed Duplicates" = Table.Distinct(#"Uppercased Text", {"Product Code"}),
    #"Changed Type1" = Table.TransformColumnTypes(#"Removed Duplicates",{{"Cost Price (GH₵)", type number}, {"Selling Price (GH₵)", type number}})
in
    #"Changed Type1"
