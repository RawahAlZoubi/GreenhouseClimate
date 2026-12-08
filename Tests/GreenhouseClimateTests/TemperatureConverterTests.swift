
import XCTest
@testable import GreenhouseClimate

final class TemperatureConverterTests: XCTestCase {

    // MARK: - Standard Conversion Tests

    func testKelvinToCelsius() {
        let result = TemperatureConverter.kelvinToCelsius(300)

        XCTAssertEqual(result!, 26.85, accuracy: 0.01)
    }

    func testKelvinToFahrenheit() {
        let result = TemperatureConverter.kelvinToFahrenheit(300)

        XCTAssertEqual(result!, 80.33, accuracy: 0.01)
    }

    func testConversionConsistency() {
        let kelvin = 300.0

        let celsius = TemperatureConverter.kelvinToCelsius(kelvin)!
        let fahrenheit = TemperatureConverter.kelvinToFahrenheit(kelvin)!

        let expectedFahrenheit = (celsius * 9 / 5) + 32

        XCTAssertEqual(
            fahrenheit,
            expectedFahrenheit,
            accuracy: 0.01
        )
    }

    // MARK: - Edge Case Tests

    func testAbsoluteZero() {
        let celsius = TemperatureConverter.kelvinToCelsius(0)
        let fahrenheit = TemperatureConverter.kelvinToFahrenheit(0)

        XCTAssertEqual(celsius!, -273.15, accuracy: 0.01)
        XCTAssertEqual(fahrenheit!, -459.67, accuracy: 0.01)
    }

    func testNilTemperature() {
        XCTAssertNil(TemperatureConverter.kelvinToCelsius(nil))
        XCTAssertNil(TemperatureConverter.kelvinToFahrenheit(nil))
    }

    func testBelowAbsoluteZero() {
        XCTAssertNil(TemperatureConverter.kelvinToCelsius(-10))
        XCTAssertNil(TemperatureConverter.kelvinToFahrenheit(-10))
    }

    func testOutOfRangeTemperature() {
        XCTAssertNil(TemperatureConverter.kelvinToCelsius(600))
        XCTAssertNil(TemperatureConverter.kelvinToFahrenheit(600))
    }

    func testInfiniteTemperature() {
        XCTAssertNil(
            TemperatureConverter.kelvinToCelsius(Double.infinity)
        )
    }

    func testNaNTemperature() {
        XCTAssertNil(
            TemperatureConverter.kelvinToCelsius(Double.nan)
        )
    }
}
