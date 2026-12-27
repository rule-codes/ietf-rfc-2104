import Testing

enum Wycheproof {

    static let repository = "https://github.com/C2SP/wycheproof"
    static let commit = "cb2308fa39a7451e03405ef4796d62dc9924d82d"
    static let licence = "Apache-2.0, a copy in Fixtures/Wycheproof LICENSE"

    enum Result: Sendable {
        case valid
        case invalid
        case acceptable
    }

    struct Test: Sendable, CustomTestStringConvertible {
        let id: Int
        let comment: String
        let key: String
        let message: String
        let tag: String
        let result: Result

        var testDescription: String { "\(id): \(comment)" }
    }

    static let sha1: [Test] = [
        Test(
            id: 1,
            comment: "empty message",
            key: "06c0dcdc16ff81dce92807fa2c82b44d28ac178a",
            message: "",
            tag: "7d91d1b4748077b28911b4509762b6df24365810",
            result: .valid
        ),
        Test(
            id: 2,
            comment: "short message",
            key: "4cd64efdb76df5a85dce3d347012cad06b0c3db4",
            message: "6c",
            tag: "6d3d37af55c75d872d2da07b9b907ba22ad487d4",
            result: .valid
        ),
        Test(
            id: 3,
            comment: "short message",
            key: "52e1995025297fe7b793dc8e1e4f7d312fee2700",
            message: "29df",
            tag: "82cb24bfa38fbdc91d1eea2d2dc1ce6e60ff881e",
            result: .valid
        ),
        Test(
            id: 4,
            comment: "short message",
            key: "f3edfa003d89c4e2a6422e77a01b8adbd7ac26e4",
            message: "b015b7",
            tag: "cb244ca6ad233947378436076fbfd20c9c8b842b",
            result: .valid
        ),
        Test(
            id: 5,
            comment: "short message",
            key: "4b07ed4e0c8ddaa1f76cf0010728679c8857e18b",
            message: "3b2c1afe",
            tag: "924125532e6b625e7c5a8dcd1614e04334c067cd",
            result: .valid
        ),
        Test(
            id: 6,
            comment: "short message",
            key: "7f532c8ec83cb21dc98af7734c64f5fd9167ec30",
            message: "a33c6f9826",
            tag: "0d25bc40f60fbed36d8d7a1045ffa60d88484d56",
            result: .valid
        ),
        Test(
            id: 7,
            comment: "short message",
            key: "99e60c1fc0cb3e6ed836619775e37bf15b2cb93f",
            message: "b129bb88ceaa",
            tag: "6924d833a3e74b48f991e6c44173565fdf8c7470",
            result: .valid
        ),
        Test(
            id: 8,
            comment: "short message",
            key: "53845f10344b7f39eddbd3e44231fa802d7e1aca",
            message: "c6f5b1cee31033",
            tag: "fd4b28273d3ee8cc24de2d8dad23ad4f355240c7",
            result: .valid
        ),
        Test(
            id: 9,
            comment: "short message",
            key: "e3220700ce24a010cf623f60891e4f298ff26b11",
            message: "c97afb5063a9dd0d",
            tag: "383b103ce9054cb74a0431d16da99d8233e94fc2",
            result: .valid
        ),
        Test(
            id: 10,
            comment: "short message",
            key: "466c061ddcf3d9b285a2900f8725971b733f850f",
            message: "89024ceda7de3c114e",
            tag: "1b81f1127635233383b6ea5ba8fd68eb5112ef0a",
            result: .valid
        ),
        Test(
            id: 11,
            comment: "short message",
            key: "a81f9f51b041ff29b8d705bb408f854ccbd7e5ab",
            message: "032d866a270762cbae24",
            tag: "b72ba0c89d010215a8f280616acbd8640fe86cec",
            result: .valid
        ),
        Test(
            id: 12,
            comment: "short message",
            key: "e60d0b14886fe6fa2c839329204d84d81026b7ab",
            message: "fda7f48c11101255e02c8d",
            tag: "2be7bb541cede978f541e2cac0ab6451060e3e83",
            result: .valid
        ),
        Test(
            id: 13,
            comment: "short message",
            key: "c090ef122a29348740ccd571d98407764b2adaac",
            message: "d1fe3dfa80ade7087efabb52",
            tag: "e6c1e0c3ebb7750d66a50b6abccfdef9c2599008",
            result: .valid
        ),
        Test(
            id: 14,
            comment: "short message",
            key: "564a56290e1aea0522f19088a88ab4dce4c7cdf2",
            message: "4213bd3cdaebbb1ec1cc81866a",
            tag: "6d1d5808c085ad512487debb57fb93514b205075",
            result: .valid
        ),
        Test(
            id: 15,
            comment: "short message",
            key: "f898459d272fd5e43b062156f44958d85d97ea3f",
            message: "5e86b05522eb65a4fb7b932cecd5",
            tag: "b778f421c2d1e2701e75da6bd1bc65379b80e879",
            result: .valid
        ),
        Test(
            id: 16,
            comment: "short message",
            key: "7d5cc53f464e759438ee90b47f2fe67aa83d6b52",
            message: "9f38ea80122b40f742a00c2e83e085",
            tag: "c80ce6d33fe868432c262766fd23bf431e313882",
            result: .valid
        ),
        Test(
            id: 17,
            comment: "",
            key: "33e9140175519b2f1619b44848331763c756fad4",
            message: "7de0fccc83b51c29e5eb1b658c102438",
            tag: "34de6b8f479523870b8f905684672617669b0607",
            result: .valid
        ),
        Test(
            id: 18,
            comment: "",
            key: "0ef29e7c961da37afaea8182f28738d22c340232",
            message: "165bb8e5c6f0a3ae40946dc807aee84645",
            tag: "78e6fa53ec213e9019d47ee7529d963a8a252942",
            result: .valid
        ),
        Test(
            id: 19,
            comment: "",
            key: "203cfad921e605c80d7aa8b64d3bf18328b7a7a0",
            message: "d289c7cd10d996d5daca1410c37815b237f74929588c5ae4",
            tag: "27d96da41895bf53d150ac15e7c31853f56ae363",
            result: .valid
        ),
        Test(
            id: 20,
            comment: "",
            key: "8eb7416efd0c73c86b91df0d58891fdb738f40df",
            message: "b415cb7cd384a1035d2bac1f7b96ae858dfd44c467030f304e817d11b9f9c606",
            tag: "24cb16323b7ec47e3add8f55cb9920aa7c1655de",
            result: .valid
        ),
        Test(
            id: 21,
            comment: "long message",
            key: "6fbb3c55e935e0a002c170a9122f1f7037bc0c59",
            message: "36ac9a8cf0223ccf5d9048be9a65df4a1f40aaa857ce13d621f601bdee1fbe803171002d1fa634a1977dc23d9aa8fd",
            tag: "e2fe8b343cef4b9754308408930526159537ecc8",
            result: .valid
        ),
        Test(
            id: 22,
            comment: "long message",
            key: "e40f6206105f7800a1f190602bb6dde8057c3a87",
            message: "10463b771fa586c5ed5c1f6488d793299db40fdd4f3e53334ae3ff8e09e5a879da06eb46d210ee0af0c8251e6c07aa1d",
            tag: "b5dfce5998d2e321800e0e42762e62ec7a81448f",
            result: .valid
        ),
        Test(
            id: 23,
            comment: "long message",
            key: "f04cc641ff67aba4ac2d17e6a042b6ccf86ae1d2",
            message: "73c179acc26ffd0710b6cb3f73570702c9c059bf685614bb0ba7973ab875ff882d9aeecea4ef452c8893224472cfa5b61c",
            tag: "b7d1e63fae54638082a9cb58c69fac9efcbee174",
            result: .valid
        ),
        Test(
            id: 24,
            comment: "long message",
            key: "f61c1a878550d27aa459b3016b31731b89630d36",
            message:
                "82b378d40ca04ad478a980d7b46e56c9967bc4e110a7add8bcbda411c12de384f41324e9df888d81702ff2b9e8752986ba081363eacc2e396f6b5fb01bf842358f0145d569d34fb3b4e24ee9dc9103284d743c52ea8661504b2db42f221b6d49b605fde34aa555e33ab0a140f61f3cda",
            tag: "e688199489c9d3938f2e33d7cb3fc81bad4ffb8c",
            result: .valid
        ),
        Test(
            id: 25,
            comment: "long message",
            key: "8c29eb661fb633087f2452d057f98d553d2846f1",
            message:
                "021b968c4ce337595154d90e44229980f0e2b64776f562ea25b24881637b44375bde65e5f9418bf163e2aacd37bd10319729ac596615a35cb632e0ffc316936a68acf4c7ae3ad36026124cee6d204f10432f08157cc32c5f4bcadaee67bd42bbeb826a9e9c8af9f554f7419fb265338d22bae2190bb644b32fe9bb6a2287aa",
            tag: "f940df33b09965a3118c847c2ae1591690d0405f",
            result: .valid
        ),
        Test(
            id: 26,
            comment: "long message",
            key: "6316298f3aadadc664eda2cedf17669bc80d44ae",
            message:
                "bab807df54c009610a5c3f1e81605f6bf7d76b299d7ebdefa70f5e2e0b979011d191ead39c3bbe5dd2658347eb172950a1e03a01552bb38add33bac832b7177a77b08eb11cc1afe3ae84daffe4c4e88bc441e54e4dcbae3e0d5639f635228d811f0a043b13d5c91899c26bce2da2ddabd21b2ee668a21b454928915d6585408d",
            tag: "23b9a6d6a9c7cef6dce537722f4557b65dcdde99",
            result: .valid
        ),
        Test(
            id: 27,
            comment: "long message",
            key: "f291696bf4f9655a00c9a2382bd1487342358714",
            message:
                "32a650b5307d94b23139be64d470ef1492d57ca7af98205bf9bce8854ba8f5204880b2e9d58ddbe2e7bb21e6e0673f5e1a39f505909227475e41c1d59c73a933b13f4b07a75cb9f3279cc3bf61a6c09e3b9f755907491b9e745bfda58ad4e2304ff7525b41507a51a2fd664a2ee98cea00148a3663d77c47beb055bd45e7df48f6a0ce66c0a2d9a848761a4575d195d74eef5bb78c0993557a25ad7ca32e0a96b2518d9d8a180f357402a44217f1e36a9138c0909faffd0e9a907048584bb03a4e06fc69c463f39542dd2c7c81467d3728481bbf6bb60259604aa33a2d4c6195012fdc7aec99e2175aeb2d0c1f680964d63ee11418cd4d26e77ec131108417",
            tag: "3346bf23e52231a4aed773fd73e58d918580ede5",
            result: .valid
        ),
        Test(
            id: 28,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "07e8ad50fc1035823661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 29,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e5641600cedd7e12063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 30,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "04e8ad50fc1035823661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 31,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e6641600cedd7e12063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 32,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "86e8ad50fc1035823661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 33,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "64641600cedd7e12063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 34,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e9ad50fc1035823661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 35,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4651600cedd7e12063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 36,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8add0fc1035823661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 37,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641680cedd7e12063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 38,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fd1035823661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 39,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cfdd7e12063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 40,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fe1035823661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 41,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600ccdd7e12063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 42,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035023661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 43,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e92063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 44,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823761d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 45,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12073deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 46,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc103582b661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 47,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12863deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 48,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823641d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 49,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12061deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 50,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823661d879e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 51,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063debea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 52,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823661d979e3968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 53,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063deaea0688785f56113520",
            result: .invalid
        ),
        Test(
            id: 54,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823661d979e0968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 55,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063deaea0588785f56113520",
            result: .invalid
        ),
        Test(
            id: 56,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823661d97962968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 57,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063deaea8788785f56113520",
            result: .invalid
        ),
        Test(
            id: 58,
            comment: "Flipped bit 152 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823661d979e2968968cecd03d8",
            result: .invalid
        ),
        Test(
            id: 59,
            comment: "Flipped bit 152 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063deaea0788785f56113521",
            result: .invalid
        ),
        Test(
            id: 60,
            comment: "Flipped bit 153 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823661d979e2968968cecd03db",
            result: .invalid
        ),
        Test(
            id: 61,
            comment: "Flipped bit 153 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063deaea0788785f56113522",
            result: .invalid
        ),
        Test(
            id: 62,
            comment: "Flipped bit 158 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823661d979e2968968cecd0399",
            result: .invalid
        ),
        Test(
            id: 63,
            comment: "Flipped bit 158 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063deaea0788785f56113560",
            result: .invalid
        ),
        Test(
            id: 64,
            comment: "Flipped bit 159 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823661d979e2968968cecd0359",
            result: .invalid
        ),
        Test(
            id: 65,
            comment: "Flipped bit 159 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063deaea0788785f561135a0",
            result: .invalid
        ),
        Test(
            id: 66,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "07e8ad50fc1035823761d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 67,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e5641600cedd7e12073deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 68,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8add0fc1035023661d979e2968968cecd03d9",
            result: .invalid
        ),
        Test(
            id: 69,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641680cedd7e92063deaea0788785f56113520",
            result: .invalid
        ),
        Test(
            id: 70,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035023661d979e29689e8cecd03d9",
            result: .invalid
        ),
        Test(
            id: 71,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e92063deaea078878df56113520",
            result: .invalid
        ),
        Test(
            id: 72,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "f91752af03efca7dc99e26861d6976973132fc26",
            result: .invalid
        ),
        Test(
            id: 73,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "1b9be9ff312281edf9c21515f87787a0a9eecadf",
            result: .invalid
        ),
        Test(
            id: 74,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "0000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 75,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "0000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 76,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "ffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 77,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 78,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "86682dd07c90b502b6e159f9621609e84e4d8359",
            result: .invalid
        ),
        Test(
            id: 79,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "64e496804e5dfe9286bd6a6a8708f8dfd691b5a0",
            result: .invalid
        ),
        Test(
            id: 80,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "07e9ac51fd1134833760d878e3978869cfcc02d8",
            result: .invalid
        ),
        Test(
            id: 81,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e5651701cfdc7f13073cebeb0689795e57103421",
            result: .invalid
        ),
        Test(
            id: 82,
            comment: "empty message",
            key: "5ece0769742feabb6644469c9b264326b3deb126",
            message: "",
            tag: "344f8351f1d2773cae9e",
            result: .valid
        ),
        Test(
            id: 83,
            comment: "short message",
            key: "4ee9f9a93b2ddfe551281b397ccef844fc21af3a",
            message: "2d",
            tag: "3aab1a2c9a2f2b8ac840",
            result: .valid
        ),
        Test(
            id: 84,
            comment: "short message",
            key: "dfeebe9a5c181afc605ff63b22bf349ebdb6c7fb",
            message: "a5f3",
            tag: "c3b7152230dacae4ef48",
            result: .valid
        ),
        Test(
            id: 85,
            comment: "short message",
            key: "c5147ecd59b7d42315d5e3a55ec8b3a320c8d615",
            message: "371777",
            tag: "0abb78a2c67c565f89b1",
            result: .valid
        ),
        Test(
            id: 86,
            comment: "short message",
            key: "db0da5659ba69ce195a69524508e437c688f7147",
            message: "4ef4ec44",
            tag: "4062faeb0b406698b740",
            result: .valid
        ),
        Test(
            id: 87,
            comment: "short message",
            key: "495d6c1191852ecaf0573e6a77610c32acf5a117",
            message: "1566ae63ce",
            tag: "45cbefcd9c7eeee37ae5",
            result: .valid
        ),
        Test(
            id: 88,
            comment: "short message",
            key: "e5cfe7dc67514c4c75d28bb805d0700bdea0d669",
            message: "af1a6b15b622",
            tag: "e867269d506a37e8a62d",
            result: .valid
        ),
        Test(
            id: 89,
            comment: "short message",
            key: "cf1b8b902512186e38c38165d6e587bceecae87f",
            message: "a59512152c7221",
            tag: "1a125b21412cdc596894",
            result: .valid
        ),
        Test(
            id: 90,
            comment: "short message",
            key: "d0157fb40c7739ae506aad7de60f32ccc3325583",
            message: "1292df8d53d16f3c",
            tag: "9224f11bff0e49b9aa95",
            result: .valid
        ),
        Test(
            id: 91,
            comment: "short message",
            key: "fd55b81edd55a15bff409129e9930f1ba1763c33",
            message: "05220a6997533c699b",
            tag: "3b2d07dc8ca206ba16c4",
            result: .valid
        ),
        Test(
            id: 92,
            comment: "short message",
            key: "079937cf3bd42864d5b15c62bdd92f275597316d",
            message: "5ac13ce1b1f77724e281",
            tag: "0c24afcdadd8538977b1",
            result: .valid
        ),
        Test(
            id: 93,
            comment: "short message",
            key: "545b13e1f39f0b7ca9252bc596277278166ad410",
            message: "08a7bc90732d54381b6e30",
            tag: "9bf7f121365a82c2ac69",
            result: .valid
        ),
        Test(
            id: 94,
            comment: "short message",
            key: "25385e9f89b66098ee8162aeca03bb45b313561f",
            message: "bff236aad71fb5daf7fc43b8",
            tag: "44db86e7a1476226dd86",
            result: .valid
        ),
        Test(
            id: 95,
            comment: "short message",
            key: "9b68139d93a88fe34cf9f83006c03b3164b60468",
            message: "ad672b9719c10863fd6fa8db88",
            tag: "2d17a88d87aae7dbaced",
            result: .valid
        ),
        Test(
            id: 96,
            comment: "short message",
            key: "c3b785915e137544dac542cb4bdb16d53036fb11",
            message: "f8c1edb469b93c073b6f6bf74cca",
            tag: "16713d61fbb4149f500b",
            result: .valid
        ),
        Test(
            id: 97,
            comment: "short message",
            key: "da67475185b3615055f971819db27871b23c75d0",
            message: "a176533319bee5e43d8f0eafb77bb3",
            tag: "fceece892852d4a26070",
            result: .valid
        ),
        Test(
            id: 98,
            comment: "",
            key: "0cf146ca7a254db1e001a29ad03c5e6dcbe7140a",
            message: "a83df5d099854eb6ead7031c51460357",
            tag: "9bcf7513206e27a4697d",
            result: .valid
        ),
        Test(
            id: 99,
            comment: "",
            key: "e038dff028227dc4b4d7453db3070108465dd5b2",
            message: "7ae4e30834db449e4244a9fc0322193e7a",
            tag: "9aa8544a9afdd920c0f2",
            result: .valid
        ),
        Test(
            id: 100,
            comment: "",
            key: "b399fcfd1ad32140879aa0556ac34d8b5ac267f2",
            message: "0e3f0fc5cb1456fede99f86a056f640b8f5e5e1b612f25f6",
            tag: "fa095c6faed0f086b215",
            result: .valid
        ),
        Test(
            id: 101,
            comment: "",
            key: "2bf7d201ef44241a22ae4b81aab910d22c2db918",
            message: "aa0afaf3af36548227349adcfcb6bf998a7fa78d29b87a0f50609c42edcdb3dd",
            tag: "708ec45d410b1fe075c8",
            result: .valid
        ),
        Test(
            id: 102,
            comment: "long message",
            key: "48ccc3907c3612a18294fddf2660e33d9cb787fc",
            message: "edbb680243a825068eefe5ba184e5eed4b7f85ca3b511a42d655be3e05d8ff124541b3d56a10a35cff8da8b6229ac1",
            tag: "3cb7fce20df8385cf6bb",
            result: .valid
        ),
        Test(
            id: 103,
            comment: "long message",
            key: "227d796b7867409db3de1ffa3cfe376704044f01",
            message: "b6393ab18376c025e2d8e00ca774a51aec19dc4a89cf6a9f8fc4aba81d73b3907efef1a0d018a53cb8b8ca1032e31583",
            tag: "525387c81c2ab67aca74",
            result: .valid
        ),
        Test(
            id: 104,
            comment: "long message",
            key: "5718e700c48a7971350d8a11b37754ae55a9aad2",
            message: "cc95286e9b3ca936191aff8731e6a17806a0958b0b1a39977c46395240641e97d5395a9c8a9d36281eba825a94e8b1ad79",
            tag: "e54782110d40efb54343",
            result: .valid
        ),
        Test(
            id: 105,
            comment: "long message",
            key: "f56aa792795eb03ae0990440714ab16cc4ad18c3",
            message:
                "7a024d995addd38d967bc3b41641738b69897d8c52b7aff961a700cb68fa7481da0a3690a151ce09c95b4da60f7cf28990017292893bbb2f81a4dda45fe8639877ac5abaebbe00c1fd179eaaf7dfb4d50929371b9ab8b7d3531a63ab188d7b99160060475c33e83351f65d5e329ee8bf",
            tag: "1e2205d17ad4de3f1ec1",
            result: .valid
        ),
        Test(
            id: 106,
            comment: "long message",
            key: "00be0034d32699b1335d8d4e506235ee4f07bef6",
            message:
                "639e828d88bf0642be0a541b1c3fca07609eb98d23a8b2cd4e60e139515e4ff440dfda1bc19392feffed74164d6a9d8f5bafe53fd397cb5ee1dcdf9bfc86169f1bc38ba57f88d7e8c6728c35fc07128ab6c396bb3ef3c14d13a05f8c3453353e850dc1b291ac7061ab52f121663f18b024e5cc0068328c88f52c20cd21793a",
            tag: "6e98973d3a775ac508e7",
            result: .valid
        ),
        Test(
            id: 107,
            comment: "long message",
            key: "c5baa750a8424450f1b4d453c58e29c462e52639",
            message:
                "137c7227a192bed26d08da886430f010094243b5c4686e6831e48db450045aa1d7e3aecf193eaaa1a73905f5f1190659a43ed4d10bfca5668ebeb343b21ff71d0737f81f67392b6459aa95f9441f699bf45fee24867a98a8a6c57f972abe3e400fd64ce3e5b48622a0e99e08d424250fa00ed0dfa1193f936c78af276a4b442b",
            tag: "490dfd2d5e6ea130f6a1",
            result: .valid
        ),
        Test(
            id: 108,
            comment: "long message",
            key: "6bd486ce934c2f5fe38a19423d257bc5d808e367",
            message:
                "b8a684ada0a01405614b1fa66ebab8b0356e33b889b81b3eb68d13b05c4e60c724785e634c4ec0081cc6bbdf213db7254f92c0a858bfcc3d63a4e4dfd9e75bd4839ac05751c23cb59945f4c3660d2b3009f5b08a596bdc33070244bceea11180ac0906404518b09d5d8612e0d8e69f4b9e55bbc053b56574711b02956db3f3bd8f6c42065871255854a161e57100adb82cba79893aad715dc3df1488b3edb56e58b89c0be3cfab09a3df40524d2d3251b0fcf7faabfc75f50026795060c1d62872574a769e3da0e19af1b5e25514ae17a160c8d1eb253c9f66ec3df789ec0c6c704a9e2fe8ef7e9bf8e8164f86d09d2a23698733a8e40a279cd5fe02c295ff",
            tag: "a594d26d98b53b4063b2",
            result: .valid
        ),
        Test(
            id: 109,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "07e8ad50fc1035823661",
            result: .invalid
        ),
        Test(
            id: 110,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e5641600cedd7e12063d",
            result: .invalid
        ),
        Test(
            id: 111,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "04e8ad50fc1035823661",
            result: .invalid
        ),
        Test(
            id: 112,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e6641600cedd7e12063d",
            result: .invalid
        ),
        Test(
            id: 113,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "86e8ad50fc1035823661",
            result: .invalid
        ),
        Test(
            id: 114,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "64641600cedd7e12063d",
            result: .invalid
        ),
        Test(
            id: 115,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e9ad50fc1035823661",
            result: .invalid
        ),
        Test(
            id: 116,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4651600cedd7e12063d",
            result: .invalid
        ),
        Test(
            id: 117,
            comment: "Flipped bit 16 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ac50fc1035823661",
            result: .invalid
        ),
        Test(
            id: 118,
            comment: "Flipped bit 16 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641700cedd7e12063d",
            result: .invalid
        ),
        Test(
            id: 119,
            comment: "Flipped bit 17 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8af50fc1035823661",
            result: .invalid
        ),
        Test(
            id: 120,
            comment: "Flipped bit 17 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641400cedd7e12063d",
            result: .invalid
        ),
        Test(
            id: 121,
            comment: "Flipped bit 23 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e82d50fc1035823661",
            result: .invalid
        ),
        Test(
            id: 122,
            comment: "Flipped bit 23 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4649600cedd7e12063d",
            result: .invalid
        ),
        Test(
            id: 123,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8add0fc1035823661",
            result: .invalid
        ),
        Test(
            id: 124,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641680cedd7e12063d",
            result: .invalid
        ),
        Test(
            id: 125,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fd1035823661",
            result: .invalid
        ),
        Test(
            id: 126,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cfdd7e12063d",
            result: .invalid
        ),
        Test(
            id: 127,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fe1035823661",
            result: .invalid
        ),
        Test(
            id: 128,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600ccdd7e12063d",
            result: .invalid
        ),
        Test(
            id: 129,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035023661",
            result: .invalid
        ),
        Test(
            id: 130,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e92063d",
            result: .invalid
        ),
        Test(
            id: 131,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823761",
            result: .invalid
        ),
        Test(
            id: 132,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12073d",
            result: .invalid
        ),
        Test(
            id: 133,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc103582b661",
            result: .invalid
        ),
        Test(
            id: 134,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12863d",
            result: .invalid
        ),
        Test(
            id: 135,
            comment: "Flipped bit 72 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823660",
            result: .invalid
        ),
        Test(
            id: 136,
            comment: "Flipped bit 72 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063c",
            result: .invalid
        ),
        Test(
            id: 137,
            comment: "Flipped bit 73 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823663",
            result: .invalid
        ),
        Test(
            id: 138,
            comment: "Flipped bit 73 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12063f",
            result: .invalid
        ),
        Test(
            id: 139,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823641",
            result: .invalid
        ),
        Test(
            id: 140,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12061d",
            result: .invalid
        ),
        Test(
            id: 141,
            comment: "Flipped bit 78 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc1035823621",
            result: .invalid
        ),
        Test(
            id: 142,
            comment: "Flipped bit 78 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e12067d",
            result: .invalid
        ),
        Test(
            id: 143,
            comment: "Flipped bit 79 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8ad50fc10358236e1",
            result: .invalid
        ),
        Test(
            id: 144,
            comment: "Flipped bit 79 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641600cedd7e1206bd",
            result: .invalid
        ),
        Test(
            id: 145,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "07e8ad50fc1035823761",
            result: .invalid
        ),
        Test(
            id: 146,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e5641600cedd7e12073d",
            result: .invalid
        ),
        Test(
            id: 147,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "06e8add0fc1035023661",
            result: .invalid
        ),
        Test(
            id: 148,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e4641680cedd7e92063d",
            result: .invalid
        ),
        Test(
            id: 149,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "f91752af03efca7dc99e",
            result: .invalid
        ),
        Test(
            id: 150,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "1b9be9ff312281edf9c2",
            result: .invalid
        ),
        Test(
            id: 151,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "00000000000000000000",
            result: .invalid
        ),
        Test(
            id: 152,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "00000000000000000000",
            result: .invalid
        ),
        Test(
            id: 153,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "ffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 154,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 155,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "86682dd07c90b502b6e1",
            result: .invalid
        ),
        Test(
            id: 156,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "64e496804e5dfe9286bd",
            result: .invalid
        ),
        Test(
            id: 157,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "",
            tag: "07e9ac51fd1134833760",
            result: .invalid
        ),
        Test(
            id: 158,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f10111213",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "e5651701cfdc7f13073c",
            result: .invalid
        ),
        Test(
            id: 159,
            comment: "short key",
            key: "1d9535a0daea9dfe443a",
            message: "",
            tag: "7436089fede3291c0c421c9ad13c357ec8660bae",
            result: .valid
        ),
        Test(
            id: 160,
            comment: "short key",
            key: "f5c2c420c6f056467fca",
            message: "bc8a29f52e57581cb89a86e5d644a14d",
            tag: "1eb76df7235c52371d86113f5423628b2eb7c3d5",
            result: .valid
        ),
        Test(
            id: 161,
            comment: "short key",
            key: "e59b0276e27a0abc75f1",
            message: "061ca1a1af51c5133728c414f9646b3f50223e9b2055707032e754dc1d31964b",
            tag: "2081260f65316df2956aac723a9bd7d2225a8669",
            result: .valid
        ),
        Test(
            id: 162,
            comment: "short key",
            key: "b18aba1171cc2ffc7d58",
            message: "",
            tag: "deeb3d6d81e33d1cad21",
            result: .valid
        ),
        Test(
            id: 163,
            comment: "short key",
            key: "23082066e8c45da82fc6",
            message: "06c19c6ee4d2f015769f6d46eb46d6b4",
            tag: "747cd928e8831917c855",
            result: .valid
        ),
        Test(
            id: 164,
            comment: "short key",
            key: "a6fa1e04df38a78667eb",
            message: "51a4ea38e5566d6fd803aec5e073e087e9ae00d37d4a98d559074ebffc7658b7",
            tag: "ec8c200c1ddad6d3aad0",
            result: .valid
        ),
        Test(
            id: 165,
            comment: "long key",
            key: "ab92e2cd40e00b40c4442dd7671c067c7792af28e60f2585e87f163bf3bdfca7f553cec71b0065025500c48e2070984ad9e24e733107ebfde27164a4828981ac20",
            message: "",
            tag: "7a29b47ff6ae90c99573d8c922a23e83a62b66bc",
            result: .valid
        ),
        Test(
            id: 166,
            comment: "long key",
            key: "3b47a5d5b72babe116e61919600cb980c904c298ab91fae3db9c82b0f38a18888bc05a418d65d68f8850937559bb37325bce04d0e5d175a24fea309895f5705ad7",
            message: "d71862028fcaf13422bf32ac0c5f079b",
            tag: "8019231e77aca645182670cadf887afd4b4115a7",
            result: .valid
        ),
        Test(
            id: 167,
            comment: "long key",
            key: "6e6c43df9bb6c6b8fe414a183e738508f0aca41d5beef6df1b260c39e1979b54683622a4d53354231bef6c35e129f85f822ba09198aa30c65ee60e4202de8cd102",
            message: "98f0a4b9a36e173d89730a3b370777c499b4cff2846f50bfb88fbbbc547cbae4",
            tag: "d1653c90fc591e3a3c285a3be8b12ca9b2121e88",
            result: .valid
        ),
        Test(
            id: 168,
            comment: "long key",
            key: "4f00fd17ae82a6252ada98280bbd895d743fc4c20bc9e615d8a786c79e454c2b1341e24254fa0371fac86e7c0ef1a7df5c16f3b3569fda112cca8685faecbb8923",
            message: "",
            tag: "6802ca52be056d66b9a0",
            result: .valid
        ),
        Test(
            id: 169,
            comment: "long key",
            key: "d22ec568909990c213679f7072eaf19763508ebde6962c75e7429c5f2454d4b5472811eea8e02fdc89ec386bc6f41d2ad8a91d116b2cbc52b80d357127d1555a66",
            message: "f71b43e0cc64b5409e6501ca55a8d450",
            tag: "d492a296860cc5a89c5f",
            result: .valid
        ),
        Test(
            id: 170,
            comment: "long key",
            key: "bcf6ad6e5c7e2200299ea8602efb42b409292346f78a0e57a789ba17b17ed608e88497e2bb4ebbbb3ce7750d222b3bdf848d4dc8d49b5b60378fb93ce3f66ab4eb",
            message: "586f5ddbc372c0711b77e4b87d345d62b6de55a1ce6fa18de3346c86be5cec6e",
            tag: "1de9aefcc53130245a6e",
            result: .valid
        ),
    ]

