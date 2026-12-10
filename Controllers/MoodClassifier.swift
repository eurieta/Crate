import Foundation
import SwiftUI
import CoreML
import NaturalLanguage
import Observation

// Handles the machine-learning mood predictions
@Observable
class MoodClassifier
{
    // Stores the predicted mood and confidence
    var prediction = ""
    var confidence = 0.0

    // The CoreML model and text predictor
    private var model: MLModel?
    private var predictor: NLModel?

    // Load the trained model when this class is created
    init()
    {
        do
        {
            let configuration = MLModelConfiguration()

            // Load the model created with Create ML
            let loadedModel = try CrateMoodClassifier(
                configuration: configuration
            ).model
            model = loadedModel

            // Prepare the model to classify text
            predictor = try NLModel(mlModel: loadedModel)

        } catch
        {
            print("Could not load mood model: \(error)")
        }
    }

    // Analyze a review and predict its mood
    func predict(_ text: String)
    {
        guard let predictor = predictor else
        {
            prediction = "Model unavailable"
            confidence = 0
            return
        }

        // Get the predicted mood
        prediction = predictor.predictedLabel(for: text) ?? ""

        // Get the confidence score
        let results = predictor.predictedLabelHypotheses(
            for: text,
            maximumCount: 1
        )

        confidence = results[prediction] ?? 0
    }
}
