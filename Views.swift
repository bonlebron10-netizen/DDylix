import SwiftUI

// Datos de prueba: todavía no hay conexión con ningún servidor.
struct Player: Identifiable {
    let id: Int
    let name: String
    let usesReSA: Bool
    let autoAim: Int // 1 activado, 0 desactivado, -1 desconocido

    var status: String {
        if !usesReSA { return "ReSA no detectado" }
        switch autoAim {
        case 1: return "Auto Aim activado"
        case 0: return "Auto Aim desactivado"
        default: return "Auto Aim desconocido"
        }
    }
}

let demoPlayers = [
    Player(id: 0, name: "Carlos_Vega", usesReSA: true, autoAim: 0),
    Player(id: 1, name: "Luna_Reyes", usesReSA: true, autoAim: 1),
    Player(id: 2, name: "Mike_Stone", usesReSA: true, autoAim: -1),
    Player(id: 3, name: "Ana_Cruz", usesReSA: false, autoAim: -1),
]

struct RootView: View {
    var body: some View {
        TabView {
            Screen(title: "DYLIX") { HomeView() }
                .tabItem { Label("Inicio", systemImage: "house.fill") }
            Screen(title: "Jugadores") { PlayersView() }
                .tabItem { Label("Jugadores", systemImage: "person.2.fill") }
            Screen(title: "Protección") { ProtectionView() }
                .tabItem { Label("Protección", systemImage: "shield.fill") }
            Screen(title: "Ajustes") { SettingsView() }
                .tabItem { Label("Ajustes", systemImage: "gearshape.fill") }
        }
    }
}

struct Screen<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    content
                    Text("Modo demostración: los datos son de prueba.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
                .padding()
            }
            .background(Theme.background)
            .navigationTitle(title)
        }
    }
}

struct Card<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 8) { content }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Theme.card, in: RoundedRectangle(cornerRadius: 16))
    }
}

struct HomeView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Servidor de prueba").font(.title2.bold())
            Label("Sin conexión real", systemImage: "antenna.radiowaves.left.and.right.slash")
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .background(
            LinearGradient(colors: [Theme.purple, Theme.blue],
                           startPoint: .topLeading, endPoint: .bottomTrailing),
            in: RoundedRectangle(cornerRadius: 22))
        Card {
            LabeledContent("Jugadores", value: "\(demoPlayers.count)")
            LabeledContent("Con ReSA", value: "\(demoPlayers.filter { $0.usesReSA }.count)")
            LabeledContent("Con Auto Aim", value: "\(demoPlayers.filter { $0.autoAim == 1 }.count)")
        }
    }
}

struct PlayersView: View {
    var body: some View {
        ForEach(demoPlayers) { player in
            Card {
                Text(player.name).font(.headline)
                Text(player.status)
                    .foregroundStyle(player.autoAim == 1 ? Color.orange : Theme.blue)
            }
        }
    }
}

struct ProtectionView: View {
    @State private var blockAutoAim = false

    var body: some View {
        Card {
            Toggle("Prohibir Auto Aim", isOn: $blockAutoAim)
            Text("En esta versión el interruptor no cambia nada en ningún servidor.")
                .font(.footnote).foregroundStyle(.secondary)
        }
        Card {
            Text("Límite de la detección").font(.headline)
            Text("Solo se muestra lo que informa la app oficial ReSA. No detecta todos los clientes modificados.")
        }
    }
}

struct SettingsView: View {
    var body: some View {
        Card {
            LabeledContent("Versión", value: "0.1")
            LabeledContent("Servidor", value: "Sin configurar")
        }
    }
}