    static let sha256: [Test] = [
        Test(
            id: 1,
            comment: "empty message",
            key: "1e225cafb90339bba1b24076d4206c3e79c355805d851682bc818baa4f5a7779",
            message: "",
            tag: "b175b57d89ea6cb606fb3363f2538abd73a4c00b4a1386905bac809004cf1933",
            result: .valid
        ),
        Test(
            id: 2,
            comment: "short message",
            key: "8159fd15133cd964c9a6964c94f0ea269a806fd9f43f0da58b6cd1b33d189b2a",
            message: "77",
            tag: "dfc5105d5eecf7ae7b8b8de3930e7659e84c4172f2555142f1e568fc1872ad93",
            result: .valid
        ),
        Test(
            id: 3,
            comment: "short message",
            key: "85a7cbaae825bb82c9b6f6c5c2af5ac03d1f6daa63d2a93c189948ec41b9ded9",
            message: "a59b",
            tag: "0fe2f13bba2198f6dda1a084be928e304e9cb16a56bc0b7b939a073280244373",
            result: .valid
        ),
        Test(
            id: 4,
            comment: "short message",
            key: "48f3029334e55cfbd574ccc765fb2c3685aab1f4837d23370874a3e634c3a76d",
            message: "c7b8b2",
            tag: "6c13f79bb2d5b6f9a315fe8fd6cbb5cb817a660687009deccd88c377429e596d",
            result: .valid
        ),
        Test(
            id: 5,
            comment: "short message",
            key: "de8b5b5b2f09645be47ecb6407a4e1d9c6b33ae3c2d22517d3357da0357a3139",
            message: "cc021d65",
            tag: "e87538eb167e62d7cb236690ff3f034a9c12d417aa8dfa694d7405f9e1f85fe8",
            result: .valid
        ),
        Test(
            id: 6,
            comment: "short message",
            key: "b7938910f518f13205ca1492c669001a14ff913c8ab4a0dc3564e7418e91297c",
            message: "a4a6ef6ebd",
            tag: "01a93f4ed216d0b280896301e366aa67b25e6b6a5a6e84f291a13391c6e496c5",
            result: .valid
        ),
        Test(
            id: 7,
            comment: "short message",
            key: "1bb997ff4de8a5a391de5c08a33bc2c7c2891e47ad5b9c63110192f78b98fe78",
            message: "667e015df7fc",
            tag: "06b5d8c5392323a802bc5cdd0b3c527454a873d9651c368836eaa4ad982ba546",
            result: .valid
        ),
        Test(
            id: 8,
            comment: "short message",
            key: "32fdeda39f98b4f4426c2d2ac00ab5dd4bfabb68f311447256ed6d3d3a51b154",
            message: "4163a9f77e41f5",
            tag: "1b0103729f48c2772bb132aef9ebd6dd6aafc9145df6d5c514b233ee92ef4a00",
            result: .valid
        ),
        Test(
            id: 9,
            comment: "short message",
            key: "233e4fdee70bcc20235b6977ddfc05b0df66f5635d827c66e5a63cdb16a24938",
            message: "fdb2ee4b6d1a0ac2",
            tag: "120b26ee1355c134c262513c7922deb6c4fd90303de4cd61b9f9cd08f22d6e18",
            result: .valid
        ),
        Test(
            id: 10,
            comment: "short message",
            key: "b984c6734e0bd12b1737b2fc7a1b3803b4dfec402140a57b9eccc35414ae661b",
            message: "dea584d0e2a14ad5fd",
            tag: "88bc2282e5fce47ec6d9895395cd47fff91a0cdc589a8fd56d8d344616533a3d",
            result: .valid
        ),
        Test(
            id: 11,
            comment: "short message",
            key: "d0caf1456ac5e255fa6afd61a79dc8c716f5358a298a508271363fe1ff983561",
            message: "18261dc806913c534666",
            tag: "f678f081d83cf126ad6bd52c2dffd786214f519c47452b85a97458d0c10c3ee5",
            result: .valid
        ),
        Test(
            id: 12,
            comment: "short message",
            key: "835bc8241ed817735ec9d3d0e2df4c173ee4dded4a8ef0c04a96c48f11820463",
            message: "26f8083e944bacf04e9a4d",
            tag: "e0e46cd7d1a75b3d102893da64def46e455308761f1d908786628ca7ee22a0eb",
            result: .valid
        ),
        Test(
            id: 13,
            comment: "short message",
            key: "055f95c9461b0809575eccdfa5cdd06275f25d30915c4eb8db40e1acd3ab7591",
            message: "bfb7d6a08dbaa5225f320887",
            tag: "e76d5c8c070a6b3c4824e9f342dc3056e63819509e1def98b585aeba0d638a00",
            result: .valid
        ),
        Test(
            id: 14,
            comment: "short message",
            key: "e40f7a3eb88ddec4c6347ea4d67610756c82c8ebcc237629bf873ccabc32984a",
            message: "7fe43febc78474649e45bf99b2",
            tag: "aa57d020aa24ad823472c2b80ff2d0cf475f7de0068f9a59e8112fede53a3581",
            result: .valid
        ),
        Test(
            id: 15,
            comment: "short message",
            key: "b020ad1de1c141f7ec615ee5701521773f9b232e4d06376c382894ce51a61f48",
            message: "81c7581a194b5e71b41146a582c1",
            tag: "f45c72603cc160c0762f703407844a7781dfe0f1ddf0aaf4ccd8205e94469aed",
            result: .valid
        ),
        Test(
            id: 16,
            comment: "short message",
            key: "9f3fd61a105202648ecff6074c95e502c1c51acd32ec538a5cce89ef841f7989",
            message: "2a76f2acdace42e3b779724946912c",
            tag: "0226ee13cc05e2340135b3f4b27a9da1a160f6170fe805dadd98a3711ec9c421",
            result: .valid
        ),
        Test(
            id: 17,
            comment: "",
            key: "6fa353868c82e5deeedac7f09471a61bf749ab5498239e947e012eee3c82d7c4",
            message: "aeed3e4d4cb9bbb60d482e98c126c0f5",
            tag: "9ed7f0e73812a27a87a3808ee0c89a6456499e835974ba57c5aab2a0d8c69e93",
            result: .valid
        ),
        Test(
            id: 18,
            comment: "",
            key: "5300489494ca86221c91d6d953952ae1a5e097139dc9cf1179c2f56433753824",
            message: "90fea6cf2bd811b449f333ee9233e57697",
            tag: "5b692cba13b54fffc3adcbb0e015cc011fbfd61235303ff0ad2a49775083bf22",
            result: .valid
        ),
        Test(
            id: 19,
            comment: "",
            key: "383e7c5c13476a62268423ef0500479f9e86e236c5a081c6449189e6afdf2af5",
            message: "3202705af89f9555c540b0e1276911d01971abb2c35c78b2",
            tag: "4e4901592ba46476408d758435c7d1b489d2689afd84ceaaee78bfb91fd9391d",
            result: .valid
        ),
        Test(
            id: 20,
            comment: "",
            key: "186e248ad824e1eb93329a7fdcd565b6cb4eaf3f85b90b910777128d8c538d27",
            message: "92ef9ff52f46eccc7e38b9ee19fd2de3b37726c8e6ce9e1b96db5dda4c317902",
            tag: "3fc1d73dd4a8858c1fc3d8c4a3f33ed5ad0c70210038394a5902cb26fe287348",
            result: .valid
        ),
        Test(
            id: 21,
            comment: "long message",
            key: "28855c7efc8532d92567300933cc1ca2d0586f55dcc9f054fcca2f05254fbf7f",
            message: "9c09207ff0e6e582cb3747dca954c94d45c05e93f1e6f21179cf0e25b4cede74b5479d32f5166935c86f0441905865",
            tag: "788c0589000fb7f0b5d51f1596472bc9ec413421a43df96ee32b02b5d275ffe3",
            result: .valid
        ),
        Test(
            id: 22,
            comment: "long message",
            key: "8e540cb30c94836ae2a5950f355d482a7002e255207e94fda3f7ef1a099013a0",
            message: "d6500f95e11262e308bf3df4df4b855f33e857563d4543f195639a0a17b442eb9fdcc1367d2eee75c8f805730b89290f",
            tag: "39697e70ce741feb33dedc069f00b5627fd9b837d10cbdd5b6d19cfbd511dd2c",
            result: .valid
        ),
        Test(
            id: 23,
            comment: "long message",
            key: "69c50d5274358188cff4c0fae742243d4e8a5e5ba55d94ff40edd90f6a43dd10",
            message: "1ac5255aff052828d8ea21b376f1ebdd4bb879949913900405aebce83e48feb6813b5e9c89f94501a8ade41b26b815c521",
            tag: "4b0b4d0416fa2e11586fbfa7fb11261e69991dfa34019b9893d69a2be8c1fc80",
            result: .valid
        ),
        Test(
            id: 24,
            comment: "long message",
            key: "23209b7c5aadcbd13f7279af1a86d3c7ae8f179d1bcaaad0dff9a15302e78dbf",
            message:
                "84bdac37e1af35d9356404e2787d47ece58348dea76a4a46e8aade3463d4db8c94a051be3733b38d756984865d56c60e8025f15e3f968f093e7fb7ebc7e31189c5692d15ed4256737b9b1894e5809503aaa1c9983fb096aa21916361eeb6ef455b129723a1a1ddf9deddea208529a648",
            tag: "4a85c479d1650dbd73bc5248074a55ff50218bddaa8d1fddaaf44946dc19aefb",
            result: .valid
        ),
        Test(
            id: 25,
            comment: "long message",
            key: "7c9cc667cae175f448faa96647319633b2d48531373ae7d316c44ddd8b9f69cf",
            message:
                "9233c1d73b498c5106ff88951e07b9652cb0ddae740737ec205c9876d094978bfc947f7dc937119fd6a93915b19b625958a7a22363aa2ac33fb869ed16b303336ab740a0498a2df66a6599da710094481a7b544bd955b6f97135ba4673401db2db144a6e287041e47a51ed9b6ba956c13508c1c0c25310105239ab73629e30",
            tag: "ca1b80441d333909c2bb30769650055051ed20f17de8ee953cb9070af56c704f",
            result: .valid
        ),
        Test(
            id: 26,
            comment: "long message",
            key: "82314540564ea3ce30591e97f68b2602de40fa29f773c2508327471b8348e8c4",
            message:
                "6a6d2f45cebf2757ae16ea33c68617671d77f8fdf80bed8fc5cdc5c8b7086bd28e7eb3eecc7163491104e5309455e67f836579b82a1da3bf5991a8e2b2f189a49e05700e46c409ed5de77780a5f389e3f13dad406c9d55675329c5c921f07034180937c0f6ef34a2308b6ff3e1a0e9dc1ea65f5632730e8744d1db2c40a6595b",
            tag: "0900b3e6535d34f90e2c335775e86bf38ee7e3d26fb60cd9cdf639eb3496b94c",
            result: .valid
        ),
        Test(
            id: 27,
            comment: "long message",
            key: "d115acc9a636915241795f48852052e07b51273ae2448251ec1d0d0f9807f3db",
            message:
                "696d2456de853fa028f486fef437b6b6d1b530a8475e299db3a9005ae9cef8401985b7d31e172e8f439ccd1ad1ec44c9b86b78f3f243c1305b53bc21abad7a8fc5256311bfd34c98e37dfdc649e7ae4bda08cf2994b063c0c7106ed0b02a1f48af9191cbfb0d6a953b7e04327dfe8c93779cb574ba9cba575d01674e83621aa0c5f400d6e6cd24b301e33c9f3303e73bf357408c1be86c2489c09de998ff2ef32df554f1247d9313ce1a7160115d06f4c18d6556ff7986ef8a55e2adcfa27e4c69c71cc2ff01639e9d49bd9ed0687f530ffeb0890132457df2088081bc4a2f7f0a9f4dcea2c80d991db7f3747a1803d7619aaf3dd382c69536a0bcdb931cbe",
            tag: "82f92977f0b605eaada510ffceb53ad75fde16a8029f1b75b406a84270dbb8b7",
            result: .valid
        ),
        Test(
            id: 28,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d28b42096d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 29,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d9b99f2709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 30,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d18b42096d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 31,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "dab99f2709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 32,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "538b42096d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 33,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "58b99f2709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 34,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38a42096d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 35,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b89f2709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 36,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42896d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 37,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99fa709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 38,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096c80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 39,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2708a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 40,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096f80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 41,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f270ba3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 42,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f4df826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 43,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3caf4172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 44,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f836b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 45,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74162cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 46,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f026b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 47,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74972cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 48,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f824b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 49,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74170cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 50,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b45a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 51,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbf93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 52,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d4607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 53,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93834c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 54,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d7607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 55,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93804c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 56,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a955607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 57,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93024c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 58,
            comment: "Flipped bit 248 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1ca",
            result: .invalid
        ),
        Test(
            id: 59,
            comment: "Flipped bit 248 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14f",
            result: .invalid
        ),
        Test(
            id: 60,
            comment: "Flipped bit 249 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1c9",
            result: .invalid
        ),
        Test(
            id: 61,
            comment: "Flipped bit 249 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14c",
            result: .invalid
        ),
        Test(
            id: 62,
            comment: "Flipped bit 254 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc18b",
            result: .invalid
        ),
        Test(
            id: 63,
            comment: "Flipped bit 254 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef10e",
            result: .invalid
        ),
        Test(
            id: 64,
            comment: "Flipped bit 255 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc14b",
            result: .invalid
        ),
        Test(
            id: 65,
            comment: "Flipped bit 255 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef1ce",
            result: .invalid
        ),
        Test(
            id: 66,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d28b42096d80f45f836b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 67,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d9b99f2709a3ca74162cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 68,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42896d80f4df826b44a9d5607de72496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 69,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99fa709a3caf4172cbe93824c1f29b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 70,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f4df826b44a9d5607d672496a415d3f4a1a8c88e3bb9da8dc1cb",
            result: .invalid
        ),
        Test(
            id: 71,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3caf4172cbe93824c1fa9b23a0c1e9c21bd851ff2d2c39dbef14e",
            result: .invalid
        ),
        Test(
            id: 72,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "2c74bdf6927f0ba07d94bb562a9f8218db695bea2c0b5e573771c44625723e34",
            result: .invalid
        ),
        Test(
            id: 73,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "274660d8f65c358be8d3416c7db3e0d64dc5f3e163de427ae00d2d3c62410eb1",
            result: .invalid
        ),
        Test(
            id: 74,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "0000000000000000000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 75,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "0000000000000000000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 76,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 77,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 78,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "530bc289ed0074df02ebc42955e0fd67a416249553742128480ebb395a0d414b",
            result: .invalid
        ),
        Test(
            id: 79,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "58391fa789234af497ac3e1302cc9fa932ba8c9e1ca13d059f7252431d3e71ce",
            result: .invalid
        ),
        Test(
            id: 80,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d28a43086c81f55e836a45a8d4617ce62597a514d2f5a0a9c98f3ab8db8cc0ca",
            result: .invalid
        ),
        Test(
            id: 81,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d9b89e2608a2cb75162dbf92834d1e28b33b0d1f9d20bc841ef3d3c29cbff04f",
            result: .invalid
        ),
        Test(
            id: 82,
            comment: "empty message",
            key: "7bf9e536b66a215c22233fe2daaa743a898b9acb9f7802de70b40e3d6e43ef97",
            message: "",
            tag: "f4605585949747de26f3ee98a738b172",
            result: .valid
        ),
        Test(
            id: 83,
            comment: "short message",
            key: "e754076ceab3fdaf4f9bcab7d4f0df0cbbafbc87731b8f9b7cd2166472e8eebc",
            message: "40",
            tag: "0dc00d7217bbafe8d78bf961189b8fd2",
            result: .valid
        ),
        Test(
            id: 84,
            comment: "short message",
            key: "ea3b016bdd387dd64d837c71683808f335dbdc53598a4ea8c5f952473fafaf5f",
            message: "6601",
            tag: "ff296b368d3bf059cc48682f6949ccaa",
            result: .valid
        ),
        Test(
            id: 85,
            comment: "short message",
            key: "73d4709637857dafab6ad8b2b0a51b06524717fedf100296644f7cfdaae1805b",
            message: "f1d300",
            tag: "2d02bd1c25b1fe52b1ead07374d6e883",
            result: .valid
        ),
        Test(
            id: 86,
            comment: "short message",
            key: "d5c81b399d4c0d1583a13da56de6d2dc45a66e7b47c24ab1192e246dc961dd77",
            message: "2ae63cbf",
            tag: "4d9e8bddf9b7a1218309d5988aa1b0d9",
            result: .valid
        ),
        Test(
            id: 87,
            comment: "short message",
            key: "2521203fa0dddf59d837b2830f87b1aa61f958155df3ca4d1df2457cb4284dc8",
            message: "af3a015ea1",
            tag: "cb8a4b413350b42f4ac3533cc7f47864",
            result: .valid
        ),
        Test(
            id: 88,
            comment: "short message",
            key: "665a02bc265a66d01775091da56726b6668bfd903cb7af66fb1b78a8a062e43c",
            message: "3f56935def3f",
            tag: "1cfce745db1ca7de9a1d4420e612ca55",
            result: .valid
        ),
        Test(
            id: 89,
            comment: "short message",
            key: "facd75b22221380047305bc981f570e2a1af38928ea7e2059e3af5fc6b82b493",
            message: "57bb86beed156f",
            tag: "0bde0d0c756df09d4f6da81b299a3adf",
            result: .valid
        ),
        Test(
            id: 90,
            comment: "short message",
            key: "505aa98819809ef63b9a368a1e8bc2e922da45b03ce02d9a7966b15006dba2d5",
            message: "2e4e7ef728fe11af",
            tag: "406a5c2bd3e6a9595f9b7dff608d59a7",
            result: .valid
        ),
        Test(
            id: 91,
            comment: "short message",
            key: "f942093842808ba47f64e427f7351dde6b9546e66de4e7d60aa6f328182712cf",
            message: "852a21d92848e627c7",
            tag: "0b1bf9e98d0a794fa55c09b63e25799f",
            result: .valid
        ),
        Test(
            id: 92,
            comment: "short message",
            key: "64be162b39c6e5f1fed9c32d9f674d9a8cde6eaa2443214d86bd4a1fb53b81b4",
            message: "195a3b292f93baff0a2c",
            tag: "71f33f6021d90858cadb1353d7fbe8d7",
            result: .valid
        ),
        Test(
            id: 93,
            comment: "short message",
            key: "b259a555d44b8a20c5489e2f38392ddaa6be9e35b9833b67e1b5fdf6cb3e4c6c",
            message: "afd73117330c6e8528a6e4",
            tag: "4b8d76372ebe5e5caa56ca4e5c59cdd3",
            result: .valid
        ),
        Test(
            id: 94,
            comment: "short message",
            key: "2c6fc62daa77ba8c6881b3dd6989898fef646663cc7b0a3db8228a707b85f2dc",
            message: "0ff54d6b6759120c2e8a51e3",
            tag: "c580c542846a96e84ea77701778455bf",
            result: .valid
        ),
        Test(
            id: 95,
            comment: "short message",
            key: "abab815d51df29f740e4e2079fb798e0152836e6ab57d1536ae8929e52c06eb8",
            message: "f0058d412a104e53d820b95a7f",
            tag: "13cdb005059338f0f28e2d8ce1af5d0a",
            result: .valid
        ),
        Test(
            id: 96,
            comment: "short message",
            key: "3d5da1af83f7287458bff7a7651ea5d8db72259401333f6b82096996dd7eaf19",
            message: "aacc36972f183057919ff57b49e1",
            tag: "bd993e4428cbc0e275e4d80b6f520363",
            result: .valid
        ),
        Test(
            id: 97,
            comment: "short message",
            key: "c19bdf314c6cf64381425467f42aefa17c1cc9358be16ce31b1d214859ce86aa",
            message: "5d066a92c300e9b6ddd63a7c13ae33",
            tag: "86c9f4dde0b257a7053a7b03c7504409",
            result: .valid
        ),
        Test(
            id: 98,
            comment: "",
            key: "612e837843ceae7f61d49625faa7e7494f9253e20cb3adcea686512b043936cd",
            message: "cc37fae15f745a2f40e2c8b192f2b38d",
            tag: "b96bcacafac30094f18ac5039e7b3656",
            result: .valid
        ),
        Test(
            id: 99,
            comment: "",
            key: "73216fafd0022d0d6ee27198b2272578fa8f04dd9f44467fbb6437aa45641bf7",
            message: "d5247b8f6c3edcbfb1d591d13ece23d2f5",
            tag: "6e597c4c3861a380c06854b446fc2a87",
            result: .valid
        ),
        Test(
            id: 100,
            comment: "",
            key: "0427a70e257528f3ab70640bba1a5de12cf3885dd4c8e284fbbb55feb35294a5",
            message: "13937f8544f44270d01175a011f7670e93fa6ba7ef02336e",
            tag: "f731aaf2f04023d621f10495344679a0",
            result: .valid
        ),
        Test(
            id: 101,
            comment: "",
            key: "96e1e4896fb2cd05f133a6a100bc5609a7ac3ca6d81721e922dadd69ad07a892",
            message: "91a17e4dfcc3166a1add26ff0e7c12056e8a654f28a6de24f4ba739ceb5b5b18",
            tag: "95243eb1a9d448174ae4fccf4a53ebfe",
            result: .valid
        ),
        Test(
            id: 102,
            comment: "long message",
            key: "41201567be4e6ea06de2295fd0e6e8a7d862bb57311894f525d8adeabba4a3e4",
            message: "58c8c73bdd3f350c97477816eae4d0789c9369c0e99c248902c700bc29ed986425985eb3fa55709b73bf620cd9b1cb",
            tag: "343367207f71425d8f81f3110b0405f6",
            result: .valid
        ),
        Test(
            id: 103,
            comment: "long message",
            key: "649e373e681ef52e3c10ac265484750932a9918f28fb824f7cb50adab39781fe",
            message: "39b447bd3a01983c1cb761b456d69000948ceb870562a536126a0d18a8e7e49b16de8fe672f13d0808d8b7d957899917",
            tag: "151618eec4f503f3b63b539de0a58966",
            result: .valid
        ),
        Test(
            id: 104,
            comment: "long message",
            key: "7b0d237f7b536e2c6950990e61b361b384333dda690045c591321a4e3f79747f",
            message: "3d6283d11c0219b525620e9bf5b9fd887d3f0f707acb1fbdffab0d97a5c6d07fc547762e0e7dd7c43ad35fab1c790f8047",
            tag: "ce201c0dcfdc3f2bef360609a31fb19e",
            result: .valid
        ),
        Test(
            id: 105,
            comment: "long message",
            key: "17c92663741f012e5bb6714e614c2d155948617f10936269d954c58aba2ae62d",
            message:
                "7fdd6a15c861d0313f6635d77dc55e115ff18c8ab063b5d03eab472eeca87a378188f25813515cf90b6cffa94a8ff36b29d65603eab3fbd2aa9500b261e184049893dc6ca2010becac163053f211070bdda621b8bd8af77e450268603b52db34c90be836dfebddef42303f724e63bf0f",
            tag: "76e8dfd94db4af9d79d9718eec46cb2d",
            result: .valid
        ),
        Test(
            id: 106,
            comment: "long message",
            key: "424c6b22606fcc094ae82fc5d3cbe484174c2211b3ec778091cac34a8e38a152",
            message:
                "d96ff062e2490e8e0c54c5a8b89e85b25a66d93d7c2b93bdfef846b70d38672746a4b988d08f15a5c527ca4f2c80e53f7c6ac0521bc57ebe38209180cbf934e0bbeb58cfb63d75da64af41d09ce174af1896f42522910fced35ea000402e95fd3ac7aa6d5e0a6b533b0879bc466019b3a5e6b16e4bd1ea6cdfc9ccc1d6f0f0",
            tag: "eda709c7009714c372d0d6a63dfde469",
            result: .valid
        ),
        Test(
            id: 107,
            comment: "long message",
            key: "15d553c8da433d53cdc7f15087a70349caab57b379a4078928ce9b99302e31a6",
            message:
                "d6c0c53b73f74fb426adfdc143d70db7f7a8f8ed32a2faef263cf9ab117537b6b9d1728bd1000c1f28906c6ce6ad21862bfa4d689c1a8ebe3868b992098b7f981b2af5189a6adedff53a6c70c83693f5c8d6385a9a8a4dca017c5716ac4d5b9765c5ca2ab5f9867e02795198c0b9527e07d08af52dbcb91ceb3d8b412a2b2402",
            tag: "8ca1402bf8fc23442ac2067be925b828",
            result: .valid
        ),
        Test(
            id: 108,
            comment: "long message",
            key: "ffe559468a1031dfb3ced2e381e74b5821a36d9abf5f2e59895a7fdca0fa56a0",
            message:
                "238899a84a3cf15202a1fbef4741e133fb24c009a0cd83854c6d1d7c9266d4c3eafe6d1dfc18f13845ccdad7fe277627b5fd5ff2555ce6dfde1ee078540a0a3590c6d9bf2fb63ba9afbe9380e797be7cd017645c5a3613eef38ef89e3b7461e6e700ff2b4deef5636c9d2198b143f797ca1820a3dcc5d462ebf4a8c4c09eb202a23592eb9524082c79adda8fcd56d256041a26bf8f523962ba911ce5a5786570d65be3c4df722ed8830302065febdf944715298a1fbb7d10b68d7da2bf889324314ce51e815c7fbf03aa0a8358aff3a86eb7a33f9a4923660db3047e793bebb0c6918f4395d400381723fdae2832c36efc8e368a68f30f6351c3bc942cd560",
            tag: "a830b313f4936dea56a3aefd6a3ebe7d",
            result: .valid
        ),
        Test(
            id: 109,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d28b42096d80f45f826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 110,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d9b99f2709a3ca74172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 111,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d18b42096d80f45f826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 112,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "dab99f2709a3ca74172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 113,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "538b42096d80f45f826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 114,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "58b99f2709a3ca74172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 115,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38a42096d80f45f826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 116,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b89f2709a3ca74172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 117,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42896d80f45f826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 118,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99fa709a3ca74172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 119,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096c80f45f826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 120,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2708a3ca74172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 121,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096f80f45f826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 122,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f270ba3ca74172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 123,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f4df826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 124,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3caf4172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 125,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f836b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 126,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74162cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 127,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f026b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 128,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74972cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 129,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f824b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 130,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74170cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 131,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b45a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 132,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbf93824c1f29",
            result: .invalid
        ),
        Test(
            id: 133,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d4607de7",
            result: .invalid
        ),
        Test(
            id: 134,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93834c1f29",
            result: .invalid
        ),
        Test(
            id: 135,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d7607de7",
            result: .invalid
        ),
        Test(
            id: 136,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93804c1f29",
            result: .invalid
        ),
        Test(
            id: 137,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a955607de7",
            result: .invalid
        ),
        Test(
            id: 138,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93024c1f29",
            result: .invalid
        ),
        Test(
            id: 139,
            comment: "Flipped bit 120 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d5607de6",
            result: .invalid
        ),
        Test(
            id: 140,
            comment: "Flipped bit 120 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93824c1f28",
            result: .invalid
        ),
        Test(
            id: 141,
            comment: "Flipped bit 121 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d5607de5",
            result: .invalid
        ),
        Test(
            id: 142,
            comment: "Flipped bit 121 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93824c1f2b",
            result: .invalid
        ),
        Test(
            id: 143,
            comment: "Flipped bit 126 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d5607da7",
            result: .invalid
        ),
        Test(
            id: 144,
            comment: "Flipped bit 126 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93824c1f69",
            result: .invalid
        ),
        Test(
            id: 145,
            comment: "Flipped bit 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f45f826b44a9d5607d67",
            result: .invalid
        ),
        Test(
            id: 146,
            comment: "Flipped bit 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3ca74172cbe93824c1fa9",
            result: .invalid
        ),
        Test(
            id: 147,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d28b42096d80f45f836b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 148,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d9b99f2709a3ca74162cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 149,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42896d80f4df826b44a9d5607de7",
            result: .invalid
        ),
        Test(
            id: 150,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99fa709a3caf4172cbe93824c1f29",
            result: .invalid
        ),
        Test(
            id: 151,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d38b42096d80f4df826b44a9d5607d67",
            result: .invalid
        ),
        Test(
            id: 152,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d8b99f2709a3caf4172cbe93824c1fa9",
            result: .invalid
        ),
        Test(
            id: 153,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "2c74bdf6927f0ba07d94bb562a9f8218",
            result: .invalid
        ),
        Test(
            id: 154,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "274660d8f65c358be8d3416c7db3e0d6",
            result: .invalid
        ),
        Test(
            id: 155,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "00000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 156,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "00000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 157,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "ffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 158,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 159,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "530bc289ed0074df02ebc42955e0fd67",
            result: .invalid
        ),
        Test(
            id: 160,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "58391fa789234af497ac3e1302cc9fa9",
            result: .invalid
        ),
        Test(
            id: 161,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "",
            tag: "d28a43086c81f55e836a45a8d4617ce6",
            result: .invalid
        ),
        Test(
            id: 162,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "d9b89e2608a2cb75162dbf92834d1e28",
            result: .invalid
        ),
        Test(
            id: 163,
            comment: "short key",
            key: "a349ac0a9f9f74e48e099cc3dbf9a9c9",
            message: "",
            tag: "3a8437b877b75cc08a4d8d7559a8fc6869a58c713da63d1d4b350d59b597e30c",
            result: .valid
        ),
        Test(
            id: 164,
            comment: "short key",
            key: "ac686ba0f1a51b4ec4f0b30492b7f556",
            message: "2fa43a14ae500507deb95ab5bd32b0fe",
            tag: "008532a53d0c0ab22027ae249023375374e2239b959609e8339b05a15742a675",
            result: .valid
        ),
        Test(
            id: 165,
            comment: "short key",
            key: "73ef9ef1a4225e51e3c1db3ace1fa24f",
            message: "ffad380d9aabb0acede5c1bf112925cdfc3d379fc2376a4fe2644490d0430ac3",
            tag: "9c7cb9f7c207ec46d1e3c55764731c4ab5ddbae4e1401e52a895df0cff4787c9",
            result: .valid
        ),
        Test(
            id: 166,
            comment: "short key",
            key: "e34f15c7bd819930fe9d66e0c166e61c",
            message: "",
            tag: "1d765ab9e29892f7bfec2975ad4bc2dc",
            result: .valid
        ),
        Test(
            id: 167,
            comment: "short key",
            key: "e09eaa5a3f5e56d279d5e7a03373f6ea",
            message: "ef4eab37181f98423e53e947e7050fd0",
            tag: "cfc19ec07902ec8be489606d8f40d172",
            result: .valid
        ),
        Test(
            id: 168,
            comment: "short key",
            key: "9bd3902ed0996c869b572272e76f3889",
            message: "a7ba19d49ee1ea02f098aa8e30c740d893a4456ccc294040484ed8a00a55f93e",
            tag: "ac50adad9785a89c7282d8ab881dc615",
            result: .valid
        ),
        Test(
            id: 169,
            comment: "long key",
            key: "8a0c46eb8a2959e39865330079763341e7439dab149694ee57e0d61ec73d947e1d5301cd974e18a5e0d1cf0d2c37e8aadd9fd589d57ef32e47024a99bc3f70c077",
            message: "",
            tag: "f5bfb940561fb4db73ebba49bf2e4893bb0cca618a71b7ecf6aca38231e167ea",
            result: .valid
        ),
        Test(
            id: 170,
            comment: "long key",
            key: "2877ebb81f80334fd00516337446c5cf5ad4a3a2e197269e5b0ad1889dfe2b4b0aaa676fac55b36ce3affc7f1092ab89c53273a837bd5bc94d1a9d9e5b02e9856f",
            message: "ba448db88f154f775028fdecf9e6752d",
            tag: "1690ed4180642899e0deb9ec2270374e8b0a484217f5a682c524316eca219b64",
            result: .valid
        ),
        Test(
            id: 171,
            comment: "long key",
            key: "21178e26bc28ffc27c06f762ba190a627075856d7ca6feab79ac63149b17126e34fd9e5590e0e90aac801df09505d8af2dd0a2703b352c573ac9d2cb063927f2af",
            message: "7d5f1d6b993452b1b53a4375760d10a20d46a0ab9ec3943fc4b07a2ce735e731",
            tag: "e542ac8ac8f364bae4b7da8b7a0777df350f001de4e8cfa2d9ef0b15019496ec",
            result: .valid
        ),
        Test(
            id: 172,
            comment: "long key",
            key: "813e0c078c221375e80590ace6774eafd2d2c242350988d02efa550e05aecbe100c1b8bf154c932cf9e57177015c816c42bc7fbc71ceaa5328c7316b7f0f30330f",
            message: "",
            tag: "bb6ab66f51e53fa086c9c61a26ca27e0",
            result: .valid
        ),
        Test(
            id: 173,
            comment: "long key",
            key: "5713343096b0aaf0562a6b92c1a15535924160475a4e4233589159728c562e3b2ad96f740c6a4da2bc3f768ce98c9bd66bac28d1646ff592028c940d455f35eeb4",
            message: "71712de2fac1fb855673bff72af64257",
            tag: "c18165b8b97db1ca5e2486a32b39731e",
            result: .valid
        ),
        Test(
            id: 174,
            comment: "long key",
            key: "7208afbecf5f1f34828f98b719414e280716de64f5edd1ae1c774153cd2022337bb20fade1b7856f1dbfd40e2b4307f1293ceff1692ee90d8c90b5fdf953ab01a5",
            message: "43b53302b604d613e62db002044a4782d572ac8fbd3cd0ece91b43bc52e18e98",
            tag: "2fecfe45d79339c57dddba68ab34f5f1",
            result: .valid
        ),
    ]

