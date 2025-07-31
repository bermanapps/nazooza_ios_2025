//
//  MultipleSelectionViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 02/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit


protocol filterCommunicationController {
    func backToFilterFromMultipleSelectionViewController(_ items: [String], _ index: Int)
}

class MultipleSelectionViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
       var delegate: filterCommunicationController? = nil
    
    var index = 0
    
    var items: [String] = []
    var barTitle = ""
    var selectedItems = [String]()
    
    @IBOutlet weak var multipleSelectionTableView: UITableView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var saveButton: ActualGradientButton!
    
    @IBAction func saveButtonClicked(_ sender: Any) {
        self.delegate?.backToFilterFromMultipleSelectionViewController(selectedItems, index)
        navigationController?.popViewController(animated: true)
        dismiss(animated: true, completion: nil)
    }
    
    let cellReuseIdentifier = "cell"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        print("2124: bartitle: \(barTitle)")
        titleLabel.text = barTitle
        multipleSelectionTableView.register(UITableViewCell.self, forCellReuseIdentifier: cellReuseIdentifier)
        multipleSelectionTableView.isEditing = true
        multipleSelectionTableView.allowsMultipleSelectionDuringEditing = true
        multipleSelectionTableView.tableFooterView = UIView()
        multipleSelectionTableView.separatorStyle = UITableViewCell.SeparatorStyle.none
        saveButton.setTitle(NSLocalizedString("save", comment: ""), for: .normal)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if self.delegate is UploadNewDealViewController {
            self.delegate?.backToFilterFromMultipleSelectionViewController([], index)
        }
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: cellReuseIdentifier)!
        cell.textLabel?.text = NSLocalizedString(items[indexPath.row], comment: "")
        print("2124: itemRaw: \(items[indexPath.row])")
        cell.textLabel?.font = UIFont(name:"Avenir", size:22)
        cell.textLabel?.numberOfLines = 0
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.selectDeselectCell(tableView: tableView, indexPath: indexPath)
        print("2124: select")
    }
    
    func tableView(_ tableView: UITableView, didDeselectRowAt indexPath: IndexPath) {
        self.selectDeselectCell(tableView: tableView, indexPath: indexPath)
        print("2124: deselect")
    }
    
}

extension MultipleSelectionViewController {
    
    // Select and deselect tableviewcell
    
    func selectDeselectCell(tableView: UITableView, indexPath: IndexPath){
        self.selectedItems.removeAll()
        if let arr = tableView.indexPathsForSelectedRows{
            print("2124: \(arr)")
            for index in arr{
                selectedItems.append(items[index.row])
            }
        }
        print("2124: \(selectedItems)")
    }
    
}
