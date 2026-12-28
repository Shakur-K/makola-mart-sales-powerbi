let
    Source = Table.Combine({Sales_Raw, Sales_Q4_Extra}),
    #"Standardised Order Date" = Table.TransformColumnTypes(Source, {{"Order Date", type date}}, "en-GB"),
    #"Trimmed Text" = Table.TransformColumns(#"Standardised Order Date",{{"Customer Name", Text.Trim, type text}}),
    #"Cleaned Text" = Table.TransformColumns(#"Trimmed Text",{{"Customer Name", Text.Clean, type text}}),
    #"Capitalized Each Word" = Table.TransformColumns(#"Cleaned Text",{{"Customer Name", Text.Proper, type text}}),
    #"Added Custom" = Table.AddColumn(#"Capitalized Each Word", "Gender Clean", each let g = Text.Upper(Text.Trim(Text.From([Gender] ?? "")))
in if Text.StartsWith(g, "M") then "Male"
   else if Text.StartsWith(g, "F") then "Female"
   else "Unknown"),
    #"Removed Columns" = Table.RemoveColumns(#"Added Custom",{"Gender"}),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Columns",{{"Gender Clean", "Gender"}}),
    #"Split Column by Delimiter" = Table.SplitColumn(#"Renamed Columns", "Product", Splitter.SplitTextByEachDelimiter({"-"}, QuoteStyle.Csv, false), {"Product.1", "Product.2"}),
    #"Changed Type" = Table.TransformColumnTypes(#"Split Column by Delimiter",{{"Product.1", type text}, {"Product.2", type text}}),
    #"Renamed Columns1" = Table.RenameColumns(#"Changed Type",{{"Product.1", "Product Code"}}),
    #"Trimmed Text1" = Table.TransformColumns(#"Renamed Columns1",{{"Product Code", Text.Trim, type text}}),
    #"Uppercased Text" = Table.TransformColumns(#"Trimmed Text1",{{"Product Code", Text.Upper, type text}}),
    #"Removed Columns1" = Table.RemoveColumns(#"Uppercased Text",{"Product.2"}),
    #"Split Column by Delimiter1" = Table.SplitColumn(#"Removed Columns1", "City - Branch", Splitter.SplitTextByEachDelimiter({"-"}, QuoteStyle.Csv, true), {"City - Branch.1", "City - Branch.2"}),
    #"Changed Type1" = Table.TransformColumnTypes(#"Split Column by Delimiter1",{{"City - Branch.1", type text}, {"City - Branch.2", type text}}),
    #"Renamed Columns2" = Table.RenameColumns(#"Changed Type1",{{"City - Branch.1", "City"}, {"City - Branch.2", "Branch"}}),
    #"Trimmed Text2" = Table.TransformColumns(#"Renamed Columns2",{{"City", Text.Trim, type text}, {"Branch", Text.Trim, type text}}),
    #"Merged Queries" = Table.NestedJoin(#"Trimmed Text2", {"Branch"}, Branches, {"Branch"}, "Branches", JoinKind.LeftOuter),
    #"Expanded Branches" = Table.ExpandTableColumn(#"Merged Queries", "Branches", {"Branch Code"}, {"Branch Code"}),
    #"Removed Columns2" = Table.RemoveColumns(#"Expanded Branches",{"Region", "City", "Branch"}),
    #"Added Custom1" = Table.AddColumn(#"Removed Columns2", "Unit Price Clean", each Number.From(Text.Select(Text.From([Unit Price]), {"0".."9", "."}))),
    #"Removed Columns3" = Table.RemoveColumns(#"Added Custom1",{"Unit Price"}),
    #"Renamed Columns3" = Table.RenameColumns(#"Removed Columns3",{{"Unit Price Clean", "Unit Price"}}),
    #"Changed Type2" = Table.TransformColumnTypes(#"Renamed Columns3",{{"Unit Price", type number}, {"Quantity", type any}}),
    #"Trimmed Text3" = Table.TransformColumns(Table.TransformColumnTypes(#"Changed Type2", {{"Quantity", type text}}, "en-US"),{{"Quantity", Text.Trim, type text}}),
    #"Replaced Value" = Table.ReplaceValue(#"Trimmed Text3","two","2",Replacer.ReplaceText,{"Quantity"}),
    #"Changed Type3" = Table.TransformColumnTypes(#"Replaced Value",{{"Quantity", Int64.Type}}),
    #"Trimmed Text4" = Table.TransformColumns(Table.TransformColumnTypes(#"Changed Type3", {{"Quantity", type text}}, "en-US"),{{"Quantity", Text.Trim, type text}}),
    #"Removed Errors" = Table.RemoveRowsWithErrors(#"Trimmed Text4", {"Quantity"}),
    #"Changed Type4" = Table.TransformColumnTypes(#"Removed Errors",{{"Quantity", Int64.Type}}),
    #"Filtered Rows" = Table.SelectRows(#"Changed Type4", each [Quantity] >= 1 and [Quantity] <= 100),
    #"Added Custom2" = Table.AddColumn(#"Filtered Rows", "Discount Clean", each let t = Text.Trim(Text.From([Discount] ?? "0")),
    n = if Text.EndsWith(t, "%")
        then Number.From(Text.Replace(t, "%", "")) / 100
        else Number.From(t)
