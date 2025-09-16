//
//  ResourceDetail.swift
//  CareershipUX
//
//  Created by Zohaib Benjamin on 06/05/2024.
//

import SwiftUI
import PDFKit
import Foundation

struct ResouceDetails: View {
    @State private var showShareSheet = false
    
    @State private var downloadedFileURL: URL? = URL(string: "https://lmf-bucket.s3.eu-west-2.amazonaws.com/uploads/1715010961105.pdf")
    var pdfURL: URL = URL(string: "https://lmf-bucket.s3.eu-west-2.amazonaws.com/uploads/1715010961105.pdf")!
    @State private var linkSet: Bool = false
    
    @Environment(\.dismiss) var dismiss
    @State private var comment: String = ""
    @GestureState var gestureOffset: CGFloat = 0.0
    @StateObject var viewModel = BlogViewModel()
    @EnvironmentObject var profile: TabBarViewModel
    
    @State private var isLoading = false
    
    init(_ url: String) {
        self.pdfURL =  URL(string: "https://lmf-bucket.s3.eu-west-2.amazonaws.com/uploads/\(url)")!
        self.linkSet = true
    }
    
    var body: some View {
        VStack {
            PDFViewWrapper(url: pdfURL)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            Button(action: {
                self.isLoading = true
                downloadPDF(from: pdfURL) { url in
                    self.isLoading = false
                    if let url = url {
                        self.downloadedFileURL = url
                        self.showShareSheet = true
                    }
                }
            }) {
                Text("Download PDF")
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .padding()
        }
        .overlay{
            if isLoading {
                ShadowedProgressViews()
            }
        }
        .sheet(isPresented: $showShareSheet, content: {
            if let downloadedFileURL = downloadedFileURL {
                ShareSheet(activityItems: [downloadedFileURL])
            }
        })
    }
    
    
}


struct ShareSheet: UIViewControllerRepresentable {
    var activityItems: [Any]
    var applicationActivities: [UIActivity]? = nil

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: activityItems, applicationActivities: applicationActivities)
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

struct PDFViewWrapper: UIViewRepresentable {
    let url: URL
    
    func makeUIView(context: Context) -> PDFView {
        let pdfView = PDFView()
        pdfView.autoScales = true
        return pdfView
    }
    
    func updateUIView(_ pdfView: PDFView, context: Context) {
        DispatchQueue.main.async {
            if let document = PDFDocument(url: url) {
                pdfView.document = document
            }
        }
    }
}

func downloadPDF(from url: URL, completion: @escaping (URL?) -> Void) {
    DispatchQueue.global(qos: .background).async {
        let task = URLSession.shared.downloadTask(with: url) { tempURL, response, error in
            guard let tempURL = tempURL, error == nil else {
                DispatchQueue.main.async {
                    completion(nil)
                }
                return
            }
            
            let fileManager = FileManager.default
            do {
                let documentsURL = try fileManager.url(
                    for: .documentDirectory,
                    in: .userDomainMask,
                    appropriateFor: nil,
                    create: false
                )
                
                var savedURL = documentsURL.appendingPathComponent(url.lastPathComponent)
                
                // Handle file name conflict
                var fileIndex = 1
                let fileExtension = savedURL.pathExtension
                var fileName = savedURL.deletingPathExtension().lastPathComponent
                
                while fileManager.fileExists(atPath: savedURL.path) {
                    fileName = "\(savedURL.deletingPathExtension().lastPathComponent) (\(fileIndex))"
                    savedURL = documentsURL.appendingPathComponent("\(fileName).\(fileExtension)")
                    fileIndex += 1
                }
                
                try fileManager.moveItem(at: tempURL, to: savedURL)
                DispatchQueue.main.async {
                    completion(savedURL)
                }
            } catch {
                print("Error saving file: \(error.localizedDescription)")
                DispatchQueue.main.async {
                    completion(nil)
                }
            }
        }
        task.resume()
    }
}
