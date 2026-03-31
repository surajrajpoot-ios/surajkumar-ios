//
//  ViewController.swift
//  BMI Calculator
//
//  Created by Angela Yu on 21/08/2019.
//  Copyright © 2019 Angela Yu. All rights reserved.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var heightLevel: UILabel!
    
    @IBOutlet weak var weightLevel: UILabel!
    
    @IBOutlet weak var weightSlider: UISlider!
    
    @IBOutlet weak var heightSlider: UISlider!
    var bmiValues:String = "0"
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }
    
    @IBAction func weightSlide(_ sender: UISlider) {
        let weightValue = String(format: "%.0F", sender.value)
        print(weightValue)
        weightLevel.text = "\(weightValue)kg"
        
        
    }
    
    @IBAction func heightSlide(_ sender: UISlider) {
        let heightValue = String(format: "%.2F", sender.value)
        heightLevel.text = "\(heightValue)m"
    }
    
    @IBAction func calculateButton(_ sender: UIButton) {
        let weightValue = weightSlider.value
        let heightValue = heightSlider.value
        let bmiValue: Float = weightValue / (heightValue * heightValue)
        let bmiString = String(format: "%.2F", bmiValue)
        bmiValues = bmiString
        performSegue(withIdentifier: "goto", sender: self)
    }
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goto" {
            let destinationVC = segue.destination as! resultViewController
            destinationVC.bmiValue = bmiValues
        }
    }
    
}
