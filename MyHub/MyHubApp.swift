import SwiftUI

@main
struct MyHubApp: App {
    var body: some Scene {
        WindowGroup {
            TabView {
                HomeView()
                    .tabItem { Label("Home", systemImage: "house") }
                CardsView()
                    .tabItem { Label("Cards", systemImage: "rectangle.on.rectangle") }
            }
        }
    }
}

struct HomeView: View {
    @AppStorage("launchCount") private var launchCount = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 64))
                    .foregroundStyle(.green)
                Text("It works!").font(.largeTitle.bold())
                Text("Opened \(launchCount) times")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("MyHub")
            .onAppear { launchCount += 1 }
        }
    }
}

struct Card: Identifiable {
    let id = UUID()
    let front: String
    let pinyin: String
    let back: String
}

struct CardsView: View {
    private let cards = [
        Card(front: "你好", pinyin: "nǐ hǎo", back: "hello"),
        Card(front: "谢谢", pinyin: "xiè xie", back: "thank you"),
        Card(front: "跑步", pinyin: "pǎo bù", back: "to run"),
        Card(front: "学习", pinyin: "xué xí", back: "to study"),
    ]
    @State private var index = 0
    @State private var flipped = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                let card = cards[index]
                VStack(spacing: 8) {
                    Text(card.front).font(.system(size: 56))
                    if flipped {
                        Text(card.pinyin).font(.title2)
                        Text(card.back).foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, minHeight: 220)
                .background(RoundedRectangle(cornerRadius: 20).fill(.thinMaterial))
                .onTapGesture { flipped.toggle() }

                Button("Next") {
                    index = (index + 1) % cards.count
                    flipped = false
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Cards")
        }
    }
}
