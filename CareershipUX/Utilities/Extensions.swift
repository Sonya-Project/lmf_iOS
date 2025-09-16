//
//  Extensions.swift
//  CareershipUX
//
//  Created by Apple on 31/07/2022.
//

import Foundation
import UIKit
import SwiftUI

extension String {
    func formatSenderMessageTime(fromFormat: String) -> String? {
        let dateFormatter = ISO8601DateFormatter()
        dateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds, .withTimeZone]

        if let date = dateFormatter.date(from: self) {
            let calendar = Calendar.current
            
            if calendar.isDateInToday(date) {
                let formatter = DateFormatter()
                formatter.dateFormat = "hh:mm a"
                return formatter.string(from: date)
            } else if calendar.isDateInYesterday(date) {
                return "Yesterday"
            } else if calendar.isDate(date, equalTo: Date(), toGranularity: .weekOfYear) {
                // If the date is within the current week, return the day name
                let dayName = DateFormatter.localizedString(from: date, dateStyle: .full, timeStyle: .none)
                return dayName
            } else {
                // If the date is not yesterday and not within the current week, return in the specified format
                let formatter = DateFormatter()
                formatter.dateFormat = "dd/MM/yyyy"
                return formatter.string(from: date)
            }
        } else {
            return nil
        }
    }
}


extension Color{
    static let text_secondary = Color("text_secondary")
}


extension UIApplication {
    func endEditing() {
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}


extension Image{

    func imageModifier() -> some View {
        self .resizable()
            .scaledToFit()
    }
    
    func placeholderModifier() -> some View {
        self .imageModifier()
           // .frame(maxWidth: 128)
            .foregroundColor(.purple)
            .opacity(0.5)
    }

}


extension String {
    func isValidEmail() -> Bool {
        // here, `try!` will always succeed because the pattern is valid
        let regex = try! NSRegularExpression(pattern: "^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$", options: .caseInsensitive)
        return regex.firstMatch(in: self, options: [], range: NSRange(location: 0, length: count)) != nil
    }
}

extension Color {
    static func randomC() -> Color {
        
        return Color.init(red: Double.randomT(), green: Double.randomT(), blue: Double.randomT())
        
        }
}

extension Double {
    static func randomT() -> CGFloat {
        return CGFloat(arc4random()) / CGFloat(UInt32.max)
    }
}



extension ObservableObject{
    
    func convertModelToData<T:Encodable>(val:T)->Data?{
        
        guard let modelData = try? JSONEncoder().encode(val) else { return Data()}
        print(modelData)
         let json = String(data: modelData, encoding: String.Encoding.utf8)
        print(json)
        return json?.data(using: .utf8)
         
    }
    
    func convertModelToData2<T:Encodable>(val:T)->Data?{
        
        guard let modelData = try? JSONEncoder().encode(val) else { return Data()}
        print(modelData)
         let json = String(data: modelData, encoding: String.Encoding.utf8)
        print(json)
        return modelData
         
    }

}

struct LongText: View {

    /* Indicates whether the user want to see all the text or not. */
    @State private var expanded: Bool = false

    /* Indicates whether the text has been truncated in its display. */
    @State private var truncated: Bool = false

    private var text: String
    
    private var lineLim: Int

    init(_ text: String , _ lineLim:Int) {
        self.text = text
        self.lineLim = lineLim
    }

    private func determineTruncation(_ geometry: GeometryProxy) {
        // Calculate the bounding box we'd need to render the
        // text given the width from the GeometryReader.
        let total = self.text.boundingRect(
            with: CGSize(
                width: geometry.size.width,
                height: .greatestFiniteMagnitude
            ),
            options: .usesLineFragmentOrigin,
            attributes: [.font: UIFont.systemFont(ofSize: 16)],
            context: nil
        )

        if total.size.height > geometry.size.height {
            self.truncated = true
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(self.text)
                .font(.system(size: 16))
                .lineLimit(self.expanded ? nil : lineLim)
                // see https://swiftui-lab.com/geometryreader-to-the-rescue/,
                // and https://swiftui-lab.com/communicating-with-the-view-tree-part-1/
                .background(GeometryReader { geometry in
                    Color.clear.onAppear {
                        self.determineTruncation(geometry)
                    }
                })

            if self.truncated {
                self.toggleButton
            }
        }
    }

    var toggleButton: some View {
        Button(action: { self.expanded.toggle() }) {
            Text(self.expanded ? "Show less" : "Show more")
                .font(.caption)
        }
    }

}

public extension View {
    func transparentScrolling() -> some View {
        if #available(iOS 16.0, *) {
            return scrollContentBackground(.hidden)
        } else {
            return onAppear {
                UITextView.appearance().backgroundColor = .clear
            }
        }
    }
}

extension Image {
    func centerCropped() -> some View {
        GeometryReader { geo in
            self
            .resizable()
            .scaledToFill()
            .frame(width: geo.size.width, height: geo.size.height)
            .clipped()
        }
    }
}


struct NavigationUtil {
    
    
  static func popToRootView() {
    findNavigationController(viewController: UIApplication.shared.windows.filter { $0.isKeyWindow }.first?.rootViewController)?
      .popToRootViewController(animated: true)
  }
    
   
  static func findNavigationController(viewController: UIViewController?) -> UINavigationController? {
    guard let viewController = viewController else {
      return nil
    }

    if let navigationController = viewController as? UINavigationController {
      return navigationController
    }

    for childViewController in viewController.children {
      return findNavigationController(viewController: childViewController)
    }

    return nil
  }
}


extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape( RoundedCorner(radius: radius, corners: corners) )
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}


/*
 extension String {
     func formatSenderMessageTime(fromFormat: String) -> String?{
         let inputFormatter = DateFormatter()
         inputFormatter.dateFormat = fromFormat
         
         let outputFormatter = DateFormatter()
 //
 //
         if let date = inputFormatter.date(from: self) {
             let currentDate = Date()
             let calendar = Calendar.current

             let components = calendar.dateComponents([.second, .minute, .hour, .day, .weekOfYear, .month, .year], from: date, to: currentDate)
             /*
             if let year = components.year, year > 0 {
                 return "\(year) year\(year == 1 ? "" : "s") ago"
             } else if let month = components.month, month > 0 {
                 return "\(month) month\(month == 1 ? "" : "s") ago"
             } else if let week = components.weekOfYear, week > 0 {
                 return "\(week) week\(week == 1 ? "" : "s") ago"
             } else if let day = components.day, day > 0 {
                 return "\(day) day\(day == 1 ? "" : "s") ago"
             } else if let hour = components.hour, hour > 0 {
                 return "\(hour) hour\(hour == 1 ? "" : "s") ago"
             } else if let minute = components.minute, minute > 0 {
                 return "\(minute) minute\(minute == 1 ? "" : "s") ago"
             } else if let second = components.second, second > 0 {
                 return "\(second) second\(second == 1 ? "" : "s") ago"
             } else {
                 return "Just now"
             }
             
             */
             if let day = components.day, day > 0 && day < 7 {
                 outputFormatter.dateFormat = "EEEE"
                 return outputFormatter.string(from: date)
             }  else if let day = components.day, day > 7 {
                 outputFormatter.dateFormat = "dd/MM/yyyy"
                 return outputFormatter.string(from: date)
             } else {
                 outputFormatter.dateFormat = "hh:mm a"
                 return outputFormatter.string(from: date)
             }
         }
         return nil
     }
 }
 */
