let
    Source = Excel.CurrentWorkbook(){[Name="SourceData"]}[Content],
    Typed = Table.TransformColumnTypes(Source, {{"City", type text}, {"Category", type text}, {"Transactions", Int64.Type}, {"Spend EUR", Currency.Type}, {"At least EUR 50", Int64.Type}}),
    Clean = Table.TransformColumns(Typed, {{"City", Text.Trim, type text}, {"Category", Text.Trim, type text}}),
    Checked = if Table.IsEmpty(Table.SelectRows(Clean, each [Transactions] = null or [Spend EUR] = null or [At least EUR 50] = null or [Transactions] <= 0 or [Spend EUR] < 0 or [At least EUR 50] < 0 or [At least EUR 50] > [Transactions] or [City] = null or [Category] = null or [City] = "" or [Category] = "")) then Clean else error "Check the labels, totals and eligible counts in SourceData.",
    Summary = Table.Group(Checked, {"City", "Category"}, {{"Records", each List.Sum([Transactions]), Int64.Type}, {"Measure", each List.Sum([Spend EUR]), Currency.Type}, {"Eligible", each List.Sum([At least EUR 50]), Int64.Type}}),
    Ratio = Table.AddColumn(Summary, "Measure per record", each [Measure] / [Records], type number),
    Rate = Table.AddColumn(Ratio, "Eligible share", each [Eligible] / [Records], Percentage.Type),
    Sorted = Table.Sort(Rate, {{"City", Order.Ascending}, {"Measure", Order.Descending}})
in
    Sorted
