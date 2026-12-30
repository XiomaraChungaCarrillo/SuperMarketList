# SuperMarketList

A small, local shopping list for iOS. Add a product with a title and description, edit it later, or remove it from the active list. Core Data keeps the entries across launches.

**Swift 5 · UIKit · Core Data · Storyboards & XIBs · iOS 15.5+**

## Run in Xcode

1. Clone this repository and open [SuperMarketList.xcodeproj](SuperMarketList.xcodeproj).
2. Choose the SuperMarketList scheme and a compatible iPhone simulator.
3. Press **⌘R** and create a product. No API key or remote service is required for this flow.

## How the list works

| Entry point | Responsibility |
| --- | --- |
| [IndividualTableView](SuperMarketList/IndividualTableView.swift) | Loads products, displays active rows and passes the selected product to the editor. |
| [ViewController](SuperMarketList/ViewController.swift) | Creates and updates products in the managed object context. Deleting a product sets its deletion date. |
| [CellList](SuperMarketList/CustomViews/CellList/CellList.swift) | Presents a product using a reusable XIB-backed cell. |

## Manual regression checklist

- Try saving a new entry with an empty title or description. The list should stay unchanged.
- Add two distinct products and edit the second. Verify the first is unchanged.
- Remove the first product and tap the remaining row. The editor should show the correct product.
- Quit and relaunch. Verify the edit persists and the removed item stays hidden.

## Design trade-off

This early UIKit project uses a shared in-memory list alongside Core Data. Soft deletion preserves the record, so the table must exclude deleted items consistently when rendering **and** selecting rows. A future refactor could move persistence behind an injected store and test it with an in-memory Core Data container.
