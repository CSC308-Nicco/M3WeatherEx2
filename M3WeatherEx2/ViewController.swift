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
    
    func getWeatherImage(matching weather: String) -> UIImage?
    {
        return UIImage(named: weather)
    }
    
    func getTemperatureString(from degrees: Int) -> String
    {
        switch (degrees)
        {
            case ..<20:
                return "Extreme cold"
            case 20...49:
                return "It's cold outside!"
            case 50...68:
                return "Cold and mild!"
            case 69...80:
                return "Warm!"
            default:
                return "Heat alert!"
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        let weather = ["Sunny", "Cloudy", "Rainy", "Snowy"].randomElement()!
        let temperature = Int.random(in: 0 ... 100)
        
        weatherImage.image = getWeatherImage(matching: weather.lowercased())
        weatherLabel.text = weather
        
        tempLabel.text = "\(temperature)°F"
        
        warningLabel.text = getTemperatureString(from: temperature)
    }


}

