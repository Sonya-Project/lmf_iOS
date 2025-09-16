//
//  TextFieldRepresentable.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 12/09/2023.
//

import Foundation
import SwiftUI
import UIKit


struct PickerTextFieldRepresentable: UIViewRepresentable {
    typealias UIViewType = UITextField
    
    var placeholder: String
    var pickerData: [String]
   
    
    @Binding var text: String
    @Binding var selectedPickerIndex: Int
    
    func makeUIView(context: Context) -> UITextField {
        let pickerView = UIPickerView()
        let textfield = UITextField()
        
        textfield.textAlignment = .left
        textfield.borderStyle = .none
        textfield.textColor = UIColor.black
        textfield.font = UIFont(name: CustomFontInter.Medium, size: CustomFontSize.medium)
        textfield.placeholder = placeholder
        textfield.inputView = pickerView
        textfield.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        pickerView.delegate = context.coordinator
        pickerView.dataSource = context.coordinator
        textfield.doneAccessory = true
        return textfield
    }
    
    func heightForText(text: String) -> CGFloat {
        let label = UILabel(frame: CGRect(x: 0, y: 0, width: UIScreen.main.bounds.width, height: CGFloat.greatestFiniteMagnitude))
        label.text = text
        label.font = UIFont(name: CustomFontInter.Medium, size: CustomFontSize.medium)
        label.numberOfLines = 0
        label.sizeToFit()
        return label.frame.height
    }
    
    func updateUIView(_ uiView: UITextField, context: Context) {
        uiView.text = text
    }
    
    func makeCoordinator() ->  PickerTextFieldRepresentable.Coordinator {
        return Coordinator(parent: self)
    }
    
    
    class Coordinator: NSObject, UIPickerViewDelegate, UIPickerViewDataSource {
        
        private let parent: PickerTextFieldRepresentable
        
        init(parent: PickerTextFieldRepresentable) {
            self.parent = parent
        }
        
        func numberOfComponents(in pickerView: UIPickerView) -> Int {
            return 1
        }
        
        func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
            return self.parent.pickerData.count
        }
        
        func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
            guard self.parent.pickerData.count > 0 else {return}
            self.parent.text = self.parent.pickerData[row]
            self.parent.selectedPickerIndex = row
        }
        
        func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
            self.parent.text = self.parent.pickerData[0]
            self.parent.selectedPickerIndex = 0
            return self.parent.pickerData[row]
        }
        
        func pickerView(_ pickerView: UIPickerView, viewForRow row: Int, forComponent component: Int, reusing view: UIView?) -> UIView {
            let label: UILabel
            
            if let view = view {
                label = view as! UILabel
            } else {
                label = UILabel(frame: CGRect(x: 0, y: 0, width: pickerView.frame.width, height: 400))
            }
            label.lineBreakMode = .byWordWrapping
            label.numberOfLines = 0
            label.text = self.parent.pickerData[row]
            label.sizeToFit()
            return label
        }
        
        func pickerView(_ pickerView: UIPickerView, rowHeightForComponent component: Int) -> CGFloat {
            return ceil(self.parent.heightForText(text: self.parent.pickerData[component])) != 20 ? 80 : 44
        }
    }
    
}

extension UITextField{
    
    @IBInspectable var doneAccessory: Bool{
        get{
            return self.doneAccessory
        }
        set (hasDone) {
            if hasDone{
                addDoneButtonOnKeyboard()
            }
        }
    }
    
    func addDoneButtonOnKeyboard()
    {
        let doneToolbar: UIToolbar = UIToolbar(frame: CGRect.init(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 50))
        doneToolbar.barStyle = .default
        
        let flexSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let done: UIBarButtonItem = UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(self.doneButtonAction))
        
        let items = [flexSpace, done]
        doneToolbar.items = items
        doneToolbar.sizeToFit()
        
        self.inputAccessoryView = doneToolbar
    }
    
    @objc func doneButtonAction()
    {
        self.resignFirstResponder()
    }
}




