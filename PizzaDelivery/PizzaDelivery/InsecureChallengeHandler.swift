

import Foundation
import Kingfisher

final class InsecureChallengeHandler: AuthenticationChallengeResponsible {
    
    private let allowedHosts: Set<String>
    
    init(allowedHosts: [String]) {
        self.allowedHosts = Set(allowedHosts)
    }
    
    func downloader(_ downloader: ImageDownloader,
                    didReceive challenge: URLAuthenticationChallenge,
                    completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
        
        let host = challenge.protectionSpace.host
        guard allowedHosts.contains(host) else {
            completionHandler(.performDefaultHandling, nil)
            return
        }
        
        if let trust = challenge.protectionSpace.serverTrust {
                    completionHandler(.useCredential, URLCredential(trust: trust))
                } else {
                    completionHandler(.cancelAuthenticationChallenge, nil)
            }
        }
}

