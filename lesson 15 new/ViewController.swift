//
//  ViewController.swift
//  lesson 15 new
//
//  Created by Slivets Margarita on 12.07.26.
//



import UIKit

class ViewController: UIViewController {
    
    private let tableview = UITableView()
    
    private var goals: [Goal] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTableview()
        setUpNavigationBar()
        addSampleData()
    }
    private func setUpTableview(){
        view.addSubview(tableview)
        tableview.frame = view.bounds
        tableview.dataSource = self
        tableview.delegate = self
        tableview.register(GoalCell.self, forCellReuseIdentifier: "GoalCell")
    }
    
    private func setUpNavigationBar(){
        view.backgroundColor = .white
        let addButton = UIAction { [weak self] _ in self?.addbuttonTapped() }
        navigationItem.rightBarButtonItem = UIBarButtonItem(systemItem: .add, primaryAction: addButton)
    }
    private func addbuttonTapped(){
        let newVC = GoalViewController()
        newVC.onSave = { [weak self] title, description in
            let newGoal = Goal(title: title, description: description, progress: 0)
            self?.goals.append(newGoal)
            self?.tableview.reloadData()
        }
        navigationController?.pushViewController(newVC, animated: true)
    }
    
    private func addSampleData() {
       goals = [
        Goal(title: "Выучить Swift",description: "Изучить UIKit", progress: 30),
        Goal(title: "Сделать зарядку",description: "Каждое утро", progress: 70),
        Goal(title: "Прочитать книгу",description: "Война и мир", progress: 100) ]
        tableview.reloadData()
    }
}
extension ViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "GoalCell", for: indexPath) as! GoalCell
        let goal = goals[indexPath.row]
        cell.configure(title: goal.title, description: goal.description ?? "",progress: goal.progress)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let detailVC = DetailViewController()
        detailVC.goal = goals[indexPath.row]
        detailVC.indexPath = indexPath
        detailVC.onProgressUpdate = { [weak self] newProgress in
            self?.goals[indexPath.row].progress = newProgress
            self?.tableview.reloadRows(at: [indexPath], with: .automatic)
        }
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return goals.count
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return "Goals"
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return 50
    }
    
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        if let header = view as? UITableViewHeaderFooterView {
            header.textLabel?.textAlignment = .center
            header.textLabel?.font = .boldSystemFont(ofSize: 32)
        }
    }
}


