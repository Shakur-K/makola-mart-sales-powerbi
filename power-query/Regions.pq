let
    Source = Branches,
    #"Removed Other Columns" = Table.SelectColumns(Source,{"Region"}),
    #"Removed Duplicates" = Table.Distinct(#"Removed Other Columns")
in
    #"Removed Duplicates"
