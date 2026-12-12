import Foundation

enum Constants {
    
    static let bpmRange = 60...150
}

class AppStateManager {

    var playModeKey: PitchClass
    var identifyAdvancedChords: Bool
    
    init() {
        let defaultPlayModeKey = UserDefaults.standard.string(forKey: "playModeKey") ?? "C"
        playModeKey = PitchClass(rawValue: defaultPlayModeKey) ?? .C
        
        identifyAdvancedChords = UserDefaults.standard.bool(forKey: "identifyAdvancedChords")
    }
    
    func setPlayModeKey(_ content: String) {
        playModeKey = PitchClass(rawValue: content) ?? .C
    }
    
    func setidentifyAdvancedChords(_ value: Bool) {
        identifyAdvancedChords = value
    }

}
