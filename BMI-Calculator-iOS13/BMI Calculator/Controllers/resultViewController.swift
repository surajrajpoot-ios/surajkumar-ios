//
//  resultViewController.swift
//  BMI Calculator
//
//  Created by surajkumar on 26/03/26.
//  Copyright © 2026 Angela Yu. All rights reserved.
//

import UIKit

class resultViewController: UIViewController {
    var bmiValue: String?
    @IBOutlet weak var bmiLevel: UILabel!
    
    @IBOutlet weak var suggestionLevel: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

        // Update labels with BMI value if available
        bmiLevel?.text = bmiValue
        if let bmi = bmiValue {
            let bmivalue = Double(bmi) ?? 0.0
            switch bmivalue {
                case 0..<18.5:
                suggestionLevel.text = "Underweight"
            case 18.5..<24.9:
                suggestionLevel.text = "Normal weight"
            case 25..<29.9:
                suggestionLevel.text = "Overweight"
            case 30...:
                suggestionLevel.text = "Obesity"
                default :
                break
            }
        }
        else{
            fatalError("p")
        }
        
        // Safely parse the BMI string to a Double and provide suggestions
       
    }
    
    @IBAction func recalculatonButton(_ sender: UIButton) {
        // Dismiss to go back and recalculate
        self.dismiss(animated: true, completion: nil)
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
