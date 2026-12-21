import SwiftUI
import UniformTypeIdentifiers

struct ImportedIPA: Identifiable {
    let id = UUID()
    let name: String
    let url: URL
    let size: Int64
}

struct ContentView: View {
    @State private var selectedTab = "Sign"
    @State private var showingImporter = false
    @State private var importedIPAs: [ImportedIPA] = []
    @State private var statusMessage: String?
    private let accent = Color(red: 0.42, green: 0.36, blue: 1.0)
    private let tabs = [("Sign", "signature"), ("Library", "square.grid.2x2"), ("Certificates", "checkmark.seal"), ("Settings", "gearshape")]

    var body: some View {
        ZStack {
            Color(red: 0.035, green: 0.04, blue: 0.065).ignoresSafeArea()
            VStack(spacing: 0) {
                header
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 22) {
                        if selectedTab == "Sign" { signScreen }
                        else if selectedTab == "Library" { libraryScreen }
                        else if selectedTab == "Certificates" { certificatesScreen }
                        else { settingsScreen }
                    }.padding(.horizontal, 20).padding(.top, 22).padding(.bottom, 28)
                }
                tabBar
            }
        }
        .fileImporter(isPresented: $showingImporter, allowedContentTypes: [UTType(filenameExtension: "ipa") ?? .data], allowsMultipleSelection: true, onCompletion: handleImport)
        .alert("ORIX", isPresented: Binding(get: { statusMessage != nil }, set: { if !$0 { statusMessage = nil } })) {
            Button("OK", role: .cancel) { statusMessage = nil }
        } message: { Text(statusMessage ?? "") }
    }

    private var header: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 13).fill(LinearGradient(colors: [accent, Color(red: 0.25, green: 0.2, blue: 0.72)], startPoint: .topLeading, endPoint: .bottomTrailing))
                Image(systemName: "shippingbox.fill").font(.system(size: 18, weight: .bold)).foregroundStyle(.white)
            }.frame(width: 42, height: 42)
            VStack(alignment: .leading, spacing: 2) {
                Text("OrixSign").font(.system(size: 21, weight: .black, design: .rounded)).tracking(1.4)
                Text("IPA SIGNER").font(.system(size: 9, weight: .bold)).tracking(2.1).foregroundStyle(.white.opacity(0.45))
            }
            Spacer()
            Circle().fill(Color.green).frame(width: 7, height: 7)
            Text("LOCAL").font(.system(size: 10, weight: .bold)).tracking(1.2).foregroundStyle(.white.opacity(0.5))
        }.padding(.horizontal, 20).padding(.top, 12).padding(.bottom, 14)
    }

    private var signScreen: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Your signing workspace").font(.system(size: 27, weight: .bold, design: .rounded))
                Text("Import an IPA and prepare it for legitimate signing with your own certificate.")
                    .font(.system(size: 14)).foregroundStyle(.white.opacity(0.55)).fixedSize(horizontal: false, vertical: true)
            }
            Button { showingImporter = true } label: {
                VStack(spacing: 14) {
                    Image(systemName: "arrow.down.doc.fill").font(.system(size: 28, weight: .medium))
                    Text("Import IPA").font(.system(size: 17, weight: .bold))
                    Text("Choose one or more .ipa files from Files").font(.system(size: 12)).foregroundStyle(.white.opacity(0.58))
                }.foregroundStyle(.white).frame(maxWidth: .infinity).padding(.vertical, 30)
                    .background(RoundedRectangle(cornerRadius: 22).fill(accent.opacity(0.18)))
                    .overlay(RoundedRectangle(cornerRadius: 22).stroke(accent.opacity(0.65), style: StrokeStyle(lineWidth: 1.2, dash: [6, 5]))
                )
            }.buttonStyle(.plain)
            HStack {
                Text("RECENT IMPORTS").font(.system(size: 11, weight: .bold)).tracking(1.5).foregroundStyle(.white.opacity(0.5))
                Spacer()
                Text("\(importedIPAs.count) FILES").font(.system(size: 10, weight: .bold)).foregroundStyle(.white.opacity(0.35))
            }
            if importedIPAs.isEmpty { emptyState } else { ForEach(importedIPAs) { ipaRow($0) } }
            infoCard
        }
    }

    private var emptyState: some View {
        VStack(spacing: 9) {
            Image(systemName: "doc.zipper").font(.system(size: 25)).foregroundStyle(.white.opacity(0.3))
            Text("No IPA files yet").font(.system(size: 14, weight: .semibold))
            Text("Imported apps will appear here.").font(.system(size: 12)).foregroundStyle(.white.opacity(0.4))
        }.frame(maxWidth: .infinity).padding(.vertical, 27)
            .background(Color.white.opacity(0.035), in: RoundedRectangle(cornerRadius: 17))
    }

    private func ipaRow(_ ipa: ImportedIPA) -> some View {
        HStack(spacing: 12) {
            Image(systemName: "app.dashed").font(.system(size: 20)).foregroundStyle(accent).frame(width: 42, height: 42).background(accent.opacity(0.14), in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 4) {
                Text(ipa.name).font(.system(size: 14, weight: .semibold)).lineLimit(1)
                Text(ByteCountFormatter.string(fromByteCount: ipa.size, countStyle: .file)).font(.system(size: 11)).foregroundStyle(.white.opacity(0.42))
            }
            Spacer()
            Image(systemName: "checkmark.circle.fill").foregroundStyle(.green)
        }.padding(13).background(Color.white.opacity(0.045), in: RoundedRectangle(cornerRadius: 15))
    }

    private var infoCard: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "info.circle.fill").foregroundStyle(accent).font(.system(size: 17))
            VStack(alignment: .leading, spacing: 5) {
                Text("Signing status").font(.system(size: 13, weight: .bold))
                Text("IPA import is ready. Cryptographic signing requires a valid Apple signing certificate and matching provisioning profile. OrixSign will never label an unsigned file as signed.")
                    .font(.system(size: 12)).foregroundStyle(.white.opacity(0.52)).fixedSize(horizontal: false, vertical: true)
            }
        }.padding(15).background(Color.white.opacity(0.045), in: RoundedRectangle(cornerRadius: 16))
    }

    private var libraryScreen: some View {
        VStack(alignment: .leading, spacing: 16) {
            pageTitle("App Library", subtitle: "Your imported IPA files")
            if importedIPAs.isEmpty { emptyState } else { ForEach(importedIPAs) { ipaRow($0) } }
            Button { showingImporter = true } label: {
                Label("Import another IPA", systemImage: "plus").font(.system(size: 14, weight: .semibold))
                    .frame(maxWidth: .infinity).padding(15).background(accent, in: RoundedRectangle(cornerRadius: 14))
            }.buttonStyle(.plain)
        }
    }

    private var certificatesScreen: some View {
        VStack(alignment: .leading, spacing: 16) {
            pageTitle("Certificates", subtitle: "Signing identities and provisioning profiles")
            VStack(alignment: .leading, spacing: 12) {
                Label("Signing identity", systemImage: "person.badge.key.fill").font(.system(size: 15, weight: .bold))
                Text("No certificate imported").font(.system(size: 14, weight: .semibold))
                Text("A valid .p12 certificate and its password are required for signing. Provisioning profiles must match the app identifier and certificate.")
                    .font(.system(size: 12)).foregroundStyle(.white.opacity(0.5))
                Text("CERTIFICATE IMPORT — COMING NEXT").font(.system(size: 9, weight: .bold)).tracking(1.2).foregroundStyle(accent)
            }.padding(17).frame(maxWidth: .infinity, alignment: .leading).background(Color.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 18))
        }
    }

    private var settingsScreen: some View {
        VStack(alignment: .leading, spacing: 16) {
            pageTitle("Settings", subtitle: "OrixSign preferences")
            HStack { Text("Version"); Spacer(); Text("0.1.0 · Foundation").foregroundStyle(.white.opacity(0.5)) }
                .padding(16).background(Color.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 14))
            Text("Files stay on your device unless a future feature explicitly says otherwise.").font(.system(size: 12)).foregroundStyle(.white.opacity(0.45))
        }
    }

    private func pageTitle(_ title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title).font(.system(size: 27, weight: .bold, design: .rounded))
            Text(subtitle).font(.system(size: 13)).foregroundStyle(.white.opacity(0.5))
        }
    }

    private var tabBar: some View {
        HStack(spacing: 0) {
            ForEach(tabs, id: \.0) { tab in
                Button { selectedTab = tab.0 } label: {
                    VStack(spacing: 6) {
                        Image(systemName: tab.1).font(.system(size: 17, weight: .semibold))
                        Text(tab.0).font(.system(size: 10, weight: .semibold))
                    }.foregroundStyle(selectedTab == tab.0 ? accent : .white.opacity(0.38))
                        .frame(maxWidth: .infinity).padding(.top, 13).padding(.bottom, 9)
                }.buttonStyle(.plain)
            }
        }.background(Color(red: 0.055, green: 0.06, blue: 0.09))
            .overlay(alignment: .top) { Rectangle().fill(Color.white.opacity(0.07)).frame(height: 1) }
    }

    private func handleImport(_ result: Result<[URL], Error>) {
        switch result {
        case .success(let urls):
            for url in urls {
                let access = url.startAccessingSecurityScopedResource()
                defer { if access { url.stopAccessingSecurityScopedResource() } }
                let values = try? url.resourceValues(forKeys: [.fileSizeKey])
                importedIPAs.insert(ImportedIPA(name: url.lastPathComponent, url: url, size: Int64(values?.fileSize ?? 0)), at: 0)
            }
        case .failure(let error):
            statusMessage = "Could not import file: \(error.localizedDescription)"
        }
    }
}
