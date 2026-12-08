
import Foundation

public struct TemperatureConverter {

    public init() {}

    public static func kelvinToCelsius(_ kelvin: Double?) -> Double? {

        guard let kelvin = kelvin,
              kelvin.isFinite,
              kelvin >= 0,
              kelvin <= 500 else {
            return nil
        }

        return kelvin - 273.15
    }

    public static func kelvinToFahrenheit(_ kelvin: Double?) -> Double? {

        guard let celsius = kelvinToCelsius(kelvin) else {
            return nil
        }

        return (celsius * 9 / 5) + 32
    }
}
