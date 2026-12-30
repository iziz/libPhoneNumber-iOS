import Testing
import libPhoneNumberSwiftCore

@Suite("Mobile dialing")
struct PhoneNumberMobileDialingTests {
    @Test(
        "Numbers are formatted the way they have to be dialed from a mobile phone",
        arguments: [
            // Short numbers keep their national form and cannot be reached from abroad.
            ("911", "US", "US", "911"),
            ("911", "US", "DE", ""),
            ("112", "DE", "DE", "112"),
            ("112", "DE", "US", ""),
            // Colombian landlines no longer take the old 03 prefix.
            ("+576012345678", "CO", "CO", "6012345678"),
            ("+576012345678", "CO", "US", "+576012345678"),
            // Chilean and Uzbek numbers are dialed in international format at home too.
            ("+56221234567", "CL", "CL", "+56221234567"),
            ("+998912345678", "UZ", "UZ", "+998912345678"),
            // Regular numbers.
            ("+16502530000", "US", "US", "+16502530000"),
            ("+4930123456", "DE", "DE", "030123456"),
        ]
    )
    func mobileDialing(number: String, region: String, callingFrom: String, expected: String) throws {
        let util = PhoneNumberUtility.shared
        let parsed = try util.parse(number, defaultRegion: region)

        let formatted = try util.formatForMobileDialing(
            parsed,
            regionCallingFrom: callingFrom,
            withFormatting: false
        )
        #expect(formatted == expected)
    }
}
