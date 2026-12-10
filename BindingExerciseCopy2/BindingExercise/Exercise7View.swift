
import SwiftUI

struct Exercise7View: View
{
    @State private var size = "M"
    @State private var quantity = 1
    @State private var extraShot = false

    var body: some View
    {
        VStack(spacing: 20)
        {
            Text("Coffee Order")
                .font(.title)
                .bold()

            Picker("Size", selection: $size)
            {
                Text("S").tag("S")
                Text("M").tag("M")
                Text("L").tag("L")
            }
            .pickerStyle(.segmented)

            Stepper("Quantity: \(quantity)", value: $quantity, in: 1...20)

            Toggle("Extra shot (+$0.75)", isOn: $extraShot)

            Text("Total: $\(total, specifier: "%.2f")")
                .bold()
        }
        .padding()
    }

    var total: Double
    {
        let price: Double

        if size == "S"
        {
            price = 3.0
        }
        else if size == "M"
        {
            price = 4.0
        }
        else
        {
            price = 5.0
        }

        var extraPrice = 0.0

        if extraShot
        {
            extraPrice = 0.75
        }

        return (price + extraPrice) * Double(quantity)
    }
}

#Preview
{
    Exercise7View()
}