in  if n >= 1 then n / 100 else n),
    #"Removed Columns4" = Table.RemoveColumns(#"Added Custom2",{"Discount"}),
    #"Renamed Columns4" = Table.RenameColumns(#"Removed Columns4",{{"Discount Clean", "Discount"}}),
    #"Changed Type5" = Table.TransformColumnTypes(#"Renamed Columns4",{{"Discount", Percentage.Type}}),
    #"Added Custom3" = Table.AddColumn(#"Changed Type5", "Sales Amount", each Number.Round([Unit Price] * [Quantity] * (1 - [Discount]), 2)),
    #"Changed Type6" = Table.TransformColumnTypes(#"Added Custom3",{{"Sales Amount", type number}}),
    #"Removed Columns5" = Table.RemoveColumns(#"Changed Type6",{"Total Amount"}),
    #"Added Custom4" = Table.AddColumn(#"Removed Columns5", "Payment Method Clean", each let m = Text.Lower(Text.Trim(Text.From([Payment Method] ?? "")))
in if m = "" then "Unknown"
   else if Text.Contains(m, "momo") or Text.Contains(m, "mobile") then "Mobile Money"
   else if Text.Contains(m, "cash") then "Cash"
   else if Text.Contains(m, "card") then "Card"
   else if Text.Contains(m, "transfer") then "Bank Transfer"
   else "Other"),
    #"Removed Columns6" = Table.RemoveColumns(#"Added Custom4",{"Payment Method"}),
    #"Renamed Columns5" = Table.RenameColumns(#"Removed Columns6",{{"Payment Method Clean", "Payment Method"}}),
    #"Changed Type7" = Table.TransformColumnTypes(#"Renamed Columns5",{{"Payment Method", type text}}),
    #"Replaced Value1" = Table.ReplaceValue(#"Changed Type7",null,"type Not recorded",Replacer.ReplaceValue,{"Sales Rep"}),
    #"Replaced Value2" = Table.ReplaceValue(#"Replaced Value1","type Not recorded"," Not recorded",Replacer.ReplaceText,{"Sales Rep"}),
    #"Added Custom5" = Table.AddColumn(#"Replaced Value2", "Phone clean", each let d = Text.Select(Text.From([Customer Phone]), {"0".."9"})
in if Text.StartsWith(d, "233") then "0" & Text.Middle(d, 3)
   else if Text.Length(d) = 9 then "0" & d
   else d),
    #"Removed Columns7" = Table.RemoveColumns(#"Added Custom5",{"Customer Phone"}),
    #"Renamed Columns6" = Table.RenameColumns(#"Removed Columns7",{{"Phone clean", "Customer Phone"}}),
    #"Changed Type8" = Table.TransformColumnTypes(#"Renamed Columns6",{{"Customer Phone", type text}}),
    #"Added Custom6" = Table.AddColumn(#"Changed Type8", "Rating clean", each let r = Number.From(Text.Select(Text.From([Rating] ?? ""), {"0".."9"}))
in if r = null or r < 1 or r > 5 then null else r),
    #"Removed Columns8" = Table.RemoveColumns(#"Added Custom6",{"Rating"}),
    #"Renamed Columns7" = Table.RenameColumns(#"Removed Columns8",{{"Rating clean", "Rating"}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Renamed Columns7",{"Order ID", "Order Date", "Customer Name", "Gender", "Product Code", "Branch Code", "Unit Price", "Quantity", "Discount", "Sales Amount", "Payment Method", "Sales Rep", "Customer Phone", "Rating"}),
    #"Changed Type9" = Table.TransformColumnTypes(#"Reordered Columns",{{"Rating", Int64.Type}, {"Gender", type text}, {"Order ID", type text}})
in
    #"Changed Type9"
