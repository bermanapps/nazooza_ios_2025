import UIKit

protocol cityFilterCommunication {
    func backToFilterFromChooseCity(_ city: String)
}

protocol cityUploadDealCommunication {
    func backToUploadDealFromChooseCity(_ city: String)
}

class ChooseCityViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UISearchBarDelegate {

    var filterDelegate: cityFilterCommunication? = nil
    var uploadDealDelegate: cityUploadDealCommunication? = nil

    @IBOutlet weak var citiesTableView: UITableView!
    @IBOutlet weak var searchBar: UISearchBar!

    var cityNameList: [String] = []
    var filteredData: [String] = []

    var filterViewController = false
    var uploadDealViewController = false
    var country = ""

    var nextUrl: String? = nil
    var isLoading = false

    override func viewDidLoad() {
        super.viewDidLoad()

        searchBar.delegate = self
        citiesTableView.dataSource = self
        citiesTableView.delegate = self

        if country == "ישראל" || country == "Israel" {
            cityNameList = getIsraelCitiesList()
            filteredData = cityNameList
            citiesTableView.reloadData()
        } else {
            let code = getCountryCode(countryName: country) ?? ""
            let initialUrl = "https://wft-geo-db.p.rapidapi.com/v1/geo/cities?countryIds=\(code)&limit=10&sort=name"
            fetchCities(urlString: initialUrl)
        }
    }

    func fetchCities(urlString: String) {
        guard !isLoading else { return }
        isLoading = true

        requsetCitiesPage(urlString: urlString, append: true) { cities, nextPageUrl in
            DispatchQueue.main.async {
                self.cityNameList.append(contentsOf: cities)
                self.filteredData = self.cityNameList
                self.citiesTableView.reloadData()

                self.nextUrl = nextPageUrl
                self.isLoading = false

                // Load second page automatically after 1 second (only once)
                if self.cityNameList.count == cities.count, nextPageUrl != nil {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.3) {
                        self.fetchNextPage()
                    }
                }
            }
        }
    }

    func fetchNextPage() {
        guard let next = nextUrl else { return }
        fetchCities(urlString: next)
    }
    
    var lastFetchTime: Date? = nil


    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let offsetY = scrollView.contentOffset.y
        let contentHeight = scrollView.contentSize.height
        let frameHeight = scrollView.frame.size.height

        if offsetY > contentHeight - frameHeight - 100 {
            let now = Date()
            if !isLoading && nextUrl != nil {
                if let last = lastFetchTime, now.timeIntervalSince(last) < 1.5 {
                    print("2124: 🛑 Skipping call: too soon")
                    return
                }

                print("2124: ⬇️ Reached bottom, loading next page...")
                lastFetchTime = now
                fetchNextPage()
            }
        }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredData.count + (isLoading && nextUrl != nil ? 1 : 0)
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let citySelected = filteredData[indexPath.row]
        print("2124: ChooseCityViewController: City selected: \(citySelected)")

        if filterViewController {
            print("2124: filterViewController called")
            filterDelegate?.backToFilterFromChooseCity(citySelected)
        } else if uploadDealViewController {
            print("2124: uploadDealViewController called")
            uploadDealDelegate?.backToUploadDealFromChooseCity(citySelected)
        }

        navigationController?.popViewController(animated: true)
        dismiss(animated: true, completion: nil)
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.row < filteredData.count {
            let cell = tableView.dequeueReusableCell(withIdentifier: "ChooseCityTableViewCell", for: indexPath) as! ChooseCityTableViewCell
            cell.cityLabel.text = filteredData[indexPath.row]
            return cell
        } else {
            // Loading cell at bottom
            let cell = UITableViewCell(style: .default, reuseIdentifier: "LoadingCell")
            let spinner = UIActivityIndicatorView(style: .medium)
            spinner.center = CGPoint(x: tableView.frame.width / 2, y: 22)
            spinner.startAnimating()
            cell.contentView.addSubview(spinner)
            return cell
        }
    }

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        filteredData = searchText.isEmpty ? cityNameList : cityNameList.filter {
            $0.range(of: searchText, options: .caseInsensitive) != nil
        }
        citiesTableView.reloadData()
    }
}

enum CellType {
    case city(String)
    case loading
}
