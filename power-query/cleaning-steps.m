// Power Query (M) cleaning steps for the Car Sales Report dataset.
// They follow the automatic "Changed Type" step. Each line is one Applied Step.
    #"Date to US Format" = Table.TransformColumnTypes(#"Changed Type", {{"Date", type date}}, "en-US"),
    #"Removed Irrelevant Columns" = Table.RemoveColumns(#"Date to US Format", {"Customer Name", "Phone", "Dealer_No"}),
    #"Trimmed Text" = Table.TransformColumns(#"Removed Irrelevant Columns", List.Transform({"Gender", "Dealer_Name", "Company", "Model", "Engine", "Transmission", "Color", "Body Style", "Dealer_Region"}, each {_, Text.Trim, type text})),
    #"Fixed Engine Labels" = Table.TransformColumns(#"Trimmed Text", {{"Engine", each if Text.StartsWith(_, "Double") then "Double Overhead Camshaft" else "Overhead Camshaft", type text}}),
    #"Fixed Mercedes Label" = Table.ReplaceValue(#"Fixed Engine Labels", "Mercedes-B", "Mercedes-Benz", Replacer.ReplaceValue, {"Company"}),
    #"Income Placeholder to Null" = Table.ReplaceValue(#"Fixed Mercedes Label", 13500, null, Replacer.ReplaceValue, {"Annual Income"}),
    #"Removed Duplicates" = Table.Distinct(#"Income Placeholder to Null", {"Car_id"}),
    #"Removed Blank Rows" = Table.SelectRows(#"Removed Duplicates", each [Date] <> null and [#"Price ($)"] <> null),
    #"Renamed Columns" = Table.RenameColumns(#"Removed Blank Rows", {{"Car_id", "Car ID"}, {"Dealer_Name", "Dealer Name"}, {"Price ($)", "Price"}, {"Dealer_Region", "Dealer Region"}}),
    #"Final Types" = Table.TransformColumnTypes(#"Renamed Columns", {{"Price", Currency.Type}, {"Annual Income", Int64.Type}})
in
    #"Final Types"
