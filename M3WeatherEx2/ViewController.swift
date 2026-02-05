//
//  ViewController.swift
//  M3WeatherEx2
//
//  Created by Settimi, Niccolo B. on 2/5/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var tempLabel: UILabel!
    @IBOutlet weak var weatherImage: UIImageView!
    @IBOutlet weak var weatherLabel: UILabel!
    
    @IBOutlet weak var warningLabel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        let weather = "Cloudy"
        let temperature = 53
        
        weatherImage.image = UIImage(named: weather.lowercased())
        weatherLabel.text = weather
        
        tempLabel.text = "\(temperature)°F"
        
        var warningText = ""
        
        switch (temperature)
        {
            case ..<20:
                warningText = "Extreme cold"
            case 20...49:
                warningText = "It's cold outside!"
            case 50...68:
                warningText = "Cold and mild!"
            case 69...80:
                warningText = "Warm!"
            default:
                warningText = "Heat alert!"
        }
        
        warningLabel.text = warningText
    }


}

