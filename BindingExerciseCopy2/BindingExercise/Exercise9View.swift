
import SwiftUI

struct Exercise9View: View
{
    @AppStorage("darkMode") var darkMode = false
    @AppStorage("fontSize") var fontSize = "Medium"
    @AppStorage("lockTime") var lockTime = 5

    var body: some View
    {
        VStack(spacing: 20)
        {
            Text("Settings")
                .font(.title)

            Toggle("Dark mode", isOn: $darkMode)

            Picker("Font size", selection: $fontSize)
            {
                Text("Small").tag("Small")
                Text("Medium").tag("Medium")
                Text("Large").tag("Large")
            }
            .pickerStyle(.segmented)

            Text("Sample text")
                .font(.system(size: getFontSize()))

            Stepper("Auto-lock: \(lockTime) min", value: $lockTime, in: 1...30)
        }
        .padding()
        .preferredColorScheme(darkMode ? .dark : .light)
    }

    func getFontSize() -> CGFloat
    {
        if fontSize == "Small"
        {
            return 14
        }
        else if fontSize == "Large"
        {
            return 28
        }
        else
        {
            return 20
        }
    }
}

#Preview
{
    Exercise9View()
}
