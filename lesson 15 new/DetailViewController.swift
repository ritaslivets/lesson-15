//
//  DetailViewController.swift
//  lesson 15 new
//
//  Created by Slivets Margarita on 12.07.26.
//

import UIKit
import SnapKit

class DetailViewController: UIViewController {
    var goal: Goal?
    var indexPath: IndexPath?
    var onProgressUpdate: ((Int) -> Void)?
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 16, weight: .regular)
        label.numberOfLines = 0
        label.textColor = .darkGray
        label.textAlignment = .center
        return label
    }()
    
    private let progressLabel: UILabel = {
        let progress = UILabel()
        progress.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        progress.textAlignment = .center
        progress.textColor = .systemBlue
        return progress
    }()
    
    private let progressSlider: UISlider = {
        let slider = UISlider()
        slider.minimumValue = 0
        slider.maximumValue = 1
        slider.value = 0
        slider.tintColor = .systemBlue
        return slider
    }()
    
    private let progressView: UIProgressView = {
        let progressView = UIProgressView()
        progressView.tintColor = .systemBlue
        progressView.trackTintColor = .systemGray5
        progressView.layer.cornerRadius = 4
        progressView.clipsToBounds = true
        return progressView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
        configureWithGoal()
        setupSlider()
        }
    
    private func setUpUI() {
        view.backgroundColor = .white
        title = "Details"
        view.addSubview(titleLabel)
        view.addSubview(descriptionLabel)
        view.addSubview(progressLabel)
        view.addSubview(progressSlider)
        view.addSubview(progressView)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        descriptionLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
        }
        progressView.snp.makeConstraints { make in
            make.top.equalTo(descriptionLabel.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(8)
        }
        progressLabel.snp.makeConstraints { make in
            make.top.equalTo(progressView.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
        }
        progressSlider.snp.makeConstraints { make in
            make.top.equalTo(progressLabel.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(40)
        }
    }
    
    private func configureWithGoal() {
        guard let goal  = goal else { return }
        titleLabel.text = goal.title
        if let description = goal.description, !description.isEmpty {
            descriptionLabel.text = description
            descriptionLabel.textColor = .darkGray
        } else {
            descriptionLabel.text = "No description provided"
            descriptionLabel.textColor = .lightGray
            descriptionLabel.font = .systemFont(ofSize: 18, weight: .medium)
        }
        let progress = Float(goal.progress) / 100
        progressSlider.value = progress
        progressView.progress = progress
        progressLabel.text = "\(Int(progress * 100))%"
    }
    private func setupSlider() {
        progressSlider.addTarget(self, action: #selector(sliderValueChanged), for: .valueChanged)
    }
    @objc
    private func sliderValueChanged(_sender: UISlider!) {
        let progressValue = Int(progressSlider.value * 100)
        progressLabel.text = "\(progressValue)%"
        progressView.progress = progressSlider.value
        goal?.progress = progressValue
        if let newprogress = goal?.progress {
            onProgressUpdate?(newprogress)
        }
    }
}

