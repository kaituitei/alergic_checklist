//
//  TextRecognizer.swift
//  alergic_checklist
//

import Vision
import UIKit

func recognizeText(from image: UIImage, completion: @escaping ([String]) -> Void) {
    
    // Convert UIImage to CGImage (Vision framework needs this format)
    guard let cgImage = image.cgImage else {
        completion([])
        return
    }
    
    // Create the text recognition request
    let request = VNRecognizeTextRequest { request, error in
        
        // If something went wrong, return empty array
        if let error = error {
            print("OCR error: \(error)")
            completion([])
            return
        }
        
        // Pull out all the recognized text observations
        guard let observations = request.results as? [VNRecognizedTextObservation] else {
            completion([])
            return
        }
        
        // Extract the top candidate string from each observation
        let recognizedStrings = observations.compactMap { observation in
            observation.topCandidates(1).first?.string
        }
        
        completion(recognizedStrings)
    }
    
    // Set recognition level — accurate is slower but much better
    request.recognitionLevel = .accurate
    
    // Tell Vision to also look for Thai text
    request.recognitionLanguages = ["th", "en"]
    
    // Run the request
    let handler = VNImageRequestHandler(cgImage: cgImage, options: [:])
    
    DispatchQueue.global(qos: .userInitiated).async {
        do {
            try handler.perform([request])
        } catch {
            print("Failed to perform OCR: \(error)")
            completion([])
        }
    }
}