    static let sha384: [Test] = [
        Test(
            id: 1,
            comment: "empty message",
            key: "ee8df067857df2300fa71a10c30997178bb3796127b5ece5f2ccc170932be0e78ea9b0a5936c09157e671ce7ec9fc510",
            message: "",
            tag: "a655184daf3346ffc6629d493c8442644e4996a2799e42e3306fa6f5b0967b6cf3a6f819bab89bce297d1d1a5907b2d0",
            result: .valid
        ),
        Test(
            id: 2,
            comment: "short message",
            key: "976696c0dc97182ca771975c3928ff9168ef89cd740cd2292858fd916068a702bc1df7c6cd8ee1f0d25e61d4c514cc5d",
            message: "2b",
            tag: "363e8973fedcf7892013dfae0b7065d61d80b98c635bc09ed860a01473b9bcd0dc550dbf66cf0d601fe9cbf3ae59620d",
            result: .valid
        ),
        Test(
            id: 3,
            comment: "short message",
            key: "c55ea4c64a0a63e2d14ad42559ba7c816b8824d263c2cc6a015761b53f681e514369f0dfba5cde165320ee10a96eb1fc",
            message: "5abd",
            tag: "ccc2925f164a7d9662f1e76bcaf6345492bb091d4d2d775af2178a4bcc1ca21dcf8b3bf8f056823770782f25a419bb3e",
            result: .valid
        ),
        Test(
            id: 4,
            comment: "short message",
            key: "2928d465d92fa40072ca9d67761be66e491755e43499003c1057d3bec870f255126c3658d0d8a0c7d207df8710037ca7",
            message: "c405ae",
            tag: "d9e19c672a466e4c83a849905728c4be1db99bdd260946d9ff52939779002dcc460c576f02b40dda0717182be96b5411",
            result: .valid
        ),
        Test(
            id: 5,
            comment: "short message",
            key: "686a3730085cc944fceb141628419818e662fe21e52bea2748f3b704f80ce801086db1e3068917b242e62b4d6e6ed685",
            message: "6601c683",
            tag: "10dc39103983b3a6be376a8eda7b6f363cb91efe11b027a62440ae136bd66f98b0a1d8b8f2399099492021076afa14a0",
            result: .valid
        ),
        Test(
            id: 6,
            comment: "short message",
            key: "f22d867b972b232e3f444a488dd794d170807c70eb650f952b6177596f76c558a5d860d6f7be0be9e666f9bd53732f8d",
            message: "15b29377e0",
            tag: "e02e4e20b5f1e5f06913bc9745c9069c09ec1369f1a296ad1d07c04cc4f9cb4741248d7ba097cd3ba0e75d2409d6a01b",
            result: .valid
        ),
        Test(
            id: 7,
            comment: "short message",
            key: "3ac9abd53dbd0fbb891f9b5e16dd45df994e5283527832707138fc2712bad9e34761e7d9c6d05d46f2c8323ddb0efe99",
            message: "5a34155b1115",
            tag: "78c53dd1a2431174628f5f4867fa777afa6df1b36269bba114d016d1065fcb021170baad09b4a528f40573903a65f540",
            result: .valid
        ),
        Test(
            id: 8,
            comment: "short message",
            key: "ae3aa94fdd35e2bef40472d29bdad3a409840ea441c3d7025cd72f3e81ff56da602161d84b23d1634061385be30c5bbd",
            message: "8a140d781e7191",
            tag: "fd22ba896cb1147bb86f8ad51c253b792657c0becc913e90104da0f139f9b08c9169706f1531a2c6c03d6bd72a77eff2",
            result: .valid
        ),
        Test(
            id: 9,
            comment: "short message",
            key: "44b79852cabcf3fe93d2fff55d2afe6a46c35b7ad1954ce0888de7b459b982722faf8b490e6b00e7bcabbd36f18443f5",
            message: "9398cd251deafe8b",
            tag: "56128fb438a93f6f48f47c0f4c7549f8008a8e69bbdbf0886ec40f86e7870034ef9090d2b04057391f1def5b25e8f0ad",
            result: .valid
        ),
        Test(
            id: 10,
            comment: "short message",
            key: "03fed2f579a3ebdececfb184ebe2984876113399c4a593d98b5f5e606dd330fb394c285d9ead601748259b493335f8e5",
            message: "18d879b1f63df3ac7a",
            tag: "a0e3b5660eeb5fc4a5dd48e725b09a0e282b22bbe2693d8b893ddf0f2116450e0875925407e909fde0f1f728f608fba9",
            result: .valid
        ),
        Test(
            id: 11,
            comment: "short message",
            key: "f4ef48bf4056d39dbba4154018c63bdf29420b9991ea594ff05e3cc1cb02e176d54ba038a6b78692519d6788e495bbab",
            message: "0a5de13cd9ba31c94486",
            tag: "e9a1219e86983d69e336068b280309f974ab61f25968fc6352324ba49c36ce42c578676a3a31ef11e960d6771386650e",
            result: .valid
        ),
        Test(
            id: 12,
            comment: "short message",
            key: "fc771f7ccd499a1ed633d86876d707b5f1d53c6bcdf21aa2907766ab3ca7fa6cdd6a9b981b1a84a528e81444303f1057",
            message: "03ba11f3f3173b85226b25",
            tag: "cfb4971d5449db364e2c8d0d429a0767050d480a5397f0dcc74294f52ea96260a57fe6cad14409ad67da6fbebf2da0d8",
            result: .valid
        ),
        Test(
            id: 13,
            comment: "short message",
            key: "b3999de680b11550e18631c8199f7eb8a74e21bdc9d97f781245c2af19f85497d9f38b250a564e48650fd00be365f155",
            message: "9c658cb5e601d85dc3857863",
            tag: "d547e4cbd56e82b47d2ec93eeb6b34924ebda461fb60e475bf328d2368618f55fbf7b0e2eb1ff542c4eb7eefbfc8bd2b",
            result: .valid
        ),
        Test(
            id: 14,
            comment: "short message",
            key: "88005a62864ea699e1509616ec48033e84d2e2a13b8bc2e8a76f2eccbdb207a95ac8e2f5b5a703b22a0b571e8acc599a",
            message: "5a94f84541a794bf23d72db16d",
            tag: "d6b73ee67e88a20fceb5520be92594daf1b3786c7187535ccb1f0b926dae11adde6e8697ba803b159019849df3c9d2c7",
            result: .valid
        ),
        Test(
            id: 15,
            comment: "short message",
            key: "b1cbda2c9a12f92315a5101aef311e99d6db002b0e04fb53c50106aa4d28e9a346697ba97084572eea56ccfc4ad7e572",
            message: "ce12c0c78e3f6b276ac56ed7435e",
            tag: "5c0802cd0ed82380e4c2a61d146ed72762613de89eb4ab9fe71da9ad3d79e1d2321cae186292f7c52ab639d3ba6aa85a",
            result: .valid
        ),
        Test(
            id: 16,
            comment: "short message",
            key: "08517e8014e00db5c37f2a20f987ea2ec52e7938de018ad6be256ba2236804144ad2a1bcc242738862b40647007e0a2c",
            message: "21e2a0a167789a6b722d1737d92f8b",
            tag: "2264d3c9b835aedf699d5fbfc05d46f085591441df75aa2b2873f6c8a11a0856a2b79ae11ea0a91609dbd564a0bed456",
            result: .valid
        ),
        Test(
            id: 17,
            comment: "",
            key: "503d7478a773b694d6e552c9703cc8bc56fd49fafc9a17cab8b0332dca8d49336fa7e9ec2bcb56253fe5bb504e3e7f7f",
            message: "d96e6fed893addfd9237c81c4f4e341b",
            tag: "19389766789912260f3f9757df3651663829c358bb48b22c1c63132070df318905beffd45f51e4dfcb3e785f44cf9106",
            result: .valid
        ),
        Test(
            id: 18,
            comment: "",
            key: "41341bab902e767d4d1964c0acfecf46eff1b02b6455bcb2097de9c154be1f667f21be076de18cd2c15c005896fca87f",
            message: "4c43ac7de3631cc86f4da72fe6b6a552f1",
            tag: "3c3104f24b7070cc3277d9ae640d416298fc917a0c1cdc3c2e7b6da75706fd2ae234efd551af12ae29144704793e2f6a",
            result: .valid
        ),
        Test(
            id: 19,
            comment: "",
            key: "c2f83be1acce7b89a5f9e9ea7e4c4f8b0f4319986fbe479fa3b4a3c298168362393b56ea03b5cef77f48e5a72abe6d08",
            message: "8dd0cd786cd800ffebec098728923d69249d3223c4c595cb",
            tag: "751c6c7d00fef5e4edc993915fba694943a7ee3a2c8e5b700d0ee536bf85fb117a9cd6c456485cd670f7a0b490c83e61",
            result: .valid
        ),
        Test(
            id: 20,
            comment: "",
            key: "6bd2aee9dd98d6b6609fce82181b10c20bba861da68a1590586fab08c5e9e90ff584047db4760828643fea38087160e4",
            message: "33236a9de603c1e4f5e11164224740627d10f6008eb73ec2642321bf0b82d579",
            tag: "e4cd8b8868bb078ed5d6938e40d9ff4bf61a4994be40a5f2b5446463e5db90516bccdd19f16c92e3f839b9d6de68b2a9",
            result: .valid
        ),
        Test(
            id: 21,
            comment: "long message",
            key: "2f98ba2ceaadc5ba08880a35cb0080dc870a5734a782ebe31c4bab100ff8786dcc3be6de18482ea5d1b3bf14aeabb470",
            message: "2d74a66dacf12edb85ef3073feafd122889cb634add00ff0395d224b4ff8b5d5d67ca6419b6826abffdb41bab427d5",
            tag: "a8ea72100859f4b7b6f2fe596248f1729bcdf0606c900ab52e51eab548d26e1eb634a42e5fc7ccc18356c0d283597ee2",
            result: .valid
        ),
        Test(
            id: 22,
            comment: "long message",
            key: "5e5f60e40d84c7ca2608af3bcc6e04abc5f8b7ca730a78af7f6f032e5a1501695bd91f3bebb28590af1db90d8390ca58",
            message: "2efe6a14ea8d679e62dbcedf35e61852278c83c54adbe1f1c72cb1a746b11cff8cb4fc3a2c3acd44255d51c020ca6d47",
            tag: "6e8c95a4097ea13d064ed10809a33b569a6a84205158bd692ff82bc4b70b47a60ed332f2f5bca5211a1cc89c06f9c595",
            result: .valid
        ),
        Test(
            id: 23,
            comment: "long message",
            key: "bc310bc3913d9fe59e2012a058c9e150534d25611e36206cf07ccaefe153f38eb0eaad9941b6883dfbce01bcb5196041",
            message: "9f0747d7396bfbe01cf3e85361e50085e0a91a7490b994031d81851b725065993f45dad0d60d794aedec7ba5d9d6dbbee4",
            tag: "3a86498f78c3fb7eb3b7b3d82f677d2dfe01166fe76e232083334d74f11588fd089637c94761e9cfe836436005deaef7",
            result: .valid
        ),
        Test(
            id: 24,
            comment: "long message",
            key: "dc770c64d00d156e43cb74970e3a1a2ad28b6d9ec6b2b6e5ac3e356a99f879cb620f00340c044cc1f31bdccfa0dbd177",
            message:
                "403fd8e3ef51b6539db658a894be85b58fbc84881e61c5e0cb13ae421a09d31d780603256d390edd056d190856be00ad20a7048f0c67416fe8e02884086155f4263262e8c1275504d4f91f2751d3c3dccd4409ff2b45e41de93f7b104d58f6e15bacb62ace9700615ecc1b30a0cc1b35",
            tag: "1c4f6474f39e6eabbe7a99faa234f49833444130acf01dae68d68251a930419960b0fb5f48360149e05d1209941cc9ec",
            result: .valid
        ),
        Test(
            id: 25,
            comment: "long message",
            key: "cca9299c7bdc26a4b595055c99ca23bec8ed11b5deeda91f83e2365e7340395ceef4e86e5cd91f2593bcfec498a67fc9",
            message:
                "a05b40b8d3a7bc7b75b0e97309c9bd1c9d8755c1ff5245ef6308a6a5cad3ecfbcb6364b41ca6f3d24bbee844d6204d1026abe345af7bdec114a373b109aa5724b738d50ab7a826c268e873709f8b35135a870045d5fb9daa82d3c245b5338917354e72b3058c9a4b807117465217d7d14f36f8a8d4e97bc3b93587c92641e7",
            tag: "1b6b5ba848bc13dd46c35177ae9ff9bd2d6ca5f4c9373964d3182483d980b4654527f36d7cc51b9e2efe7ed97a82e3be",
            result: .valid
        ),
        Test(
            id: 26,
            comment: "long message",
            key: "c728e65e08d9296fe3cdf2dedb49c81a30b603a62569eece4ee5d01e9a32ae3bcb4ec163e455e452582454ceefefc046",
            message:
                "e6c6bac87c17e269a471434ca9568401451d78c2444a9d6edcda3cdab51c5bed1c19eaf34326580fd85ae5236ad51bc5dae386b36101f54695c595eeedcdd0182a4a117f8093f4f4812e03db396ede9849d193e7722081aeec4be6c4caf6c979d36ead56634a21be21162ea232dec9cffdbd2474245878dca369e814fd028303",
            tag: "533920a013cf006aa29b26f74b6dd293634293089986aa249271c426b942dc6bae32b2641616672f3d75968866e182e5",
            result: .valid
        ),
        Test(
            id: 27,
            comment: "long message",
            key: "90c4215dc3f237435047fefdd8638d339a3fc66fca06c5063eacbda002ab335e621605f672f3da9f641fae110afc3e7b",
            message:
                "1ebc22c3031b64615eb6f1a0696e33b7df139a4b891d3e6721cc26c05d55de790dca623668c10308485d38e95ec4769fa4430ca3ebc25da9f5d31c972674517d9a2222e6b97d8def6512af096c6d1480d83a229c84b7f28c80184b6bebf3f4eff5fc4e5c6cfea4f8eba9a957f7913b20a88ad1734f7c38547e934d1dbf2d73dbd61e31fb1583c7b6577a171e7d02f19045126ac2973d855bc18d34d32326d1e216da58366a60033450091128ae26a479069bba7b91b2ab7f3c5fbcde391de3ca114b951d6852f92795f8023d7a29a7f4ce61e9241b4f235d21e899087167ab3f3a0e9321c7942b165178788df48d3b106b203ec1e01d29bda41a99ac0d2c00",
            tag: "c52b91daed6ee46416f2db78978251cb334e5d8e00b32ae06e365f455d28de406a9cce2f9f29378f229822dbf26bfdad",
            result: .valid
        ),
        Test(
            id: 28,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "45be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 29,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a84d07ff90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 30,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "46be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 31,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ab4d07ff90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 32,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "c4be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 33,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "294d07ff90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 34,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44bf81c415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 35,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94c07ff90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 36,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be814415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 37,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d077f90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 38,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c414d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 39,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff91b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 40,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c417d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 41,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff92b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 42,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d2832b7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 43,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b3386064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 44,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7b62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 45,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e065b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 46,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283abfa62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 47,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e0e4b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 48,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a42a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 49,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064903603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 50,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a55188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 51,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03703d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 52,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45189e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 53,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d66bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 54,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a4518ae5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 55,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d56bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 56,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45108e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 57,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603576bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 58,
            comment: "Flipped bit 376 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c67",
            result: .invalid
        ),
        Test(
            id: 59,
            comment: "Flipped bit 376 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d217",
            result: .invalid
        ),
        Test(
            id: 60,
            comment: "Flipped bit 377 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c64",
            result: .invalid
        ),
        Test(
            id: 61,
            comment: "Flipped bit 377 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d214",
            result: .invalid
        ),
        Test(
            id: 62,
            comment: "Flipped bit 382 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c26",
            result: .invalid
        ),
        Test(
            id: 63,
            comment: "Flipped bit 382 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d256",
            result: .invalid
        ),
        Test(
            id: 64,
            comment: "Flipped bit 383 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310ce6",
            result: .invalid
        ),
        Test(
            id: 65,
            comment: "Flipped bit 383 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d296",
            result: .invalid
        ),
        Test(
            id: 66,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "45be81c415d283ab7b62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 67,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a84d07ff90b338e065b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 68,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be814415d2832b7a62a45188e5dafbcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 69,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d077f90b3386064b03603d76bcf0214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 70,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d2832b7a62a45188e5da7bcb97da606bd5b16c92c1fc36f198c0b3a714921848d5e03df1c4849bb8310c66",
            result: .invalid
        ),
        Test(
            id: 71,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b3386064b03603d76bcf8214b1fb88c66b9415dde76674896400f97b8408bfefa6ee86c716bfa4a460d216",
            result: .invalid
        ),
        Test(
            id: 72,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "bb417e3bea2d7c54859d5bae771a25043468259f942a4e936d3e03c90e673f4c58eb6de7b72a1fc20e3b7b6447cef399",
            result: .invalid
        ),
        Test(
            id: 73,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "56b2f8006f4cc71f9b4fc9fc289430fdeb4e047739946bea2218998b769bff06847bf7401059117938e9405b5b9f2de9",
            result: .invalid
        ),
        Test(
            id: 74,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 75,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 76,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 77,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 78,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "c43e01449552032bfae224d108655a7b4b175ae0eb5531ec12417cb67118403327941298c85560bd7144041b38b18ce6",
            result: .invalid
        ),
        Test(
            id: 79,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "29cd877f1033b860e430b68357eb4f8294317b0846eb14955d67e6f409e48079fb04883f6f266e0647963f2424e05296",
            result: .invalid
        ),
        Test(
            id: 80,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "45bf80c514d382aa7b63a55089e4dbfaca96db616ad4b06d93c0fd37f099c1b2a615931949d4e13cf0c5859ab9300d67",
            result: .invalid
        ),
        Test(
            id: 81,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a84c06fe91b239e165b13702d66ace0315b0fa89c76a9514dce66775886501f87a8509beeea7ef87c617bea5a561d317",
            result: .invalid
        ),
        Test(
            id: 82,
            comment: "empty message",
            key: "1c678267be13acb464939c2896c9e9ce1deb5b30833bdd9ca00370889b84410782ad52afe25dc10ab7ec5cf5f34793b7",
            message: "",
            tag: "6dd566be678c1e6359ab31b635cc160160a0c5a9c49a0ac5",
            result: .valid
        ),
        Test(
            id: 83,
            comment: "short message",
            key: "00b184c2c0a491d764a26f8b2e56a965222b36213bdd106ae782305c50f89269902476e5df3fa58e0ecfae82a9607c8e",
            message: "9f",
            tag: "5afff4b009ca9c9e5dcd84f05607e7a7d43ee43b42498989",
            result: .valid
        ),
        Test(
            id: 84,
            comment: "short message",
            key: "055b67edb659e29c10e3e9cd25aa1cd5abf0880e2026ed8436e39b064b7315760cd7a9294ee23d4750969cc8b5dbaed7",
            message: "4047",
            tag: "4d08baef969eed23b814472acff08d08fd3491a728778a1c",
            result: .valid
        ),
        Test(
            id: 85,
            comment: "short message",
            key: "9e3c198e93930f076b035c5fa8f10d9a65e98c66cfb36633e3cb33279cdf57688f10b7472d1fc9d962ce6954519bfbf6",
            message: "88cfab",
            tag: "1cde3765ba5a15b1d0182136a72c603acd3b904ceac8f7ad",
            result: .valid
        ),
        Test(
            id: 86,
            comment: "short message",
            key: "f5f5962bda257b38b2a2318929121b2eaef792d5c6a9585e48b80cf5357b29c3951b787ed3e03e385b05b8ffe6861dc3",
            message: "d9397753",
            tag: "4638e4427e6084b76c53ed9d6e916162fcb8b962c3d616f1",
            result: .valid
        ),
        Test(
            id: 87,
            comment: "short message",
            key: "f62820ed5f9833fd22dee7bd49e2c9b19fc9668897c2c33e6c7c1fa5c277c3b9f581faef3ddc664ba537975d8afaa707",
            message: "9b6cc7caa4",
            tag: "f6e272a7a6235f60b72b4c7424cf32a07f98ea592665bad8",
            result: .valid
        ),
        Test(
            id: 88,
            comment: "short message",
            key: "f222a1dabf322aff8463acee6444939331212be3e19d31f4b73fdcc97e2925365ea33c985282805c83dcd8fb42a0e214",
            message: "c85ad7872b76",
            tag: "933f0fa61d4466b5baf5a601f6b96d81a97e81c512d822e6",
            result: .valid
        ),
        Test(
            id: 89,
            comment: "short message",
            key: "56e80f3899e945310a9d9bef3d32091f29c157dd46b2d439ad89d63e14b2c24390f74db4d905f6bd03f75c32e91225fe",
            message: "80ba25f1c27650",
            tag: "a1a6e248b40864ddf83b00c52ae2c303b7e76fba0548d4d4",
            result: .valid
        ),
        Test(
            id: 90,
            comment: "short message",
            key: "6cb6261a56a21b2c3c13453c158364aafa78f58172a9ae3eeb328ac38808b5c68c111197a303ec36847c9a315ac5eb5b",
            message: "79430de51d68cf34",
            tag: "33593a80da455e580ccc5ee9b60edcd1468460539788fc41",
            result: .valid
        ),
        Test(
            id: 91,
            comment: "short message",
            key: "44ca1ecb490470a84c7e13e1f1c69da21f48c33b6f050f48f7f244f0fda8b3c855904ed0612e2dafa5105cbd7f6449eb",
            message: "870b981c8afd9fae1b",
            tag: "930f2e401e3aafb46a0c4029002f4ef1ab9fe838bc00c79e",
            result: .valid
        ),
        Test(
            id: 92,
            comment: "short message",
            key: "aaca68882cfa7250988a247b96cfb3232d6567378f8fa7e7aaaca1c386e1ae15e54957d22bfff1e50ae7f21beea197a5",
            message: "a6f31b822ec24da1b1e9",
            tag: "a9c2d68f0ad1ba50089b169c86d965f97f52388a48ace744",
            result: .valid
        ),
        Test(
            id: 93,
            comment: "short message",
            key: "1b32f9b6378934a502dd74d8b74a4606d5b2c9a8587fab1cfa90d75007734d2b8bdfe634815243526ebc0f33c04d0d05",
            message: "55367c657c792610efdcc0",
            tag: "934083c8594591da783f0da28f4b58adb604e9cc76b99efe",
            result: .valid
        ),
        Test(
            id: 94,
            comment: "short message",
            key: "09d91b2fa22e68b5335d478235aa4e157435c9acfed772219adfa1e9dd72f33e1a2183a0203a104f80e643cdf29e5aff",
            message: "b31e254957db6b1b70a06ce2",
            tag: "7d45f3899455787e7116b570df8f7787f672d5821d6f75fe",
            result: .valid
        ),
        Test(
            id: 95,
            comment: "short message",
            key: "d311a80ac801e3639b9185608af4a85e4122e29b5c23f05234c30d92d59ad13cb80390e5fa0ea4a54853228b356689f5",
            message: "e6b443dba0dab35d43ca5d6ce6",
            tag: "27297096f58f598391c57778129949b94628bf17bb2422d1",
            result: .valid
        ),
        Test(
            id: 96,
            comment: "short message",
            key: "06297e6c46558b9b0fc36c272b4ae7e65dd536cc1d13acbfa831fa5574b34f99e09adfb7f20321f203075fd26ed2e29d",
            message: "309b95e5f1ec26f70786e74d806d",
            tag: "aabff26fc44a40f0b87a40c175c17ea7140f8467dcdb95cd",
            result: .valid
        ),
        Test(
            id: 97,
            comment: "short message",
            key: "e8b63a25cd85ad4f39e3c0e9584eacb94d6ae33f984da259aa533d4d28aeb341cf3ffe49c029e4af6a4805f760f35f2c",
            message: "d225c27795f809454bb2c51d21f3ac",
            tag: "0e12b758015ac89797d55470f3982c13a5ff1483276083d2",
            result: .valid
        ),
        Test(
            id: 98,
            comment: "",
            key: "d83a685ace9fa0c0aa47f0c7b4f0f00717619a82e2eeff87f51f67d814d51dd9e4cad7578a4e49b672b5af83943c2583",
            message: "abfa7f5978f751e87e8b5a15a6e89f4f",
            tag: "e4e6ba041bbb7a47ec8482b2043455c119fbdb389a3945a0",
            result: .valid
        ),
        Test(
            id: 99,
            comment: "",
            key: "5beaf406a6627eaafcadb6dea4e27ba4fd879fd3e5bfd87ea3c8d5e0acfbbda2c6bf006beaf5a30312e690724c4744a3",
            message: "bc57d467a9a2af64ad5e14b7bc0898dc63",
            tag: "3fab1a7a192359b6333a9699b75612211a38b6dccab4572d",
            result: .valid
        ),
        Test(
            id: 100,
            comment: "",
            key: "76b36cc3b8ca975708ee4b32bdbe40ca13f9ce384c52c4b6602b7fd92164f1fd8432706c1966f648bf4830f4deb34795",
            message: "b1d022c6536f401d147dfc0d7d4e600bb753ef0e9f243bc3",
            tag: "c91eb3f362049c5336c5074cb887edcb27aac1ef6575a92d",
            result: .valid
        ),
        Test(
            id: 101,
            comment: "",
            key: "20569a16f453dd3c34df98155286b1ca8a392ea164c919311f0df9d39d976062f4f992b96def3851886e6295f2615064",
            message: "5402c4e683d1a431868ad528afbf4128b0b10cef947d063b34d376d344b793b2",
            tag: "27728059696aed5bb00a13c1db100691d4a21ebea0a8e4c3",
            result: .valid
        ),
        Test(
            id: 102,
            comment: "long message",
            key: "9ef6a55f8a9b6b9ef1f8296167319078163706ae5b60897c2dd6e340b67ed5d577fb54c5547cd5f248f06e7082ffb826",
            message: "6a0d16276941d8f04eac2ec723fa53b9d6b16da7e30e7f2d9ad898e7cbb71bd3dd234ee22836ff4ac6011b6f12bd3a",
            tag: "cef5d900eef0abefc625c1d2862a3f42998ce8b1e007d2b8",
            result: .valid
        ),
        Test(
            id: 103,
            comment: "long message",
            key: "fb56bbbc6d751b744d8c1b57cc27a1d2c2f4e38e3491f54448cfcfb9389b7f63fd0d41920968ef612510625f2637d28d",
            message: "cf1791517ef5a61c0db65a668bee26fdbc975d799b2623cc0f3e4560e80c7014fa9c02d568c98c86385e000fe6776bb7",
            tag: "88e99accc9c23c9c8c1110e7470cade0317817916d8505f5",
            result: .valid
        ),
        Test(
            id: 104,
            comment: "long message",
            key: "d041e24e59b34d7a18128a42d8a7a52dcba5d79e5ed585b55c7c9e4946e5ccaf7e59df0f3da98c7d0523e4cc8f9d7da4",
            message: "5279618f1b41534910395a78ded968aee3431085b599c4f55eb5ff8a2e879bc44291d923de31009db1b9f7f81095afb3ea",
            tag: "8500f603ce85c030cfa05731758b6be3317b6fe8e99b7d48",
            result: .valid
        ),
        Test(
            id: 105,
            comment: "long message",
            key: "e1ce4884fd74a0e197c68ace3b29b552313af8e451e98d9ab8d0e8f8ee74143e8fcb6446217c0f3123a426b8ab6f62cb",
            message:
                "71154b9a657b905f884ba5140d5e7b9243fec3e03fbbdbb360c8194963ae43177b5502cd20f559eeeff8638d028c501926ebc7eddd132ccea29ead7ad0c95a30b9d325952cafb0ea5ec9d9d6fdeb63950d5d69c8bbbea702aed1d444da286807ffd6b36cb49902cba7abf9bda1b577c6",
            tag: "c7e9ae2a81de32280b518d055c2c9d7f0f5db6d06ad0e4ae",
            result: .valid
        ),
        Test(
            id: 106,
            comment: "long message",
            key: "8a242c22d1b54ce216ca03c88455beb128211a9f35af2343709af7c5f43a681451ea53a36de2e5048eb44a51681c6120",
            message:
                "ab5eee6b83869119f00dd3cc66dde75cb5700535a90e9b3e32b31434c297ef53f94659d7d9b11323161b2e66c6b9c9ad20e313303f81e88e471786c8e936011f78121e39630b2e0804fc97ce5cb3a34f26949439fe530adcea6e97c78b042e0817253bf75dd54335584122f5edd210341b6d93f58aa1b4de2aad76fecec44f",
            tag: "77392b18577ba8819fbd76fc73d45029e55e7ebecd58a320",
            result: .valid
        ),
        Test(
            id: 107,
            comment: "long message",
            key: "311c4bee7cf257b780135a2e4a6413e68a816f5d8462515dcb1c72494b6335581a9b60a217b9ff1c75e7768148f8df46",
            message:
                "63ccc3849c4c323cb6ce926877969048b849ee4af18e71eef52fe9f274a8678560f9a5d47510c3c98c8a08ed4c01a01e0a3663ef0cc6c3cdca6276d91e99b0d414263498fb64ad74b820ab52b37adeaf27cb44545edb8f09094992837b8d3a0baa2a101a49592eb889dc8bace4c71e3efcb9d4149bd670ce2f774d73c12f2a45",
            tag: "94674aaefc06eead22d15317900fa26c8df8cdfb252bcaae",
            result: .valid
        ),
        Test(
            id: 108,
            comment: "long message",
            key: "fb792867c8928f0503aa24477cebf42e0b018346e3619770b9e8f5097945e2e275ad06f0c12152366ac06e278c94090a",
            message:
                "0a63e6d91d7a6a18dbad879fb8e23ae351920391eb40fead6cba846768a2c6797ff347b4301327b09afc41f7b803af6b61f6d9b818e0ddcc02536d0543dbf1a87f2c5e020f6459094344b72596d548435c313544e92c254d54a70a1d6f6edd2f82540a1ea2e82125b0715fa0f890bb2be4ba0065d2ba0144854682aed041c1035996648e2ed671b7253ba567ffb999d91fd8e7ffce5c6dc4790732adae443435a454fe6c2a7c6708d9d5b2eb9292d6fbe5e026d65332b38c7925eff9beb89063cab63fbecb2ac0e1bb61a5b1e511f949c43a34ee26f1156e97793da97bcf5b5c67641384f268131b297857d719eeb6cafa3dbe9b8d0da55c98656f20e5b39b",
            tag: "1aaaff966c0a84bac791ab9e0b9b505d393073665732a74a",
            result: .valid
        ),
        Test(
            id: 109,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "45be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 110,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a84d07ff90b338e064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 111,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "46be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 112,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ab4d07ff90b338e064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 113,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "c4be81c415d283ab7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 114,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "294d07ff90b338e064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 115,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44bf81c415d283ab7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 116,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94c07ff90b338e064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 117,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be814415d283ab7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 118,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d077f90b338e064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 119,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c414d283ab7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 120,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff91b338e064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 121,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c417d283ab7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 122,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff92b338e064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 123,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d2832b7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 124,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b3386064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 125,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7b62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 126,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e065b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 127,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283abfa62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 128,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e0e4b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 129,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a42a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 130,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064903603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 131,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a55188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 132,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03703d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 133,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45189e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 134,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d66bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 135,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a4518ae5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 136,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d56bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 137,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45108e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 138,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603576bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 139,
            comment: "Flipped bit 184 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45188e5dafbcb97da606bd5b16d",
            result: .invalid
        ),
        Test(
            id: 140,
            comment: "Flipped bit 184 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d76bcf0214b1fb88c66b9414",
            result: .invalid
        ),
        Test(
            id: 141,
            comment: "Flipped bit 185 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45188e5dafbcb97da606bd5b16e",
            result: .invalid
        ),
        Test(
            id: 142,
            comment: "Flipped bit 185 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d76bcf0214b1fb88c66b9417",
            result: .invalid
        ),
        Test(
            id: 143,
            comment: "Flipped bit 190 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45188e5dafbcb97da606bd5b12c",
            result: .invalid
        ),
        Test(
            id: 144,
            comment: "Flipped bit 190 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d76bcf0214b1fb88c66b9455",
            result: .invalid
        ),
        Test(
            id: 145,
            comment: "Flipped bit 191 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d283ab7a62a45188e5dafbcb97da606bd5b1ec",
            result: .invalid
        ),
        Test(
            id: 146,
            comment: "Flipped bit 191 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b338e064b03603d76bcf0214b1fb88c66b9495",
            result: .invalid
        ),
        Test(
            id: 147,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "45be81c415d283ab7b62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 148,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a84d07ff90b338e065b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 149,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be814415d2832b7a62a45188e5dafbcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 150,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d077f90b3386064b03603d76bcf0214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 151,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "44be81c415d2832b7a62a45188e5da7bcb97da606bd5b16c",
            result: .invalid
        ),
        Test(
            id: 152,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a94d07ff90b3386064b03603d76bcf8214b1fb88c66b9415",
            result: .invalid
        ),
        Test(
            id: 153,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "bb417e3bea2d7c54859d5bae771a25043468259f942a4e93",
            result: .invalid
        ),
        Test(
            id: 154,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "56b2f8006f4cc71f9b4fc9fc289430fdeb4e047739946bea",
            result: .invalid
        ),
        Test(
            id: 155,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 156,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 157,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 158,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 159,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "c43e01449552032bfae224d108655a7b4b175ae0eb5531ec",
            result: .invalid
        ),
        Test(
            id: 160,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "29cd877f1033b860e430b68357eb4f8294317b0846eb1495",
            result: .invalid
        ),
        Test(
            id: 161,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "",
            tag: "45bf80c514d382aa7b63a55089e4dbfaca96db616ad4b06d",
            result: .invalid
        ),
        Test(
            id: 162,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "a84c06fe91b239e165b13702d66ace0315b0fa89c76a9514",
            result: .invalid
        ),
        Test(
            id: 163,
            comment: "short key",
            key: "08476e9d49499c5f52e37f80ece6f5a45459948806b48241",
            message: "",
            tag: "1b6cfc8709aab8075465f32e13b0b0f796cc34d93d7bed090f297dcf9fb75e0d8e285b1500b732d554ac97ba45f33e47",
            result: .valid
        ),
        Test(
            id: 164,
            comment: "short key",
            key: "213b44d8e1fabaff837ef30ee2542f9ab82ed70411dae78f",
            message: "ee0bf48585c186ff991b4d8607817c9c",
            tag: "54f4010d50f80bcdb4b84d56bc4ef30e4c68f75128214cf446b5145f6fff1326a209945fc21ab5e1f5d917559ea9b800",
            result: .valid
        ),
        Test(
            id: 165,
            comment: "short key",
            key: "b4afa9daaa8c944d73a3881f3221e42b34ef4e35f184e878",
            message: "cf607f6a0eb44ecbca81b6d1fdb595cee35f2353da02e82e28e133b9decd8fbb",
            tag: "d064a51fb109c3b1d443f13f41e90e14198f846080464547806d46a8151c4e3855a81f4af40915609095dd72f869aa1b",
            result: .valid
        ),
        Test(
            id: 166,
            comment: "short key",
            key: "89e46b66209548c80b0c830662223b49b0e3b895eb30e2fc",
            message: "",
            tag: "4b012c0c0da44ede2a427e85ace8ecc54b379e9e24f08d41",
            result: .valid
        ),
        Test(
            id: 167,
            comment: "short key",
            key: "f2c10ce8cb1cf3b363354473b027c1e53deccef03233be0c",
            message: "e1fa10b8e301e0348405770bc3fafcb1",
            tag: "2d088af29cc744e347124fbe4100cbcdebbae037ed9bf69d",
            result: .valid
        ),
        Test(
            id: 168,
            comment: "short key",
            key: "92e074442cc4c59e72260808d80d8e7b85c6335068917b83",
            message: "34eae27425ace17771e164cbb634306f352edc9c37bf608be8a755fb94148183",
            tag: "b7e6b7bb29c02e4635dbdc50d8be71e2ddf0a544471de285",
            result: .valid
        ),
        Test(
            id: 169,
            comment: "long key",
            key: "db6f9956c3f4ca6e41f1f7f14629d44c79e0353edbf3e310e6858bbc45a7cd57778a9053ba22a141bf58bfd434ad08648c7041a224b97a0d17e0edf94fd40b410a",
            message: "",
            tag: "0cb1b296255bb259f3b601b49b35524a5eca6c52360754d3d96dd521c905b1c1821d74965967d8e86d50de950fe4d635",
            result: .valid
        ),
        Test(
            id: 170,
            comment: "long key",
            key: "f03404bdb3e08f530d4c3a5f165d236012a4c45cd063e3e4483da088ec0afdb24e9639fccabb91f98a49dc2972e2981426573ecfe69c00c43a2d99a3107cef3a70",
            message: "73ed9fa2acf49d6c98bfc7d6c5ad9c56",
            tag: "b6132e5216f711eeeb44da3d92983fe5b6de5cd9410be71db8d3b07228341686aa60e7081e95f2e4b69bb7cd9648bc0b",
            result: .valid
        ),
        Test(
            id: 171,
            comment: "long key",
            key: "ee799e25edb1b18452e5ed174bc6b2185a6754417d6cc05d736d2ba9efc8367e4b05ba0a2ee525ceeab74f9804a8479130c328d671e34070cf174a003a1dfb5994",
            message: "ac3e7da7e578b9b4dc2424030446c7f6aebcc471445a9e0e6e65099caeec5b2f",
            tag: "c8607fca1888418166c550dd58d7a3976a6ecd0e4ca99b02fb187800a9c9ef909a6c1497c0652d4dca82405ab07f5eed",
            result: .valid
        ),
        Test(
            id: 172,
            comment: "long key",
            key: "063d6e12e670098adabe68192023b637bb6d8d713fc8436188c4ec06fdd084ce6d193f26c86a9560e1abc27d813fce2b3eac0170fd1cb72e1930a2776bc84d6c11",
            message: "",
            tag: "9dc2acbfa28a7ac5f2a5bdd4b1b2dbc806c48f96ce950eb5",
            result: .valid
        ),
        Test(
            id: 173,
            comment: "long key",
            key: "359318e6c6279ba9ebcb1675f5a98195bbf5d895da9c17b8329038be857dc395b12ae91a55598876593c1c20bc0172cf15126b7a6bf0a238eda3325d6dd60600ef",
            message: "7ad0c9098ea10e615bb672b52c96542d",
            tag: "4163737c219f7c5e743843dc3d36019c6585ea5d4e7cf24f",
            result: .valid
        ),
        Test(
            id: 174,
            comment: "long key",
            key: "d01cd898089d8a1eeb0035b0d332da80fbd3571b9192db10fa6f55f665ab192d7050cab643996e99254d9573e0cf4eeaa63afccdefd81614fe7b83dfe30e3ba19f",
            message: "d67c77cdd0af5d10e8cae887e5a609bb76a9e5597653773c303b82b918fdc59f",
            tag: "e7df527a988080749ee215ba0f8207838df38a37707a6330",
            result: .valid
        ),
    ]

