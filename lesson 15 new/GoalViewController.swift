

import UIKit
import SnapKit


class GoalViewController: UIViewController {
    
    private var titleTextField: UITextField = {
        let titleTextField = UITextField()
        titleTextField.placeholder = "name of the goal"
        titleTextField.borderStyle = .roundedRect
        titleTextField.layer.borderWidth = 1
        titleTextField.layer.borderColor = UIColor.black.cgColor
        titleTextField.layer.cornerRadius  = 12
        return  titleTextField
    }()
    
    private var descriptionTextView: UITextView = {
        let textView = UITextView()
        textView.layer.borderWidth = 1
        textView.layer.borderColor = UIColor.black.cgColor
        textView.layer.cornerRadius  = 12
        textView.font = .systemFont(ofSize: 16)
        textView.text = "Description"
        textView.textContainerInset = .init(top: 8, left: 4, bottom: 8, right: 4)
        return textView
    }()
    
    private let saveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Save", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius  = 12
        button.titleLabel?.font = .boldSystemFont(ofSize: 18)
        return button
    }()
    
    private let errorLabel: UILabel = {
        let label = UILabel()
        label.textColor = .red
        label.font = .systemFont(ofSize: 14)
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()
    
    var onSave: ((String, String) -> Void)?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
        setUpTextViewDelegate()
    }
    
    private func setUpTextViewDelegate() {
        descriptionTextView.delegate = self
    }
}
    
extension GoalViewController: UITextViewDelegate {
    @objc
    func saveButtonTapped(){
        guard let titleText = titleTextField.text, !titleText.isEmpty else {
            errorLabel.text = "Please enter a title"
            errorLabel.isHidden = false
            return
        }
        var descriptionText: String = descriptionTextView.text ?? ""
        if descriptionText == "Description" {
            descriptionText = ""
        }
        onSave?(titleText, descriptionText)
        navigationController?.popViewController(animated: true)
    }
    
    func setUpUI() {
        view.backgroundColor = .white
        title = "New goal"
        
        saveButton.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)
        
        view.addSubview(saveButton)
        view.addSubview(titleTextField)
        view.addSubview(descriptionTextView)
        view.addSubview(errorLabel)
        
        titleTextField.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(20)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.height.equalTo(50)
        }
        
        descriptionTextView.snp.makeConstraints { make in
            make.top.equalTo(titleTextField.snp.bottom).offset(20)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.height.equalTo(120)
        }
        
        saveButton.snp.makeConstraints { make in
            make.top.equalTo(descriptionTextView.snp.bottom).offset(30)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.height.equalTo(50)
        }
        
        errorLabel.snp.makeConstraints { make in
            make.top.equalTo(saveButton.snp.bottom).offset(10)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
        }
    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == "Description" {
            textView.text = ""
            textView.textColor = .black
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.isEmpty {
            textView.text = "Description"
            textView.textColor = .lightGray
        }
    }
}
//
//  GoalViewController.swift
//  lesson 15 new
//
//  Created by Slivets Margarita on 12.07.26.
//

