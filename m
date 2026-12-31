Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798707931;
	b=0LYAIMTiy6qjO7RU4mhQ1C4JSeTrZQ4g+bJndIwXa30Lgbjz6a60XL3XLXEgFUWRGT1I
	 Q3yDQodfluAI/3popyw9BnvQiKanSexF7DoNaLZPA0+L2O9pDq1ipN4PlH995tk26NyGz
	 r+tPWKheETFLmzVrMfItBJIBWlIu/lh71gj8G0iN3ZJsZXoqoyOdg9mEsksuIE3rvIvvC
	 BsEM7kWFNyQyWCO7y2CSy46d5gA8VLQJ9zQhrRSn6zYkJYN5247R6K2tR5zXkbRbx9mVs
	 nCwJ3F8fwo67of4FL4kY3fr6S1iXWqk4EJ++5VfnEPBPT8fUMAGOfIpmZqOgpAL7X7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707931;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=5zuBvTZs/cUNBJR62aMnJgIKZYUKv9bN/oV1qZoixH0=;
	b=UY2D/EITfRnDAPtszl962yzZqpYlamTWiH4TNkZN5te44nkhHaPcjCznN9NUt+xxcXfl
	 VI/risg1oW2exCwTYQCkBFP01T54xsP4a4ZI6cOOdxnVKXehiGhVtbhBzMlV5bSGVDSbw
	 NYI00a/bnyT1biUeRcBpl/zTik0KmEF6msu0Mii+G7/hJ0SaErjWENTMPCeIGUrjDlS1z
	 vqQxQkum2SzhdWRgGPbIl/l4TYdiIO1CFiC2iRrY61jQKULng8mBsImQkEQfw3/jnQCUb
	 vNOgx0wbqM7jM0kmMYCwqfDdv366/ISyz3hzXaJK3sqPrTyO8Zcj1fTjVn1nC4MMSbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KpYxpt+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.34
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011034.outbound.protection.outlook.com [52.103.39.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53007606A31F;
	Thu, 31 Dec 2026 09:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53007606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=KpYxpt+Q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vis/RKdxNHINKvfqJo/hL4HYPwONh2aDSAf+Q3ORFl9Rav37UToAY4yhYeYOnfaZJsY0uevxtLTGFARqjCQiVCy4nvReKnCV6oeEhNN+UOehAdj1pLUjWJSebI+Ra0hmasVyMu97+I/mDTbsfC49FIIDUMbwULUpOQE9ItGk6M7u7a2J+EVJ4rDw5vXjjaiNq5vuBXHT/bcaXTjBszjVPv/KMcEvAkHZomPBcq/EN6aU/Azt/2C0ZTPzOt/hkzciG05uTD/Vyg7M9WEAH6/y2MMmz6+Igzpq1PjHreN2JHaZsBqFbTNi3vhfYSHk/NGXan3SW+xdj3QxKIkIaXY2yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5zuBvTZs/cUNBJR62aMnJgIKZYUKv9bN/oV1qZoixH0=;
 b=mubm9va1sdofZK4+z5Mqqn/UhTYGcRwXWk+IHWMkf4+6cpTv/U4NwETEmgnw+ZcjuBd0QUjD8vXaz8F+hH/pqnRTh1t894OvFRCp4/qApWNcTjiREgq0sfLVcx9e84wxYYY53qv7I3+sMeJ7IwSIVMeOAQAH1S1u31o52fhLI5x/30u8qbXeSqZleePARukGwDLT8R+szAxKOimYvpa+PhbjeJB8QM67nEeYvCuVwK2/Rnp7Yg0aD1kgtEM40CU+2p1s1xtd+U0g0QI+ybUPK9HDjdUwe7ECB0hnPTOHRh/UDO9cjfayM0K5wifUi0/00Zt1U5AmuSktXUGLx+W5lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5zuBvTZs/cUNBJR62aMnJgIKZYUKv9bN/oV1qZoixH0=;
 b=KpYxpt+QQjlQssA5YtZm/2CYbBqd+vxWwqSAvRiIuyRv734D/sVorEB5QgE6GUmTu0SmqCelqs0bHxpxzGTQF/8WqH23M6hHcD92AmtySYGD+7Yo85+tr1I9JOIy4OhY4dU4Th0tNiNeEaKzGvDvC2Ec6Zw3ACkqq08VT7Ncd3Fvhnu8tF3sn2UmYrwErf89C2ExDSRSWhzoO1pl8m1aoBwOcgF0pyk0yqF4zYJ0rweX36KJzl4L/SASXBiLY4H3nGP90Z9W+PAzy7Tt7UZ8UFsq65OibQ/z2tRs8WnYDe/Jh4QBr7YAq75JvLVWUPqJG4VRVhyFUSOLHh/y1gURVQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by GV1P194MB1762.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 09:05:26 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 09:05:26 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Haofeng Li <lihaofeng@kylinos.cn>,
	=?utf-8?B?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Please backport 44969e9a46ff (usb: dwc2: truncate PIO RX FIFO reads)
Thread-Topic: Please backport 44969e9a46ff (usb: dwc2: truncate PIO RX FIFO
 reads)
Thread-Index: AQHdmQYTDanNczfoK02g9Tt1/FFmFA==
Date: Thu, 31 Dec 2026 09:05:26 +0000
Message-ID:
 <DU4P194MB29716C3EB2234B6C052323B4A72FA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|GV1P194MB1762:EE_
x-ms-publictraffictype: Email
client-request-id: 44d92573-9830-45a1-a5d0-70c5f266dc69
request-id: de130ceb-ea51-4297-5fcb-08df671d3597
x-ms-office365-filtering-correlation-id: de130ceb-ea51-4297-5fcb-08df671d3597
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|8060799015|8062599012|261223233016899003|5062599005|38102599003|37011999003|22091999003|55001999006|15080799012|24021099003|24121999003|25031999004|31061999003|25010399006|4140399003|3412199025|4302099013|440099028|10035399007|102099032|40105399003|52005399003|1602099012;
x-microsoft-antispam-message-info:
 =?utf-8?B?Mk1MMkZlWDdFdnJEQ0txYzZ6QmNFTGJRd1J6WFE4K0QxVjAvZk9xSUs1OGxN?=
 =?utf-8?B?NjFVWEpEekJXTUE3Ulh5b2J6aG51UitUQVpKdHkxbEhRZDNmVjdDajdmZlc2?=
 =?utf-8?B?ZzZOM3JZVzBZTW90bnh3NGN3NWd1N3d0UkdwaUxMVzJNUGM5c2JFYm1ST1F1?=
 =?utf-8?B?ZjRBeERIbkZkOWJsYXNBc0JiUTh3WlcwZDB0OTVidFdZa3VDWHdqbVVIM0ds?=
 =?utf-8?B?ZEw5MXFBdCtSNExjT2NVWDBPMHZibUJxL1c3WUdyQkFQNnVQb090MkNCdzMr?=
 =?utf-8?B?eFdIeXNHYnFOTG9VZXBUdVEwV055V2ZTOWVnRmc2b0lVSml3QlF1VXhPNlEx?=
 =?utf-8?B?ZHAvcU5oamEweWd3YU4wVWpxZC9xTlFLNHlLQmJ1OEgwNmc2OGFpbzdJK3lG?=
 =?utf-8?B?TnFpQ2IxdXlMbjhvcGNZWXA2SFdNWG81VVhOMGFhVXlrUUJBMUNBR0lQUGZJ?=
 =?utf-8?B?S0ZkSnFNdVV0Z2FBL2p6N2VtejdEclcxWmNOVktLZHVyUkh6NWF1bVNkMG1B?=
 =?utf-8?B?Z0tIc1BOeEJoQ1M5VlJWcm53Q1RuSmhkbDVwQ0IvcDYxdStTT3RhNTArQjgr?=
 =?utf-8?B?Q1pMQ0V1Mi9tZ1RvNWVqelBpWHdieVZXUis2b2U4UlNaTXh4S3haL3J5Rmsz?=
 =?utf-8?B?aUR6TzlCVFZsVFlKdnNiQTJJblNSR0M0ZXJ0S0FJTEVoK0JTbFpxNFdGbFZT?=
 =?utf-8?B?M0JPSlJLdFZNTEh3emxCcHBYOXZoYUlCMFhCNzFoQkRoY3R1QWF0V3Y3MVpM?=
 =?utf-8?B?ZnhhcVFTY2dsMjJaNnlPcWVsMUV5RjFpM0JyR0sycEtaaWZUbFVLZ1o4ZW51?=
 =?utf-8?B?ak1WS0tOVXRZUFFZVjdveDF0ZTFpdU9CRytPMk1yajJnYUFQMVpSbWtGR1RQ?=
 =?utf-8?B?dVhtSmNQYzk1UDJLc0JEZkNsN2tFUk1ybFQxZ2E2VGlhZU5KVWY0SUc5UzY0?=
 =?utf-8?B?TmJBS2VmVm5DL0x2THppRGxNQ3VHSmo1NFptRmVyNWNjTWg2aHV1amM2QTli?=
 =?utf-8?B?K3dSTm8vcUQyWGJ3Y3R0TlhkM21NS1NiNWxxWHlKRnZxZWNGUUZBbmVqZksx?=
 =?utf-8?B?TEFFODFNUVVLcElZVkR2NHJjVmJzWkZQVCs1NDA0NTVGWmVZcW8zaVBCcjBp?=
 =?utf-8?B?eXYwbGtDK0JPeHpYY2lvbTRhS3NDVUZNeTJaUmxZWXo1TkxNakphZEJkZGtV?=
 =?utf-8?B?K0xGY2pIS080NEc1dFhGcFd5RGZpRjViTjFxb3pGZDRXdEdMSFk2UmFiblNu?=
 =?utf-8?B?SEttbXppejErL3FpZTZlcFBYRU52cmV4aW1EK09yalY1NlplOWVxVGFuQ1hC?=
 =?utf-8?B?TkZscVhXMEJvOUZGWkNsRHJGdjE1RE9vQ1dCaVRuU0lnVmxUM1hKV3VXR3hm?=
 =?utf-8?B?S3BlTkdGVGg5MWdGeUYwYUNWNkl1TUNxN3p3Nnh4czkrSDg3cHJiY3d0VW1P?=
 =?utf-8?B?Mjl2MzRVa2ZSaHdNaWh6ekZVMFNtMHJ2VEtWK2d2ZUNOUytYeTRMU0xCNE5z?=
 =?utf-8?B?dGU4NkxSVlNKYWNxbFQvbHdnVjlmRVlmZmN5LzFad0N5UUR2UmFDbWVzSnFs?=
 =?utf-8?Q?3OFwieV2JuCWmcdFbE53ff5fRmlN+qgCwuQY9eyhwvrnNA?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SUhCNkQwdnJncDhsOUZhcHhONHdOSE1MOVA2S295aUVYVUhYVWdkdEZDcmJ4?=
 =?utf-8?B?cUJkSmV1NzBlbHhORDlnaG5Vd3BuNmtIMm1ScHkweVdjaVlDanFmQjlGZWtI?=
 =?utf-8?B?b3ZsR1Q4Nnl0L2VTdzBkZWk1ME5PL0VFMm5zMDcvV1Z1RXlyRFV6cnJSdHhO?=
 =?utf-8?B?TkRWTnJDSkEyV3lEUjltUWtmUEVsblBUVnNQRDdyOXY3bXN1YTRmNFhKdUt1?=
 =?utf-8?B?WUhzOHBlcThtcSswK0N3RUhqWUJvRE1EUkVuU21CaFFEdVlRdy82U3MvT2Uv?=
 =?utf-8?B?VHdvR3hiYU01UUN4UmVwaC9YVENpOHE2R1U2NWFMSkxlRitEMGdQL1V1bHll?=
 =?utf-8?B?YUxOZGtFWmZ1TDZjV1lybTBVRWtaTy8wZElwU1VIRFR5dVFia1Fxd1BhV1Az?=
 =?utf-8?B?bzBhbnd2SlF0UmNXSGtTWFV3ZXU1YjJLSkJsQ3M3YUZ0NnJhUm4ybUI2SkJ6?=
 =?utf-8?B?bzJLWGtxMERRTmxXVWo0aHhLcW5WUEtlaEVLVGRNQzRtdTN2WHNoeXAvbm81?=
 =?utf-8?B?Y0tCU0ppeFdRaVF3VW9RdnNMSE5XOCtqM0EyeEpnTTh2ajRBZmZKdENEbXRP?=
 =?utf-8?B?WWRBNUxDbDZYZjhXdUkwMzVSMjdnK1NxU3FPb3VTeXdzNGZKdHhhRFd4WDRB?=
 =?utf-8?B?VElpdVFxWDJQR1NWeW5sT2k1aGQxQkMzZ3ZxcmpuUHBGWEh5ZW5Mc25IeW94?=
 =?utf-8?B?NUJqZlU2Q3I2N1MrNUgvdWtYN1BXZ1c3TjZyalJUUTZqWEh2NkZpWm4rRG1P?=
 =?utf-8?B?dFNRVmtZbEpJZzJXclZSVkJhaWd4K0x0dm9GdnBDWXpPeDNISXF2Q2lWYkFB?=
 =?utf-8?B?S2RrQUpEckdVdUpXN1NsSUxxMVl1SDhNMElUZ1ZaVkZjU241N3V6d1llTGIr?=
 =?utf-8?B?OE1QbUFJcHBEeitZMGRsWExZTEUwZ1ZYWHM0bkh3azBxd3M1R0tIRmQ2NWxQ?=
 =?utf-8?B?VDNJbTdHQkp1VExGbVg2K3hTYkJOTDI4M3hrZ01XNm9LQU1EaHNPam8rR2xI?=
 =?utf-8?B?VThFV2s4NnVTcHdvNTUvNy94aVNLbFpMdHREcTFjK1ZhbjNyMXNPdHlzRiti?=
 =?utf-8?B?MmlkbGUyTEFKTHhDcGNERVBRV2wvcmpPMzlJUFdWLzdtS3ZiajYvTUswaU1t?=
 =?utf-8?B?TWVPbDREaHZONlJmN3ZmT0R4dk9ZcDZuL2tIWWlBOUhrK3VDVHhJQzNjcVhN?=
 =?utf-8?B?RjlPeXZtcHBXSGVQcUxkK3VVdXhUUHFsRnV4dktwQUtXZE5TbXhsYjl4OEp5?=
 =?utf-8?B?b2p2anNQa3RmcjArTzk4bHhnY2dsUHowMVhLSnhVU3pzYkVmV25PMmtQbGZy?=
 =?utf-8?B?SmsxQ0t6QUVTVUR6OGd5UXNrUUxZS2ZZaU9tckNhL1NHZDJaeWIvWXo1L1lv?=
 =?utf-8?B?K01KS2VTSFJUTVZaQXRJeGFVWHhHcVM1RVZFdjBvL3Q2Ny91Q0gwZ0g5eGdz?=
 =?utf-8?B?MGw5MFJqeVRqOGwybmNpNkVVSmFTcDk5bzkzWnp0TWowbEZNd3NEeHpCcytO?=
 =?utf-8?B?b2NtNDlEVWdodFhyN2JMWmJWRkJwK3N3VERyVnNVTTI1amVVcUZQVjFnbjBy?=
 =?utf-8?B?U2pVa2pPdlBkQTBZbnVtODExNFFWVlNEcjJjMXRwWVBQTkhPT2cybWRRNEVM?=
 =?utf-8?B?WUJyM1pjaFlKT3FyeGtuclVwVWoxdnhEOTAyZzZZVC9nQTVtY1ZmelJ1U1dz?=
 =?utf-8?B?SG5QNlZhUlhQQlFGcDBFaWE0dkllS2xPTnV6L2FPOTdybU1xSi9VQ1IwL3FO?=
 =?utf-8?B?UTVlRi9JNnNVVWN2WlJubUtwZHhLWEw3azVtajhqa3RQL1JrZkRhdUJiV0JT?=
 =?utf-8?B?NU1oWjVHRjVNeFdUemM4a3dkSHNzYk5aM0p2Qzd3YmYyZnd4QTFORjExZXJh?=
 =?utf-8?Q?yVHD+tAbWCGf8?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BFBB816F905C21458591E95836727189@EURP194.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: base64
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: de130ceb-ea51-4297-5fcb-08df671d3597
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 09:05:26.0344
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P194MB1762

SGksDQoNClBsZWFzZSBhZGQgdGhpcyBjb21taXQgdG8gNi4xLnksIDYuNi55LCA2LjEyLnksIDYu
MTgueSBhbmQgNy4zLnk6DQoNCiAgNDQ5NjllOWE0NmZmICgidXNiOiBkd2MyOiB0cnVuY2F0ZSBQ
SU8gUlggRklGTyByZWFkcyB0byB0aGUgcmVxdWVzdCdzDQogIHJlbWFpbmluZyBzcGFjZSIpDQoN
Ckl0IGZpeGVzIGEgaGVhcCBidWZmZXIgb3ZlcmZsb3cgaW4gZ2FkZ2V0IG1vZGUgd2l0aG91dCBE
TUE6IGEgVVNCIGhvc3QNCnRoYXQgc2VuZHMgbW9yZSBkYXRhIHRoYW4gdGhlIHF1ZXVlZCByZXF1
ZXN0IGhhcyByb29tIGZvciB3cml0ZXMgcGFzdCB0aGUNCmVuZCBvZiB0aGUgcmVxdWVzdCBidWZm
ZXIuIFRoZSBjb21taXQgaGFzIG5laXRoZXIgYSBGaXhlcyBub3IgYSBzdGFibGUNCnRhZywgc28g
aXQgaXMgb25seSBpbiA3LjQuDQoNCkl0IGFwcGxpZXMgdG8gYWxsIG9mIHRoZXNlIGJyYW5jaGVz
IHdpdGhvdXQgY2hhbmdlcy4gSSByYW4NCmR3YzJfaHNvdGdfcnhfZGF0YSgpIGZyb20gNy4zLnkg
YW5kIHY3LjQgaW4gdXNlciBzcGFjZSB3aXRoDQpBZGRyZXNzU2FuaXRpemVyLCB3aXRoIGEgMS1i
eXRlIHJlcXVlc3QgYW5kIGEgNjQtYnl0ZSBwYWNrZXQ6IDcuMy55DQpvdmVyZmxvd3MsIHY3LjQg
ZG9lc24ndC4gSSBoYXZlIG5vIGhhcmR3YXJlIHRvIHRlc3QgaXQgb24uDQoNClRoZSBjb21taXQg
cmVhZHMgb25lIEZJRk8gd29yZCB0b28gbWFueSB3aGVuIHRoZSBzcGFjZSBsZWZ0IGlzbid0IGEN
Cm11bHRpcGxlIG9mIDQuIE9ya3VuJ3MgZml4IGZvciB0aGF0IGlzIGFja2VkIGJ5IFRoaW5oIGJ1
dCBub3QgbWVyZ2VkIHlldCwNCnNvIHBsZWFzZSB0YWtlIGl0IGFzIHdlbGwgb25jZSBpdCBpczoN
Cg0KICBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMjA4LWR3YzItcngtZHJhaW4tdjEt
MS04YWQ3YTkwNTFjZDZAZ21haWwuY29tDQoNClRoYW5rcywNCkphbWVzDQo=
