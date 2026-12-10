
import SwiftUI

struct Exercise2View: View
{
    @State var pressed: Bool = false

    var body: some View
    {
        VStack(spacing: 20)
        {
            Text("Light Switch")
                .font(.title)
                .bold()
                .offset(x: -100)

            Excercise2View(pressed: $pressed)
        }
    }
}

struct Excercise2View: View
{
    @Binding var pressed: Bool

    var body: some View
    {
        VStack
        {
            HStack
            {
                Circle()
                    .fill(pressed ? .yellow : .gray)
                    .frame(width: 150, height: 150)

                Spacer()

                Circle()
                    .fill(pressed ? .gray : .yellow)
                    .frame(width: 150, height: 150)
            }

            Text(pressed ? "On" : "Off")
                .font(.title)
                .bold()

            Toggle("Light", isOn: $pressed)
                .padding(.top, 20)
        }
        .padding()
    }
}

#Preview
{
    Exercise2View()
}
