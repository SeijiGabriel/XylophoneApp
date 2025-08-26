
import UIKit
import AVFoundation

class ViewController: UIViewController {

var player: AVAudioPlayer!

override func viewDidLoad() {
    super.viewDidLoad()
}

@IBAction func keyPressed(_ sender: UIButton) {
    
    sender.alpha = 0.5
    if let note = sender.currentTitle {
        playSound(note: note)
    }
    
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
        sender.alpha = 1.0
    }
}

func playSound(note: String) {
            if let url = Bundle.main.url(forResource: note, withExtension: "wav") {
                do {
                    player = try AVAudioPlayer(contentsOf: url)
                    player.play()
                } catch {
                    print("Erro ao reproduzir o som: \(error.localizedDescription)")
                }
            } else {
                print("Arquivo \(note).wav não encontrado no bundle.")
            }
        }
    }


