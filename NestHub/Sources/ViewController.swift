import UIKit

class ViewController: UIViewController {
    
    let timeLabel = UILabel()
    let weatherLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        startClock()
    }
    
    func setupUI() {
        view.backgroundColor = UIColor(red: 0.1, green: 0.1, blue: 0.1, alpha: 1.0) // Dark Grey
        
        // Time Label
        timeLabel.font = UIFont.systemFont(ofSize: 80, weight: .thin)
        timeLabel.textColor = .white
        timeLabel.textAlignment = .center
        timeLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(timeLabel)
        
        // Weather Label
        weatherLabel.font = UIFont.systemFont(ofSize: 24, weight: .light)
        weatherLabel.textColor = UIColor(white: 0.8, alpha: 1.0)
        weatherLabel.text = "22°C • Sunny"
        weatherLabel.textAlignment = .center
        weatherLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(weatherLabel)
        
        // Constraints (iOS 9 compatible)
        NSLayoutConstraint.activate([
            timeLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            timeLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -20),
            
            weatherLabel.topAnchor.constraint(equalTo: timeLabel.bottomAnchor, constant: 10),
            weatherLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    func startClock() {
        Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(updateTime), userInfo: nil, repeats: true)
        updateTime()
    }
    
    @objc func updateTime() {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        timeLabel.text = formatter.string(from: Date())
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
}
