import SwiftUI

struct Excercise2: View
{
    @State var isOn = false

    var body: some View
    {
        VStack
        {
            Text("Light Switch")
                .font(.title)

            HStack
            {
                Circle()
                    .fill(leftBulbColor)
                    .frame(width: 150, height: 150)

                Circle()
                    .fill(rightBulbColor)
                    .frame(width: 150, height: 150)
            }

            HStack
            {
                if isOn
                {
                    Text("ON")
                        .frame(width: 150)
                }
                else
                {
                    Text("OFF")
                        .frame(width: 150)
                }

                if isOn
                {
                    Text("OFF")
                        .frame(width: 150)
                }
                else
                {
                    Text("ON")
                        .frame(width: 150)
                }
            }

            LightSwitch(isOn: $isOn)
        }
        .padding()
    }

    var leftBulbColor: Color
    {
        if isOn
        {
            return .yellow
        }
        else
        {
            return .gray
        }
    }

    var rightBulbColor: Color
    {
        if isOn
        {
            return .gray
        }
        else
        {
            return .yellow
        }
    }
}

struct LightSwitch: View
{
    @Binding var isOn: Bool

    var body: some View
    {
        Toggle("Light Switch", isOn: $isOn)
            .padding()
    }
}

#Preview
{
    Excercise2()
}
