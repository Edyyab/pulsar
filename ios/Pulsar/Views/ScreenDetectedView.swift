import SwiftUI

struct ScreenDetectedView: View {
    @EnvironmentObject var model: AppModel

    var body: some View {
        VStack(spacing: 24) {
            ReportHeader(title: "Verification Report", leading: HeaderButton(systemName: "xmark") { model.backToStart() })
            Spacer()
            Image(systemName: "iphone.slash")
                .font(.system(size: 56, weight: .regular)).foregroundStyle(Theme.bad)
                .frame(maxWidth: .infinity, alignment: .leading)
            VStack(alignment: .leading, spacing: 12) {
                Headline("Not a human.")
                Text("A screen was held up to the front camera. A real face has centimetres of depth; this one was flat.")
                    .font(.system(size: 16, weight: .regular))
                    .foregroundStyle(Theme.muted).fixedSize(horizontal: false, vertical: true)
                if let r = model.screenRelief {
                    Label(String(format: "Face depth %.1f mm · a real face is about 35–45 mm", r * 1000), systemImage: "cube.transparent")
                        .font(.system(size: 13, weight: .medium)).foregroundStyle(Theme.bad)
                }
            }
            Spacer()
            PrimaryButton(title: "Back") { model.backToStart() }
        }
        .padding(.horizontal, 20).padding(.top, 12).padding(.bottom, 20)
    }
}
