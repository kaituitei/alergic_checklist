//
//  ContentView.swift
//  alergic_checklist
//

import SwiftUI

struct ContentView: View {
    @State private var selectedImage: UIImage? = nil
    @State private var showCamera = false
    @State private var foundAllergens: [String] = []
    @State private var showResult = false
    @State private var isScanning = false

    var body: some View {
        VStack(spacing: 24) {

            Text("Allergy Scanner")
                .font(.largeTitle)
                .fontWeight(.bold)

            // Image preview
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 300)
                    .cornerRadius(12)
            } else {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.gray.opacity(0.15))
                    .frame(height: 300)
                    .overlay(
                        VStack(spacing: 8) {
                            Image(systemName: "camera.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.gray)
                            Text("Take a photo of the ingredient label")
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                        }
                    )
            }

            // Scan button or loading indicator
            if isScanning {
                ProgressView("Scanning ingredients...")
                    .padding()
            } else {
                Button(action: { showCamera = true }) {
                    Label("Take Photo", systemImage: "camera")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal)

                // Analyse button only shows after image is selected
                if selectedImage != nil {
                    Button(action: runScan) {
                        Label("Check Allergens", systemImage: "magnifyingglass")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                }
            }

            Spacer()
        }
        .padding(.top, 40)
        .sheet(isPresented: $showCamera) {
            ImagePicker(selectedImage: $selectedImage, isPresented: $showCamera, sourceType: .camera)
        }
        .sheet(isPresented: $showResult) {
            ResultView(foundAllergens: foundAllergens, onScanAgain: resetScan)
        }
    }

    // Run OCR then check allergens
    func runScan() {
        guard let image = selectedImage else { return }
        isScanning = true

        recognizeText(from: image) { lines in
            let found = checkAllergen(lines, allergens)
            DispatchQueue.main.async {
                foundAllergens = found
                isScanning = false
                showResult = true
            }
        }
    }

    // Reset everything for next scan
    func resetScan() {
        selectedImage = nil
        foundAllergens = []
        showResult = false
    }
}
