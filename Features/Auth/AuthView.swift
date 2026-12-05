import SwiftUI

struct AuthView: View {
    @StateObject private var vm: AuthViewModel

    init(onSuccess: @escaping () -> Void) {
        _vm = StateObject(wrappedValue: AuthViewModel(onSuccess: onSuccess))
    }

//sfd ajkfbhd;qafjb;ajlkwfa

    var body: some View {
        ZStack {
            PortalBackground()
            VStack(spacing: DS.Spacing.md) {
                Spacer()
                Image("AppLogo").resizable().scaledToFit().frame(width: 160).padding(.bottom, DS.Spacing.sm)

                Text("Zaloguj się")
                    .font(.title2.bold())

                Group {
                    TextField("E-mail", text: $vm.email)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .textContentType(.username)
                    SecureField("Hasło", text: $vm.password)
                        .textContentType(.password)
                }
                .padding()
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))

                HStack(spacing: DS.Spacing.md) {
                    PrimaryButton(title: vm.isLoading ? "Logowanie..." : "Zaloguj") { vm.login() }
                        .disabled(vm.isLoading)
                    if vm.biometricsAvailable {
                        Button(action: vm.startBiometricLogin) {
                            Image(systemName: "faceid").font(.title2)
                        }
                        .frame(width: 54, height: 54)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 12))
                    }
                }

                Button("Rejestracja (wkrótce)") { }
                    .foregroundStyle(.secondary)
                Button("Nie pamiętasz hasła? (wkrótce)") { }
                    .foregroundStyle(.secondary)

                Spacer(minLength: 40)
            }
            .padding()
            .alert("Info", isPresented: $vm.showAlert) { Button("OK", role: .cancel) {} } message: { Text(vm.alertMessage) }

            if vm.blurBackground {
                Rectangle().fill(.ultraThinMaterial).ignoresSafeArea()
            }
        }
    }
}
