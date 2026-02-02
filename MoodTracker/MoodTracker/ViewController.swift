//
//  ViewController.swift
//  MoodTracker
//
//  Created by Chester Davidson on 2/1/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var happinessLabel: UILabel!
    
    @IBOutlet weak var selectedDate: UIDatePicker!
    
    @IBOutlet weak var saveLabel: UILabel!
    
    @IBOutlet weak var happinessScale: UISlider!
    
    @IBOutlet weak var saveButton: UIButton!
    
    var scale : Float = 1.0
    var selectedDateString = ""
    var mood = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        saveLabel.text = ""
        happinessLabel.text = "How are you feeling today?"
        selectedDate.date = Date()
    }
    
    func updateHappinessLabel() {
        if scale <= 20.0 {
            happinessLabel.text = "Feeling: Very Sad 😢"
            mood = "😢"
        } else if scale > 20 && scale <= 40 {
            happinessLabel.text = "Feeling: Sad 🙁"
            mood = "🙁"
        } else if scale > 40 && scale <= 60 {
            happinessLabel.text = "Feeling: Neutral 😐"
            mood = "😐"
        } else if scale > 60 && scale <= 80 {
            happinessLabel.text = "Feeling: Happy 🙂"
            mood = "🙂"
        } else {
            happinessLabel.text = "Feeling: Very Happy 😄"
            mood = "😄"
        }
        
    }
    
  
    @IBAction func scaleSelection(_ sender: UISlider) {
        scale = round(sender.value)
        updateHappinessLabel()
    }
    
    
    @IBAction func saveMood(_ sender: UIButton) {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        selectedDateString = formatter.string(from: selectedDate.date)
        
        saveLabel.text = "On \(selectedDateString) you felt \(mood)!"
    }
}

