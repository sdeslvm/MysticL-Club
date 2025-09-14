import SwiftUI

// MARK: - Протоколы для улучшения расширяемости

protocol ProgressDisplayable {
    var progressPercentage: Int { get }
}

protocol BackgroundProviding {
    associatedtype BackgroundContent: View
    func makeBackground() -> BackgroundContent
}

// MARK: - Новый стильный экран загрузки

struct MysticlLoadingOverlay: View, ProgressDisplayable {
    let progress: Double
    @State private var animateGradient = false
    var progressPercentage: Int { Int(progress * 100) }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                AnimatedGradientBackground()
                    .ignoresSafeArea()
                VStack(spacing: 36) {
                    Spacer()
                    VStack(spacing: 18) {
                        Text("Loading")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color.cyan, Color.purple, Color.blue],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .shadow(color: .cyan.opacity(0.3), radius: 8, y: 2)
                        Text("\(progressPercentage)%")
                            .font(.system(size: 48, weight: .heavy, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color.white, Color.cyan, Color.purple],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .shadow(color: .purple.opacity(0.25), radius: 10, y: 4)
                    }
                    MysticlProgressBar(value: progress)
                        .frame(width: geo.size.width * 0.6, height: 16)
                        .padding(.top, 12)
                    Spacer()
                }
                .frame(width: geo.size.width, height: geo.size.height)
            }
        }
    }
}

// MARK: - Анимированный градиентный фон

struct AnimatedGradientBackground: View {
    @State private var animate = false

    var body: some View {
        LinearGradient(
            colors: [
                Color.cyan.opacity(0.7),
                Color.purple.opacity(0.7),
                Color.blue.opacity(0.7),
                Color.mint.opacity(0.7)
            ],
            startPoint: animate ? .topLeading : .bottomTrailing,
            endPoint: animate ? .bottomTrailing : .topLeading
        )
        .animation(
            Animation.easeInOut(duration: 3.5).repeatForever(autoreverses: true),
            value: animate
        )
        .onAppear { animate = true }
        .blur(radius: 60)
    }
}

// MARK: - Новый неоновый прогресс-бар

struct MysticlProgressBar: View {
    let value: Double
    @State private var shimmerX: CGFloat = -0.5

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [Color(.sRGB, white: 0.13, opacity: 0.9), Color(.sRGB, white: 0.22, opacity: 0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .shadow(color: .black.opacity(0.25), radius: 8, y: 2)
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.cyan,
                                Color.blue,
                                Color.purple,
                                Color.mint
                            ],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: max(geo.size.width * value, 8), height: geo.size.height)
                    .shadow(color: Color.cyan.opacity(0.5), radius: 12, y: 0)
                    .overlay(
                        Capsule()
                            .fill(
                                LinearGradient(
                                    colors: [Color.white.opacity(0.7), Color.clear],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(height: geo.size.height * 0.5)
                            .offset(y: geo.size.height * 0.1)
                    )
                // Анимированный блеск
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [Color.white.opacity(0.7), Color.clear],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: geo.size.width * 0.18, height: geo.size.height)
                    .offset(x: shimmerX * geo.size.width)
                    .opacity(value > 0.05 ? 1 : 0)
                    .animation(
                        Animation.linear(duration: 1.5).repeatForever(autoreverses: false),
                        value: shimmerX
                    )
            }
            .onAppear {
                shimmerX = -0.5
                DispatchQueue.main.async {
                    withAnimation {
                        shimmerX = 1.2
                    }
                }
            }
        }
    }
}

// MARK: - Превью

#Preview("Mysticl Loading") {
    MysticlLoadingOverlay(progress: 0.42)
}