    static let sha512: [Test] = [
        Test(
            id: 1,
            comment: "empty message",
            key: "5365244bb43f23f18dfc86c09d62db4741138bec1fbddc282d295e0a098eb5c3e37bd6f4cc16d5ce7d77b1d474a1eb4db313cc0c24e48992ac125196549df9a8",
            message: "",
            tag: "d0a556bd1afa8df1ebf9e3ee683a8a2450a7c83eba2daf2e2ff2f953f0cd64da216e67134cf55578b205c8a1e241ba1369516a5ef4298b9c1d31e9d59fc04fe4",
            result: .valid
        ),
        Test(
            id: 2,
            comment: "short message",
            key: "00698977f7102c67b594166919aa99dc3e58c7b6697a6422e238d04d2f57b2c74e4e84f5c4c6b792952df72f1c09244802f0bcf8752efb90e836110703bfa21c",
            message: "01",
            tag: "4d1609cc2c2f1ab5ddc35815ae1b5dc046f226bde17ec37a4c89ec46fbd31af2aeb810b196dffdd11924d3772bef26a7a542e0a1673b76b915d41cbd3df0f6a6",
            result: .valid
        ),
        Test(
            id: 3,
            comment: "short message",
            key: "ed6dc65dbeaadbdaab530a0d35f19f78a7bd93e698546c82751bf650c2a44fc8529033d088febeed288fb4c8132a59df0207687640c76dcdb270ac3af5f042f1",
            message: "a78f",
            tag: "0757b27e120559d64cd3d6e3cb40d497845375815181bd9b4e74f2189d09d01a1b3ead53701380d988958ed22bc379ace9d47cbcac1d49bfa7e14f1f44804c30",
            result: .valid
        ),
        Test(
            id: 4,
            comment: "short message",
            key: "463c5e696da0ec0d784388be775d1d91d94746aa8d3d2c209f56ac95ea54e7288329f9fb40be4eef35547e64c61dc51a4a1f3380a2b96420f088655ea9d85b97",
            message: "e956c1",
            tag: "ac4b1509391814ae5cb5a123e7a060601575c11d81b563bdc52febe6bb2c747b85eeddcb6748c98147a46a1cc9be6776d1a8e82ae4896b9c18da2ff351c56795",
            result: .valid
        ),
        Test(
            id: 5,
            comment: "short message",
            key: "4bc0d32e945cfdafd20d39be3820f9649727cbda5ab5859953a322cbde1ab7a514d7dcd14ba90905e70919bb86b85cfeaa375ee2ce2703711b938c8f4ab5f178",
            message: "b2aa48b3",
            tag: "c4ecdbd2efb17640ce6707e2e9d0ee5bfb98b91584bc86ab386437eaa37b0f2eb70500361105416c0dcecff389dc94c723fcff18cb801740962312007a195a23",
            result: .valid
        ),
        Test(
            id: 6,
            comment: "short message",
            key: "aca47f6350941a0efd8c3bac9064a554be337cde7d192f6fbf86d1b4db09b36531165cbae0a634206f71fa400df33352fff60e1fba4009ac6671cd37312bdd98",
            message: "bc993b1db0",
            tag: "89af2f5746cab89fda6993e00f1bf0cc70a77188945bb7b5409b536aec5533ad501db6ecfa3e516b580b7df9c8eadb3cf556ccc01668be984335bd5a6255d566",
            result: .valid
        ),
        Test(
            id: 7,
            comment: "short message",
            key: "b3ecae6f25c2f699f158b3ffcd0a7a575583e4c9cb56b5c22ef4273cde6c6734e84d7400749c17e47e8cfccafaf8b50c65eb47dfeb273d5d30a1181e37b27ad0",
            message: "f0361d58291e",
            tag: "4037a57aa279b5a07abe9389dcf508be9495a8257dcb3feba3f0801cd57574c30bfddc6df5df6567cd572c4e82735fd4e67b65e85b030f183a7f4457fb7d2c3d",
            result: .valid
        ),
        Test(
            id: 8,
            comment: "short message",
            key: "70ff24a252d65183bdc6b7c88751f850821141a61246727c3240b4f96088ae3278767a822b65735a28ccebe4c874bcb2c942882cb23f9dd87fe08fbaad5ae72f",
            message: "e18da3ebf0ffa4",
            tag: "878d488754bc796c70e11d5db77acda2e1796d86146e27d862586740c4d488ed12239e6fb4ab2925afc88168609edc048f8572536fae96e149d73d230b18db66",
            result: .valid
        ),
        Test(
            id: 9,
            comment: "short message",
            key: "dd4e05933d09711ee88cb4c1ceb3600b2b33808bc08d499387b331d9c7af49bc65b55172cf8083385a940e4b864b7b4b73ddf3bd513a6cbcac73878a879b4d06",
            message: "66948029351432c3",
            tag: "9968a16eff2b4eeecb2f9d11fcb105e8d8ca59ed4e69131c9de599cd8155fa4f33def1195a6b452263aad9265e16d4951841d7cd33c74c475da04497c02922ea",
            result: .valid
        ),
        Test(
            id: 10,
            comment: "short message",
            key: "fbd32caf8984fc4376d10daa7288db8e6e74464bdd94b448adab4497b319e9a6dcce542f82a7ff2e775d12477c880e460a9eab8efc49fcfc8c5476cb4b08954a",
            message: "38a2586a2883953cc4",
            tag: "e0c69bd034cdec5b48150fdf3a4383456a7626d4405df52dc6c2bc8fe93bd87e369e06a781ed80ba8b1fe1146c4df82b6a514412358b31b77b9b79c7a91ec9e4",
            result: .valid
        ),
        Test(
            id: 11,
            comment: "short message",
            key: "fd4c3f6b2137513616c28ed4d8638f867ad0b97188b73fc9b36f3d52b82d72a49b9dc1b8b25397eb448054a8d38d838e7a88b4df9c263aea1b968771d5ac5756",
            message: "86b4e61b3b7d650044ad",
            tag: "29345d7da44e2f228e8d502e29fb655da3676a481f9947c8482502ce070b3da5065589d84c02a05cd774b4bd5a15b668c59bafc192695aec43e5df3a82301745",
            result: .valid
        ),
        Test(
            id: 12,
            comment: "short message",
            key: "f95baea535f477d22b405c67d927f59a9e042c46297a1681bcc16fdbe1b2cd59675a221351a78075981e7eb4998066768801cbd7a85231114d7f27f9bdf24899",
            message: "5a34dee4e0982d458efffb",
            tag: "63867bb3e82bd4a5f715b3dd67ba3625666e458c5e3d75804709f80b6dde6f774ea223ba9e2536c60ab636dd12d07b217234a490ea9cae4fe673215d33f8c57a",
            result: .valid
        ),
        Test(
            id: 13,
            comment: "short message",
            key: "4d76ae95a123207e01c6d22d8b587e63ba682963e50961afff531160a9b9aac6c772c5e8bf918ddecbeb56455ea64710e51ac21e3bb9af4b24eaa8535b3c2924",
            message: "2c31f2d986f68a6d6a96c4b0",
            tag: "9d4f9549ac134a6f60f17fd0fbc80f55426afa73cdaf84a806d98dfffc94263178116f76aadca95a9243a9128f5f66d3e7f33e72603d4b35ab90ab7d1e870ad7",
            result: .valid
        ),
        Test(
            id: 14,
            comment: "short message",
            key: "0da7fa1f5d217951e3e343cda81f232deb71764eb49e8510bc28dba8eb62afa2a98b6f0536adb10250c74878fe649f47bbafdf3f722fa150f66e83f65f606ab0",
            message: "83511de190663c9c4229ace901",
            tag: "11bd76ba2fd5684e3faadd44abc05d32661472ae4c75fd69e62e47a2d462e483ab5fd374070e648017250934d486fed55e68f4338547fb5dc54d4bed894c1c2f",
            result: .valid
        ),
        Test(
            id: 15,
            comment: "short message",
            key: "cec9e9f25ed9a017004a7882b1e44e8bd8fa3203c50cb6058455ed4f2a036788d46fcd328327d0d86b1abae69f7bbb96e3d66373ec8bd45075890879a83f4d33",
            message: "80dcd8ba66f98b51094144e9b8bd",
            tag: "c69f1787bf7804bfffd9da7e62f58c1c9f599ccae2ed4fc6abda1be48620afc797d59d4adb396e1fa5d18b8c1aa1c7c15218a9f9e3aab226119adad742641089",
            result: .valid
        ),
        Test(
            id: 16,
            comment: "short message",
            key: "bbe25649ecdf54ae0028fb923cc8c28ec00e10e2d44214590781238a143b75d54efb037eb9f53082a8ab3d8876daf4dbdc2483c4ba222797fe20da3b7730368b",
            message: "33f630088c0d24cda98caff1a3afc7",
            tag: "c803ca833e851418a3d9ed764f8c83f481060141eb1b2bf64d7ee7991b041c48bfc747bce13d69722f63944085cef8e7a166270530fe31a2a525a99b8a75f1b1",
            result: .valid
        ),
        Test(
            id: 17,
            comment: "",
            key: "f5e2b9e2313f4f807cb3a924a7d4943fc3fb475d8f1a1b40ce09a37770f621af8977729cadf986c98c75f08a4fab4280538e09e7e51e87a8d62c03411bdb8d24",
            message: "74ef623c83275ae99745bff7e6142afa",
            tag: "471055f7a2d44758e7d7837db85c33626b8306760eb45e18d4ba8dfbcd0d4279fcf8b539ef7b165eeabf5457ee2c41e52d07e9121da02c988f08162f86bdf208",
            result: .valid
        ),
        Test(
            id: 18,
            comment: "",
            key: "8e323d5fb4752d92a6d905c512b287d07b21ae50002d026ff0388e1593bde9998dd02321e200d148f5fa2e824b37e9f5a77441794b840bedd552d1051c1ddd8c",
            message: "4daa229b009b8984354c2ec3e7973e0042",
            tag: "93a2137cc84e2fa1439d7c239767b3ce653d634c58a4590eb61af9d3ef986445220aff3554de45a1b0933fa06d3d64460418910977d8d9ddb2eb04963c816841",
            result: .valid
        ),
        Test(
            id: 19,
            comment: "",
            key: "465bc1ab2125cca29729d01df044e393b0677defdd939280a3aa141224efa06457e623056d02f6c36eca3dfc4a7476dd36b97d0c2d60c7672129189e73b6af8f",
            message: "dd84599b47ba9ae9f2ad0c8eac678485433eb6b1dfb7c998",
            tag: "9fff43a83c71833211f9d60eeef4166965c41a37c76634b1bdf9c5291df75dc877668f2287bcf8108ea9e03d061a708db2db08687eda61fa97b1ca92dcf22b92",
            result: .valid
        ),
        Test(
            id: 20,
            comment: "",
            key: "b90226798dff2ffb91d1ee4103f26397d0bf84c13c1ec717392c5fe1d4d0f4dc790236d759fa1be852e305da585a3dbde0d3912bea60d6b140c25645eb00943f",
            message: "aa29c372f136993c65ace5e1d62078806eb787913bb35af33371056359d354b2",
            tag: "493a727536b07d434a7fc8df6b70989148a8d94cadb9761ad845ac5fde2068f9565e68607b531b0f307d7c17ce0a2ba69fb1ac1b0c716f93904eec75669e70b7",
            result: .valid
        ),
        Test(
            id: 21,
            comment: "long message",
            key: "af1bb91775cb40c73983f119c927a2ce8f7b954a6274ecc1cd96019e5c417af4b094376194eae71c7f68f3345654d5d9f8198a697b41ae251e82308accd935bd",
            message: "75ededdfa7f1df1dc144fb195b27e454640e3f897cb564222f05e8aab0c6024f90472afea6e7254ed25134ea43452a",
            tag: "b53d564086a745b10d88a48b50ed8b53f4c83fd12bf56a75108074de9b343cdf0668ce8b6a3d884ba2da5f4c957f1319e26c0813c99a4269c171ad80981013a2",
            result: .valid
        ),
        Test(
            id: 22,
            comment: "long message",
            key: "513e0e7622eabcb6bfc81669dac903df46daea1240f32248bbf4fc61f1f9b13b2c3fe1bcc97540d30065be9eee41e51748bc42c16a8c8269fbe2b6f625c19228",
            message: "81d8650937f50871a66af71605ea4fa9d6c5d7a375774c2280eb34aefcee8c0ef83345bc547e4de7cbea482369b25a93",
            tag: "9d942e4585742ba118bda6e132510af3b9297047d364f76b2a0d1fc803849b06ccac0eaa427934055c9d2e5a5da19cf17299ffdab65089580d10ff7207c9ed03",
            result: .valid
        ),
        Test(
            id: 23,
            comment: "long message",
            key: "627c9a72247d07b0cec8346277468311c7401fc4cecaea8e22e13ece4b352c8f7a7eb1ba81ce348a08670438c97b8d9e883614d550f1ff16d636975c59988c2d",
            message: "118e0468cbb52f93a3396ebfaa114881a98a4101f4ff912ced47ecfc73b27f52205b7a5d4f3899506f9e34ebf99460da7a",
            tag: "a186e08c7731d4bbb1d5342a105ef48f5353c5c542277de607831fcbbc8d0b9fd509c74bf9e352ee739792ee3cd6382f96e70adb589fdf1fb031d43eef1a595f",
            result: .valid
        ),
        Test(
            id: 24,
            comment: "long message",
            key: "1e981d0cbbad5bea9480d836b4704bf3147663b6ea59e1e0a280fb45d9b85d445dc972159dde301c6f1e66681f95642dbb9a9218c00d0cd724cb02f3bcaea2ea",
            message:
                "440dff390688c9fde31c17fdb61c1d13899f9544a986324c34d5eb07bef9a4436297f4a7fe16de5dd7b24e0c7c129051efe6f2dd0a21aec05c3e3c8f6fa30d9c0cbd60d840d14f0b2a928bc7189b9de4a6a731151d6b31e6a0ecae75095434737be8c3db11a6a697d0616c78b97041de",
            tag: "c52eb5d18e90687248342a84dc0241c680e992b88b1409275df7e347c99169a50cd780eb4726ad759e2a027fb091354e3d7c7aba8a21f8acd1d0e21236af5f98",
            result: .valid
        ),
        Test(
            id: 25,
            comment: "long message",
            key: "ee8aea2a52eb7e0c1120ab736b1a825b12610063de9642c594766c020cb87314d8ac94b13072bfbf3c019b4aacb1d2695cdd7563a26f574e12559906784d853c",
            message:
                "a3951f1d18135602fdadceeef5741c24ad22756160d0c55e51b788af952adaeb13e18c24c6b09672f405d7ec3d49b0bd86c7f8691b6f69af49175423215cf57d7c08a54ab0b0293e685c9aa250f1599d78193a00af822dec4b56fdb41f0343ab2cf85ea27bb2e650930f5e8ca836833903b053b3e06899b4012a6532978d90",
            tag: "d3678ca7c5c1aa21f12eccc21a1add0b3eb12ccd134033570468191e51b058c61f2a7d88f2ca6c652c29c65c491bf1f0252bc157bdd77436ff55204eac6dfb0d",
            result: .valid
        ),
        Test(
            id: 26,
            comment: "long message",
            key: "ecd1861a12eaee48aef1d7ed278223b50d3416dbff81e976c56ecd4b1a1bc8892b584cbcc72370ff5e976a6af1790caa32f9ea912855914c0315979578fbf165",
            message:
                "5779c56373a8e5db43bd65c0453ce23144230d43666d717a3b59d2e90f0e10732376831d7281cb23dd5566e5f8c627d00d39650139ceb87cd47e921d65d6c1cc7712ac4bd75bda8828e68abc968f4160ed91b28946c9d706b0360bbbdd65f47ef9983c50f2d09d05c3674c0943ea4af54c381089f9b846dd69ce908e0f6eaaaf",
            tag: "d377e4efc39f25ca751452e79dcb5661f8adcc06570bd3f710e03854e032286ca477e6a620647958fd31706463b542ddf617757875f349c61109358d04f6dc58",
            result: .valid
        ),
        Test(
            id: 27,
            comment: "long message",
            key: "71aadbf330ea133b46c939d12e603896902e8df638597c98872dfb5aecd5161bc84095221de3222367012f45c6d70701e862ab000e782e91b505b21b4e212c38",
            message:
                "e6d7b0280d2f7df83fd26562fcdea2597cf687a9c9fa194f655c44d3271b881f28adc436db8e0437ff4dc5d38356271c338829c3e2d9ba4ac1777c94886983d4b72c275bc00e4f7b06c5ce38a2fe549fe53761857f236da705fd03790b41cc6f759f41aa206feca7ba5486f4fc9d09f35c8e0887241291882010414ae41b8b384a715a409be13da17bfd60d3fbd4b8cb3cc7c26043807264a20b9a5c02725e742fff03e1806b38af357ebf8c79fc4c38b007bf0613286cf063e45482375475e6c426d4f70057cd92efcb2dfe86e45bdea399273a5e0f142221fae206800555c01b18533295f577e23a9a7a0aa072823002b9096501174d3bc4aac33e0dc600",
            tag: "0c1cbb2f196d3d1af5f982a330bf1d9accaada72cf6c254658cb32bfd8705481abd2e163a73338700f0d961ca02a31b600df04faf311cd06498557831102f80f",
            result: .valid
        ),
        Test(
            id: 28,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d39b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 29,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "be301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 30,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d09b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 31,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bd301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 32,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "529b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 33,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "3f301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 34,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29a9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 35,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf311cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 36,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9ebf87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 37,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301c3fb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 38,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f86809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 39,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb466720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 40,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f85809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 41,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb766720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 42,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809606f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 43,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566728e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 44,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f24109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 45,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e22f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 46,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686734109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 47,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720ea3f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 48,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f36109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 49,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23d166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 50,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34108fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 51,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f167e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 52,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc618d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 53,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24965c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 54,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc518d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 55,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24a65c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 56,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fb4718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 57,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e2c865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 58,
            comment: "Flipped bit 504 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388d",
            result: .invalid
        ),
        Test(
            id: 59,
            comment: "Flipped bit 504 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca53",
            result: .invalid
        ),
        Test(
            id: 60,
            comment: "Flipped bit 505 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388e",
            result: .invalid
        ),
        Test(
            id: 61,
            comment: "Flipped bit 505 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca50",
            result: .invalid
        ),
        Test(
            id: 62,
            comment: "Flipped bit 510 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb038cc",
            result: .invalid
        ),
        Test(
            id: 63,
            comment: "Flipped bit 510 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca12",
            result: .invalid
        ),
        Test(
            id: 64,
            comment: "Flipped bit 511 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0380c",
            result: .invalid
        ),
        Test(
            id: 65,
            comment: "Flipped bit 511 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8cad2",
            result: .invalid
        ),
        Test(
            id: 66,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d39b9e3f87809686f24109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 67,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "be301cbfb566720e22f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 68,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9ebf87809606f34109fbc718d6abbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 69,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301c3fb566728e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 70,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809606f34109fbc718d62bbb09c278cf05a206adf21463e1170362122e58272a31679720b254cbd63a7c6d696bf9283f9c6897e7d792483bb0388c",
            result: .invalid
        ),
        Test(
            id: 71,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566728e23f166e24865c316f21619c7c15033cc6e8ebbcc8c5c5ba3e7e2dca7b011bf4cec4c7e7d6cc41bc10c3be36e8320c50aaf6c35f04ac8ca52",
            result: .invalid
        ),
        Test(
            id: 72,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "2d6461c0787f69790cbef60438e7295444f63d8730fa5df9520deb9c1ee8fc9dedd1a7d8d5ce9868df4dab3429c58392969406d7c063976818286db7c44fc773",
            result: .invalid
        ),
        Test(
            id: 73,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "40cfe3404a998df1dc0e991db79a3c690de9e6383eafcc339171443373a3a45c181d23584fee40b313b38182933be43ef3c41c917cdf3af55093ca0fb53735ad",
            result: .invalid
        ),
        Test(
            id: 74,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 75,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 76,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 77,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 78,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "521b1ebf0700160673c1897b4798562b3b8942f84f8522862d7294e3619783e292aed8a7aab1e717a032d44b56bafcede9eb79a8bf1ce817675712c8bb30b80c",
            result: .invalid
        ),
        Test(
            id: 79,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "3fb09c3f35e6f28ea371e662c8e543167296994741d0b34cee0e3b4c0cdcdb2367625c2730913fcc6cccfefdec449b418cbb63ee03a0458a2fecb570ca484ad2",
            result: .invalid
        ),
        Test(
            id: 80,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d39a9f3e86819787f24008fac619d7aaba08c379ce04a307acf31562e0160263132f59262b30669621b355cad73b7d6c686af8293e9d6996e6d693493ab1398d",
            result: .invalid
        ),
        Test(
            id: 81,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "be311dbeb467730f22f067e34964c297f31718c6c05132cd6f8fbacd8d5d5aa2e6e3dda6b110be4ded4d7f7c6dc51ac00d3ae26f8221c40bae6d34f14bc9cb53",
            result: .invalid
        ),
        Test(
            id: 82,
            comment: "empty message",
            key: "eef6bcf16ef7ae17326a33f22d1406ec1bd3f866505f4b2e4fe8b45bd62ccbd85032a9899facf2db0c93a2345cb8892afb74db549781211dd8881a8c8e25c171",
            message: "",
            tag: "75f6975e3500be4fbfee1bc95644745ce9f8d47b6f3818a48ff34e8c2b186ba6",
            result: .valid
        ),
        Test(
            id: 83,
            comment: "short message",
            key: "838696e6190c874c3717b8be0cf063ca6d60760987d1a33703e7e35eb173e5ae954e741a37935139d612149e76f6ab2a370604f5b4a68bee87e309240a9ba3d6",
            message: "d8",
            tag: "5bcf44539d8783bb708e7f5dafc4d683bcaa0d240c902675bdde059f944dacde",
            result: .valid
        ),
        Test(
            id: 84,
            comment: "short message",
            key: "fa999ed1cfbc5c43afb16f22d024e3ce645e00b06712c93b946167c9c2c037d192f0f3003f87c43a71166fe1a3c5824c348673a2f0f3c475706985940f6b02a2",
            message: "cad2",
            tag: "9a93f4728aa5941da160ec707f14b7e9ee1e768c7f627269543430d2fc681e90",
            result: .valid
        ),
        Test(
            id: 85,
            comment: "short message",
            key: "b53fced8b7b4aa59d3b56d91e1386763c39e351c2f5ad6a4885e442ad894d5181c5bfe5c05280a84ad19d758e359bf8171fe652988fcf9d1458ea17364ca8fa9",
            message: "d3393c",
            tag: "02c4968e86d1c62837a41650d3199ca6b3c59b8227f55e0ba40e5e3904ab512a",
            result: .valid
        ),
        Test(
            id: 86,
            comment: "short message",
            key: "3f0cbeebe391c6491e77c57a05e85a16f0b5294d19f9a7f3390baf7a2051fbf980e041ee45c9104a9126a6a7ec182eaec27a99c1a7a3f5a1e8cd8ffde60641dc",
            message: "bebb0392",
            tag: "8d68dd7d67763e8eafee0029d01e96e6a09c4ba09e57a2e5bde3bacca213c695",
            result: .valid
        ),
        Test(
            id: 87,
            comment: "short message",
            key: "4a7f110b92241badc907ba3c61477bab0953a851bf327425e858fc724bd33ede2a4a5018fe71aab434bda8eb2464a41577c8d570530c460f7c8bc0172f1ee0f1",
            message: "40a333f4cf",
            tag: "5feda3366ce9f5ac3402c977a4062d33c09e2c9a3d0c2dcda0c8d67b4bbd1a37",
            result: .valid
        ),
        Test(
            id: 88,
            comment: "short message",
            key: "c6c95bf9facab295cebfa4b907855874f57a5c1548576ad8bae694a364f5e58dbb8c8dd49330b2fdd1b71657d211db2a6569a9f3a356c0c5b3c4efbd5b6777cb",
            message: "4cf926af475a",
            tag: "0a748aa33762d374aa04b617b58d129ad1aaf252a40463fd62ce924e21e6d52c",
            result: .valid
        ),
        Test(
            id: 89,
            comment: "short message",
            key: "0d3387fe59e8e7c43c928dac7913826dec4d63ac3c8ee346ba7caed9505b9e63ff8942cde90997e8dbeaf6e17ee187c0a84a1853952d866c15f9a32fcee6a82a",
            message: "2ba3bc3cd64bc6",
            tag: "cc7e97630884bd8ad56f6d96fd34690eab6c8ad5556b519db3bc3c6083c82d3c",
            result: .valid
        ),
        Test(
            id: 90,
            comment: "short message",
            key: "3cb9ce565388a6f0454a80add86c7e107ea537d7f468a0648930fc37172cf7b4ca9058033071c354a20a608e2d46e98afe46435a344362989cbaafac18859bba",
            message: "33ce498e1f94f412",
            tag: "76335ee23ee1dc258812be373bb5f95918babed0b69e565e00ee3af776c5a5fc",
            result: .valid
        ),
        Test(
            id: 91,
            comment: "short message",
            key: "c25f45ceb2a5597f361445fa41a9019f41a6e6d7f144203f29c0b9fcea362d60894c3cadc1ce25d53da362e464c11fc6e169e3db2ea1cf40fe08fffb429b1a5b",
            message: "81978af4795c50f89c",
            tag: "bf73218544d8458e6ad00727b236f833d281723d7dcae4d1019b70b9d6e8bc4d",
            result: .valid
        ),
        Test(
            id: 92,
            comment: "short message",
            key: "b458764ee273f391cb718f64a1bca64c96a870d9426d6254ee37e5c93898d6a5ef68e9d3b0e057a3c396faa834a29926a9680cfa903d2a605b85407bb24c8cee",
            message: "d804dc2a1e146f62b621",
            tag: "5b25843416467b9e0a24cfab67d8fc27e0623ff9e01b2204b5afdf3e9cc05d1b",
            result: .valid
        ),
        Test(
            id: 93,
            comment: "short message",
            key: "7cbc5778f70595fc211cee3a93e17ff7f25a1d9f3766f8eb70eb1e08c9420a62bd89e8b7d834cc854d059afd413e4d9c062a532e015928528c7f5812dfebecac",
            message: "4017e0ffcaac4c485ce7ec",
            tag: "66b4191b37a6f78809c434736ed6ac2273c04a11219636e92671ea05bf6dc299",
            result: .valid
        ),
        Test(
            id: 94,
            comment: "short message",
            key: "937b9711d670daa2359920e47dd6d0fb75275105b3ef07bb4a31d3c4b99baa8ff79ee4b4a1b4a5b250d0fd7b4721e04a7b06035b1d0c9d739597707839018bce",
            message: "6991810e9788af7aabff8eb4",
            tag: "23522de80ff6a3a6d8fc1bf9b632e1600df53c59f38589a6f2ae9b95d940a340",
            result: .valid
        ),
        Test(
            id: 95,
            comment: "short message",
            key: "ad37630a280b1a75ebed1984217150a400a55dca2362a8eaf3c907858d0b45db3e208c316d033854eb4284f71117d33876e0e203ca922d26f9b76d94cab0d4f3",
            message: "7c6f2fd83e5691827be38e49a0",
            tag: "b609c0b5d359061ac066bd3bccabc98493fd33bac8fe0e3f2e2b4758cb6578b0",
            result: .valid
        ),
        Test(
            id: 96,
            comment: "short message",
            key: "526aa2645ab71229e2c60f68bd5bbcf0cea0978a0a9c60cf695e81fecaedecfa0362c21747eaa995975208ca35cfa6bc2b95d1c2afcee11275f43add6f026d6c",
            message: "681bca550fe301f2dcc1e38b53c1",
            tag: "1f1f50dacb3dc35b90429c0f9b31edd239a6af4c09d51095cb39ff11c7c26598",
            result: .valid
        ),
        Test(
            id: 97,
            comment: "short message",
            key: "6026a9047a07ccf197fde09c8b9f15f34bc52472b7d1ea4673b4914a0e1c3aa4cfe8d6ef12d4d4019f5ff3ac0adcad7358490874155daf41da2f74aca1cd894a",
            message: "ce1d869c53041c5f6acdda7a05af15",
            tag: "bd2d678ceadd71680f9987c88d24c49335cb985af0bcf8e23fe810e83a920f13",
            result: .valid
        ),
        Test(
            id: 98,
            comment: "",
            key: "a03d2c543c302949c51b662f43114c1305a8f6961ae48342803d3690dc18255fab924965536a79bc38564c7c97cb8cc0209786e9f76375bf181529cf7f93d954",
            message: "697617ae31f19b8a6ad4b8489bfc3db1",
            tag: "577d62d7279b39a0d71e2f80833425ed43e4a16233eeb5d251f766db0bf7a58c",
            result: .valid
        ),
        Test(
            id: 99,
            comment: "",
            key: "25843665d39c3ae9a7b3e4427e2bf7785281fd2594bdde67860ca9b8fa11646469d1645ae8ca3825b8c551f9eac3da0660d8c2e2e3bd23d34395c6775dcdfd2e",
            message: "74082cc5d14db1967442d66aac6092bd23",
            tag: "b373ac5fb1982b9d47d28844e969d51680dc81d21d556c2671c29c11dfa6e340",
            result: .valid
        ),
        Test(
            id: 100,
            comment: "",
            key: "4831ab4962a2d2436091cbbf388d2ba042b472a262ed8373c85d047c702adf73a87eb097e72d91d089b7d1504a7f7d8abb3bc2c44c1340d6c16c84ea9269e64b",
            message: "2803c2f4e5b4bfccd2b407469a6cb5ef21fd14a682636397",
            tag: "641f29925c06aa01086c8bce89d99e1456dc2ad4b1d3364442187ce4392838ee",
            result: .valid
        ),
        Test(
            id: 101,
            comment: "",
            key: "449bb57d046551e1819b3c994122c3605954317d0d76212284a3328c226732cbf4ecb442a582c8423888aaed946e5eec2be66e127f1e2e29b66e68b9b4bec4d1",
            message: "79004e644389a11b709bc0a23cb8592f9fc7960bfa46132cc1ffb9747df37dec",
            tag: "c054667d992cc1e84fa5b13f6402125b4bb6fd2900dbcdaf8b8644c82edadc2b",
            result: .valid
        ),
        Test(
            id: 102,
            comment: "long message",
            key: "ff97b77020861a0ce00eff8de9e701aea8c6de0fffd9b4c1342a416d357fce35a7016c64ccd38e2bdf674802281c2234153dd83aacb948966dc87ea4718fff75",
            message: "d7e2d2437b7067a30f04529041960e041e281737d1e0daa8cd50cc0b264716e117aa2fe9a7e39c2f178c607faa50c2",
            tag: "062e9c4609a3b1d5df277a33ac1c7501df81ec1ddf460b0850a2aa332d07bfcb",
            result: .valid
        ),
        Test(
            id: 103,
            comment: "long message",
            key: "f4daf370c4f437d8a85391ec455e34540be8d32df8dfac05b166ae72ec1cc608f8c177b30dde8bf07c9d434732c26a6e530b182c7ab21093eb79d0bb5be85e53",
            message: "f60418f6c54a25fabf518273088619c0741c1c7187de93a0cf6a03f4565f1765de656754541b860137f3f8455de7c403",
            tag: "4d4a568dd26d27267d0772540ebb0b94d44fbbb15a1bb749a570ed6313ee695b",
            result: .valid
        ),
        Test(
            id: 104,
            comment: "long message",
            key: "3be95e879421ed7856269eef39a2070fae406cec5e30b50d92792df5a37de98595684eaa9205587ca607eeac8f96592f458f63434b7dc82596d3e4a1a16c3d59",
            message: "c64f7c970a441c6c503838a491308c783099eac52bd35a217978a64dcec84d34186ab3b74f20285d6fea2165eab4da3d2c",
            tag: "4ea9e2f08870c30cb68d419816deb681cfd6ba62906e6b4a8088efcd9fa4edf9",
            result: .valid
        ),
        Test(
            id: 105,
            comment: "long message",
            key: "b5eb53586b948587db3dd46c43ad65498a5079157562e4074c9c20d097d0c97f19db4661fb2dd11b87a5ccba2c345642618f561d00bf87dffc66762e45e0156f",
            message:
                "9e8ebf96429955d60b925a4111745ec7028de24e694a6d2eee1dbd5e820ab9f00beafde09f95095933a02f251297282b0cf67c518397655841f230e1d9ae5ba93150d4375dc7c0738b99850b07d5a442994e68dc813d55edefa6cd063ccb202711d97ba674efa02ddbdc692341e77cfa",
            tag: "6a5b6272df7fb6315293ce22483511d700a83c34db6b0ee4398b4a770241fcf2",
            result: .valid
        ),
        Test(
            id: 106,
            comment: "long message",
            key: "fbc678235d596980268730a7aa8a3c25095f1dbcf7f830990716a510c44e62b1ae8ce095c65e1852bd8a09f25ab93415ae736f22b2c68ecdf3c0f71e15a057dc",
            message:
                "ef395738f2b3bd7a0649eea75e734e5c79baf21358c7ae96c63a58e260266c7bfa869664c5d10e87c26d0f5edb3b5f73900c1d9a96a5a2c2912506c19dff04e900b8d5d63e1bb606fe3d5a229b642b1ac59e08a4687a7aade3de16d183131ddd02da988ff826e88b74ba0c5c41cfcd8570cca59fb3304d588f7f7e63dad47a",
            tag: "84df3338f502e65866cf2077f6776341a89dd2234961b474d5b7438d1836fd6b",
            result: .valid
        ),
        Test(
            id: 107,
            comment: "long message",
            key: "d8437b093e170afc30fb68d873db6dd67ee0372b6c5feb124d548abbd93304a082235a170a9d326268d0cfc34264d8ebcfcbcc0dc0ea7767b650dbcfc7848f91",
            message:
                "0fb91bb043cf3d49341482eacbab92da92117bb6ec03b518a93c9d59e54702c6a21ade4f255870cb52da4a24b36856b0cbf8b122d2fd5b0219aeacb6e292c95863921789092d5d65d5a9389231670e38be31d8b76630650c77edc23773d5ec9189915560ef6f45a4275f85957d8762916d8147ef43ea6f438d066227354df26c",
            tag: "4b9b51f2c7d725269a5bd735d4251cbfda71ea5cf5c046379b439ddff766d21a",
            result: .valid
        ),
        Test(
            id: 108,
            comment: "long message",
            key: "d29225e3042b43d4eb7a9399f224424b5b4dd99031c8abf609d3a6e3175897134cc7ba8a6be25d436d41a757a2daa4e1b03f7c3053ee8cada19531d48dab93e0",
            message:
                "1fdad8cd37e115ef8131d4619b5d61a9827a11b9c25c5b8220b002d5b7f6e2bc30a7e2f3d103dbcaf849a255c20ec5d1b40a623e398d76c5b7f07fe305181cd5bee29de3360fed55f69063e6a8fd2ef31291e4d7c3908449466b4ff1166959ff1f2e86eb48a7ed11bdcec2fc2dfb6684b36b8d0b68e0f1b23ef11bf5907d4a2b162cec26f31b6d5d9892a27b3fad7a5549858dad530bae193d9b60d42d7ad2a66476a3ba4bf7a27ff9d0f885a540bf181caad71a235eb348a23d053ba2db7aed8d7d01d96dc9f780e2e426c72bb63fcb3fff44c14bb7b0f8af3552d67ee6761092c757627d19c080499c247d13b431699397159b1b71c6274584959d5c30f0",
            tag: "f9ad00420ce909cd050fdb84dcc70f00df97928968d0aca51db2784f0394898d",
            result: .valid
        ),
        Test(
            id: 109,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d39b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 110,
            comment: "Flipped bit 0 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "be301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 111,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d09b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 112,
            comment: "Flipped bit 1 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bd301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 113,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "529b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 114,
            comment: "Flipped bit 7 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "3f301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 115,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29a9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 116,
            comment: "Flipped bit 8 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf311cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 117,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9ebf87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 118,
            comment: "Flipped bit 31 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301c3fb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 119,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f86809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 120,
            comment: "Flipped bit 32 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb466720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 121,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f85809686f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 122,
            comment: "Flipped bit 33 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb766720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 123,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809606f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 124,
            comment: "Flipped bit 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566728e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 125,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f24109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 126,
            comment: "Flipped bit 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e22f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 127,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686734109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 128,
            comment: "Flipped bit 71 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720ea3f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 129,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f36109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 130,
            comment: "Flipped bit 77 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23d166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 131,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34108fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 132,
            comment: "Flipped bit 80 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f167e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 133,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc618d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 134,
            comment: "Flipped bit 96 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24965c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 135,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc518d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 136,
            comment: "Flipped bit 97 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24a65c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 137,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fb4718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 138,
            comment: "Flipped bit 103 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e2c865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 139,
            comment: "Flipped bit 248 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170363",
            result: .invalid
        ),
        Test(
            id: 140,
            comment: "Flipped bit 248 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba2",
            result: .invalid
        ),
        Test(
            id: 141,
            comment: "Flipped bit 249 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170360",
            result: .invalid
        ),
        Test(
            id: 142,
            comment: "Flipped bit 249 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba1",
            result: .invalid
        ),
        Test(
            id: 143,
            comment: "Flipped bit 254 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e1170322",
            result: .invalid
        ),
        Test(
            id: 144,
            comment: "Flipped bit 254 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5be3",
            result: .invalid
        ),
        Test(
            id: 145,
            comment: "Flipped bit 255 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809686f34109fbc718d6abbb09c278cf05a206adf21463e11703e2",
            result: .invalid
        ),
        Test(
            id: 146,
            comment: "Flipped bit 255 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566720e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5b23",
            result: .invalid
        ),
        Test(
            id: 147,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d39b9e3f87809686f24109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 148,
            comment: "Flipped bits 0 and 64 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "be301cbfb566720e22f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 149,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9ebf87809606f34109fbc718d6abbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 150,
            comment: "Flipped bits 31 and 63 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301c3fb566728e23f166e24865c396f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 151,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d29b9e3f87809606f34109fbc718d62bbb09c278cf05a206adf21463e1170362",
            result: .invalid
        ),
        Test(
            id: 152,
            comment: "Flipped bits 63 and 127 in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "bf301cbfb566728e23f166e24865c316f21619c7c15033cc6e8ebbcc8c5c5ba3",
            result: .invalid
        ),
        Test(
            id: 153,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "2d6461c0787f69790cbef60438e7295444f63d8730fa5df9520deb9c1ee8fc9d",
            result: .invalid
        ),
        Test(
            id: 154,
            comment: "all bits of tag flipped",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "40cfe3404a998df1dc0e991db79a3c690de9e6383eafcc339171443373a3a45c",
            result: .invalid
        ),
        Test(
            id: 155,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "0000000000000000000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 156,
            comment: "Tag changed to all zero",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "0000000000000000000000000000000000000000000000000000000000000000",
            result: .invalid
        ),
        Test(
            id: 157,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 158,
            comment: "tag changed to all 1",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff",
            result: .invalid
        ),
        Test(
            id: 159,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "521b1ebf0700160673c1897b4798562b3b8942f84f8522862d7294e3619783e2",
            result: .invalid
        ),
        Test(
            id: 160,
            comment: "msbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "3fb09c3f35e6f28ea371e662c8e543167296994741d0b34cee0e3b4c0cdcdb23",
            result: .invalid
        ),
        Test(
            id: 161,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "",
            tag: "d39a9f3e86819787f24008fac619d7aaba08c379ce04a307acf31562e0160263",
            result: .invalid
        ),
        Test(
            id: 162,
            comment: "lsbs changed in tag",
            key: "000102030405060708090a0b0c0d0e0f101112131415161718191a1b1c1d1e1f202122232425262728292a2b2c2d2e2f303132333435363738393a3b3c3d3e3f",
            message: "000102030405060708090a0b0c0d0e0f",
            tag: "be311dbeb467730f22f067e34964c297f31718c6c05132cd6f8fbacd8d5d5aa2",
            result: .invalid
        ),
        Test(
            id: 163,
            comment: "short key",
            key: "14d93759fc28f3319ab74b8167c974e800f032344dc2747ec0f4945061a47827",
            message: "",
            tag: "68934dbe948d9a77a5e0a92ed98254fa3b6c93c8bf5eeaa912b7dfdf762b37192c5d8523bcab9ad71b09bf96d8454188d001c7f2077eb641199f5731b9f94669",
            result: .valid
        ),
        Test(
            id: 164,
            comment: "short key",
            key: "9fa371f36fb273d514fd628cb938067a4bae32a19a1e045a7d6d7f6de3751cbf",
            message: "311bbf722d322cd7a0710f480fc66518",
            tag: "16345f6a6ca6e78d4ccac30b48d76691d6442420efa113c15ef127b538b5b024018b7d2db4bc3ed3424251ab6b8b6c3cb108b0beda842dc3e68e63400287e5cd",
            result: .valid
        ),
        Test(
            id: 165,
            comment: "short key",
            key: "6313f1526bc220f20dde1e64ced8597279586d1e15aad05ad591d841b369284f",
            message: "f744fa3933e16d8bf524afaeb34c715653a9cfb01fa45fe1fb68e701fe1487ca",
            tag: "b88d1ba03e2799200a447550d18e310697a57974f513df77eb07bbe315ba5fef397eeb81ad9071680bcc6c70f6b252ade35b4a4040279ec01b86e40b98770e39",
            result: .valid
        ),
        Test(
            id: 166,
            comment: "short key",
            key: "1e225cafb90339bba1b24076d4206c3e79c355805d851682bc818baa4f5a7779",
            message: "",
            tag: "23d482a05c907eeb346ba98f83db0f63c2adfbd5b2940f33c7964c7f1799f180",
            result: .valid
        ),
        Test(
            id: 167,
            comment: "short key",
            key: "6fa353868c82e5deeedac7f09471a61bf749ab5498239e947e012eee3c82d7c4",
            message: "aeed3e4d4cb9bbb60d482e98c126c0f5",
            tag: "1cf9d2c9c1b55a45190b5beb590cd4cc95e3853df8aaf9f4fef9bbbbd72435ff",
            result: .valid
        ),
        Test(
            id: 168,
            comment: "short key",
            key: "186e248ad824e1eb93329a7fdcd565b6cb4eaf3f85b90b910777128d8c538d27",
            message: "92ef9ff52f46eccc7e38b9ee19fd2de3b37726c8e6ce9e1b96db5dda4c317902",
            tag: "d127b7385badf0c76f2b3d8aa9c722333592e01f462fedd35ec664a6f6d52d74",
            result: .valid
        ),
        Test(
            id: 169,
            comment: "long key",
            key: "dd1e0bdbb6b60862176484f3669da531455f1cd714f999c29f08b851055fee8d72186d376c236f4e16cba7a25cba879fb2753deca4459aaebc6f6de625d99af330",
            message: "",
            tag: "7e4f7d844b3ba0e025b66de7cc6227bc50d4e174930251bfff3df36c3900b5b76b00095a896d0f96842e37b6134df40760307699534d6670f138974ee1c58d94",
            result: .valid
        ),
        Test(
            id: 170,
            comment: "long key",
            key: "432b311ebcfd46ecfcd3cc706ebd05c787dfbe1855fdcfce8d50c9a00f72b65a8d42acec335b4e07d544c92fd7b1d38543ac6e0fc04c26d88de8dd974af69e24d7",
            message: "36b1fbe8f1335e7c0399c24730906420",
            tag: "2cfb688f30b10534da9377a4b3fbee1dec161cb288ac8b758793838b45ab953979dadf27817f477c9ebf23cfdcbacb60b81038e08bc4fc3180bd2a1ee805976a",
            result: .valid
        ),
        Test(
            id: 171,
            comment: "long key",
            key: "17f720f09df5972af9b9c63e10043284608900d50b7955db3b4e2679cb4120be2c9b9e2aa1a5743eb519792822c326b4d890b5554d1cb0eb71081b7569a2f04df7",
            message: "57167c2524a55289687b83a40d3a69bc90adc53ad247020b88897f9b95d1516d",
            tag: "4f70267b98fceb4f662901bd18fb4c81ac164281dd0ece43028a3c2a65ca213aedf1bd207f0939bd879bbe20fd09cdeb20246e6539766add08b3adc5143d2bd9",
            result: .valid
        ),
        Test(
            id: 172,
            comment: "long key",
            key: "8a0c46eb8a2959e39865330079763341e7439dab149694ee57e0d61ec73d947e1d5301cd974e18a5e0d1cf0d2c37e8aadd9fd589d57ef32e47024a99bc3f70c077",
            message: "",
            tag: "e1657f44bf84895e6db0810a2cca61a6e105e12ec006f0b5961020301b57744e",
            result: .valid
        ),
        Test(
            id: 173,
            comment: "long key",
            key: "2877ebb81f80334fd00516337446c5cf5ad4a3a2e197269e5b0ad1889dfe2b4b0aaa676fac55b36ce3affc7f1092ab89c53273a837bd5bc94d1a9d9e5b02e9856f",
            message: "ba448db88f154f775028fdecf9e6752d",
            tag: "33d5a2d1998a586849eebf8134728485fcfc71248f4a98e622f83b967844c40e",
            result: .valid
        ),
        Test(
            id: 174,
            comment: "long key",
            key: "21178e26bc28ffc27c06f762ba190a627075856d7ca6feab79ac63149b17126e34fd9e5590e0e90aac801df09505d8af2dd0a2703b352c573ac9d2cb063927f2af",
            message: "7d5f1d6b993452b1b53a4375760d10a20d46a0ab9ec3943fc4b07a2ce735e731",
            tag: "88d579c2801905b818070ccebd2c7192f97bb3e7acdcaf613cecc74d0e411232",
            result: .valid
        ),
    ]
}
