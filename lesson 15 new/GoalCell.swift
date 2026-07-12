//
//  GoalCell 2.swift
//  lesson 15 new
//
//  Created by Slivets Margarita on 12.07.26.
//


import UIKit
import SnapKit

class GoalCell: UITableViewCell {
    
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let progressLabel = UILabel()
    private let progressView = UIProgressView()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupViews() {
        titleLabel.font = .systemFont(ofSize: 16, weight: .bold)
        titleLabel.textColor = .black
        
        descriptionLabel.font = .systemFont(ofSize: 13, weight: .regular)
        descriptionLabel.textColor = .gray
        descriptionLabel.numberOfLines = 1
        
        progressLabel.font = .systemFont(ofSize: 14, weight: .bold)
        progressLabel.textColor = .systemBlue
        progressLabel.textAlignment = .right
        
        progressView.progressTintColor = .systemBlue
        progressView.trackTintColor = .systemGray5
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(progressLabel)
        contentView.addSubview(progressView)
    }
    
    private func setupConstraints() {
        titleLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.top.equalToSuperview().offset(10)
            make.trailing.lessThanOrEqualTo(progressLabel.snp.leading).offset(-8)
        }
        
        descriptionLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.top.equalTo(titleLabel.snp.bottom).offset(4)
            make.trailing.lessThanOrEqualTo(progressLabel.snp.leading).offset(-8)
            make.bottom.equalToSuperview().offset(-10)
        }
        
        progressLabel.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-16)
            make.centerY.equalToSuperview()
            make.width.equalTo(50)
        }
        
        progressView.snp.makeConstraints { make in
            make.trailing.equalTo(progressLabel.snp.leading).offset(-8)
            make.centerY.equalToSuperview()
            make.width.equalTo(100)
            make.height.equalTo(4)
        }
    }
    
    func configure(title: String, description: String, progress: Int) {
        titleLabel.text = title
        
        if description.isEmpty {
            descriptionLabel.text = "Нет описания"
            descriptionLabel.textColor = .lightGray
            descriptionLabel.font = .systemFont(ofSize: 13, weight: .thin)
        } else {
            descriptionLabel.text = description
            descriptionLabel.textColor = .gray
            descriptionLabel.font = .systemFont(ofSize: 13, weight: .regular)
        }
        
        progressLabel.text = "\(progress)%"
        progressView.progress = Float(progress) / 100
    }
}

