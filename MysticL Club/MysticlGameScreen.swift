import Foundation
import SwiftUI

struct MysticlEntryScreen: View {
    @StateObject private var loader: MysticlWebLoader

    init(loader: MysticlWebLoader) {
        _loader = StateObject(wrappedValue: loader)
    }

    var body: some View {
        ZStack {
            MysticlWebViewBox(loader: loader)
                .opacity(loader.state == .finished ? 1 : 0.5)
            switch loader.state {
            case .progressing(let percent):
                MysticlProgressIndicator(value: percent)
            case .failure(let err):
                MysticlErrorIndicator(err: err)
            case .noConnection:
                MysticlOfflineIndicator()
            default:
                EmptyView()
            }
        }
    }
}

private struct MysticlProgressIndicator: View {
    let value: Double
    var body: some View {
        GeometryReader { geo in
            MysticlLoadingOverlay(progress: value)
                .frame(width: geo.size.width, height: geo.size.height)
                .background(Color.black)
        }
    }
}

private struct MysticlErrorIndicator: View {
    let err: String
    var body: some View {
        Text("Ошибка: \(err)").foregroundColor(.red)
    }
}

private struct MysticlOfflineIndicator: View {
    var body: some View {
        Text("Нет соединения").foregroundColor(.gray)
    }
}
