//
//  IndividualTableView.swift
//  SuperMarketList
//
//  Created by Xio iOS on 9/09/22.
//

import UIKit
import CoreData

var productList = [Product]()

class IndividualTableView: UITableViewController{

    @IBOutlet var tableViewSupermarket: UITableView!
    private var visibleProducts: [Product] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        tablewViewConfig()
        guard let delegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = delegate.persistentContainer.viewContext
        let request = NSFetchRequest<Product>(entityName: "Product")
        do {
            productList = try context.fetch(request)
        } catch {
            print("Unable to load the shopping list: \(error)")
        }
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Use one snapshot for row counts, cell content and navigation.
        visibleProducts = productList.filter { $0.deletedDate == nil }
        tableView.reloadData()
    }

    func tablewViewConfig() {
        tableViewSupermarket.register(UINib(nibName: CellList.viewIdCell, bundle: .main), forCellReuseIdentifier: CellList.viewIdCell)
        }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CellList.viewIdCell, for: indexPath)

        if let cell = cell as? CellList {
            cell.prepareCell(with: visibleProducts[indexPath.row])
        }
        return cell
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        visibleProducts.count
    }

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        performSegue(withIdentifier: "editProduct", sender: self)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        guard segue.identifier == "editProduct",
              let indexPath = tableView.indexPathForSelectedRow,
              visibleProducts.indices.contains(indexPath.row),
              let editor = segue.destination as? ViewController else { return }

        editor.selectedProduct = visibleProducts[indexPath.row]
        tableView.deselectRow(at: indexPath, animated: true)
    }
}
