Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.39
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797875242;
	b=4chESEs1R4alUWMMbRMFbESEhVGeMG/+6okwtsbzuBJ3CKKomt3Pv8hSIoQYynDHnWth
	 KfS7nZZJU/KFZ0BSMSHQHnaXzJLuSWhk3bDdzd2VTGCgEWxAAmgApfSYS8j3sx98cLypV
	 w58fL3xdXCy4IqCNu7E0iZO83CMHIoqFvsGE94v/W8eciP1TYHDw9OZi27nPhAzChJnnX
	 ybrfptvMQ6qP7OhVRdBvfNWj0d1CwQdf8gC83V/Z1Ss9Le43PRXjjODXc+OxykiWAZJIP
	 6XvnGCv/z4SQu6/+qlQInkieCHwH/Ioyjo3C9jGrs38kqOJaZzciXfOfRNVYAm5sOYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875242;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3FI5sN/rzCvbr3rTnGZoWTzJneNoBc32yGMuh9ISb4M=;
	b=eBqGDvoyvLaAZ8tuoJZCZkVnsjKn04CA57dLBtadcLyj80MjxE6EcOSoQIT4K7mP2UGc
	 p2mt/NVAiqS7VmJvUH7tpN3ZydI5zNV9r6Ydd/6XwYBDDDt6Jm5VYT+nU+xQTdQf0UP2j
	 lTwUeOe4t27JbOEPYOz7ahh/OYDwmuZNIdwniknTMsCtJ+5fsi5XOnhroDDcQx8YmLolx
	 WCaqnS+CSqkaM2Va78bVQtVWATyoqEJ7GSFAupnDTRntV09ImmSUXTJqZFrSphrKSy+XC
	 C785kaKReGcBQiuhf54Wh7PcKmGo7al0nHhlRxtGAbXTc5fTAZCrEG/rOOdxWPuoxQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Xgn15fS3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.39
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010039.outbound.protection.outlook.com [52.101.228.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DC860D26DF;
	Mon, 21 Dec 2026 17:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DC860D26DF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Xgn15fS3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mziIPkoqxnFzf96UE1aDxlhRjufAZvML143dX45DfjV+GvkhYT75lU0TFu1K+8Ahr88DZsxB2a2XQ2PpNp9dTeSL+BWkE8pkOBEkY0mwKvEoNuAQdHqhkLmWeTCeAG1jowMK3UgTvsxTVEQvIko29DFiTeqxAn2ogqRe+2upgRXzyh4+U3hqa5HlHAJZj1YTk2sWtdYgqDRr6rh3XVWsf2L31QGXNVYsCXpwiVgVk9f5KQfm2d/yZpWui2jqf3EXmTGlOqyanBbTJgy5zFQBos9v0SgmFDpjNey16dJyKzjJjvhORIVTim1S3yWoDgQ6qQg71aO70dCQ3BVb+cpALA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3FI5sN/rzCvbr3rTnGZoWTzJneNoBc32yGMuh9ISb4M=;
 b=mE9vBlIQ2N39rZ7bJh4dxV51301v4S84WNm4vqUXHssPYGp3iPmhzIL0lZl5BHbjWbx4GUrz1pvZ6erPQjkCbZdJiC6cEd+czPLVuLQb04ZWy5Y2fA6CwJ3DG1gfT5Jx/2jRBSdcY/UXurUQ6iW72kgqPyZg3iKxlqILZUd1aiImlvn9sBUv2/Z+ymqWdlC9dZ+gjGVZxCVg666D1J9ZQsZCAK980I/4M+Pom+Nc8AdNbLzl1Gs0x5q1dMXqUVMolIxkABjphehLiFVRstMqTIMnBacPYkAnAlytf0GYdF+W+kKJzLiLNHZHksb1pIjrPi5tl1V15xWIcnx4mar6yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3FI5sN/rzCvbr3rTnGZoWTzJneNoBc32yGMuh9ISb4M=;
 b=Xgn15fS3W6xJxrkN5aK9tVx5/MUBpFYBHZb5QVUhwxqHUB7sCbvtPZzgOdk36VdKW7d5QRgjBRofZEp3LA1OtJke+L15C6/dvPBmub/7FbIuL4K64zF7nhMZFhiLP62tNZnOUhQlIT3/pTWIWbkjZF75cFAkVPxKrlZOwu7YFa4=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYRPR01MB13804.jpnprd01.prod.outlook.com (2603:1096:405:216::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 17:47:18 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:47:18 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Igor Velkov <iav@iav.lv>, Andrew Lunn <andrew@lunn.ch>
CC: Willem de Bruijn <willemb@google.com>, "netdev-bot+sashiko@kernel.org"
	<netdev-bot+sashiko@kernel.org>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"davem@davemloft.net" <davem@davemloft.net>, "edumazet@kernel.org"
	<edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "shenwei.wang@nxp.com"
	<shenwei.wang@nxp.com>, "f.fainelli@gmail.com" <f.fainelli@gmail.com>,
	"kmehltretter@gmail.com" <kmehltretter@gmail.com>, "xiaoning.wang@nxp.com"
	<xiaoning.wang@nxp.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
Thread-Topic: [PATCH net] net: phy: realtek: restore the RTL8211F interrupt
 enable on resume
Thread-Index: AQHdkXK+EJ6x8M7QJEa+aSLa0aPOy7dnw3SA
Date: Mon, 21 Dec 2026 17:47:17 +0000
Message-ID:
 <TYYPR01MB6603073A9B6F8BFC57EA972E86592@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>
 <179734835269.3136.6403872952382996258@kernel.org>
 <20261215-194226-re-c732d033@iav.lv> <willemb.10497252ac82b@google.com>
 <20261221-010353-re-willem-rtl8211f@iav.lv>
 <5ba57380-ee4e-4b15-86a2-02d687d060a6@lunn.ch>
 <20261221-194200-re-andrew-rtl8211f@iav.lv>
In-Reply-To: <20261221-194200-re-andrew-rtl8211f@iav.lv>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYRPR01MB13804:EE_
x-ms-office365-filtering-correlation-id: c9ad3a0c-e1a9-4530-10a8-08df5f8a74c9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|11063799006|22082099003|18002099003|38070700021|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info:
 8vNidUSBh5VOg/Hs8abHiAq1DfB9TjNHT38P49ik1aeRH2iC95uOmD/irIN+MaP42mFl3coOApok4ixDCD69kLzB0tMbq64U5+AIqkPvoyi67eOWEMOEmPjCzPDpudyC+xbi5PvueOPNy6zSBimJ4R4qzHJRVmoP2IRRHHehRq0/Ti4c5Awktyw04G6RpuWBwBJMLYUe6k9q3s4asNROJyBomMnvbitc74xm9E9H0nGiI028Yy0KHUyCLFb9yoeChY6iwbz/TJ9HQ8B+BMmsaf8EAeTIa47YTVlFcx6ylqGSkg6SFYa2pEjyXyQ9krib7hJuVdo9nfVC9CCdsh2E4FVBkYPetiqTJJX4S9JAQVYSoZG54eA9VpJeKAUAx5eesS7/g9qF0I2QGmUndiSupwED6aTtYWxWhYsOvo2ER6xGxMWjrbyK+GNi1dN/Ek1RTMzU4o3vYW+pC2f7+ijNLs3wXklSiaLeOp4JM6hnd0WKJXqrRyqv/G67Jr9EdwvWTBzoyDDBzfUl99Bk+gCXRUuDjONvBC+8++ZJ/8sZy4OZLHDnv0F5X/1Jg5Do5U4PaDVBixV/iAPghbqhhdPIWNHFuPXgm8ceTNzoS4sKHlcC14G8D6xlo0f19nG+vIOQr7bb8/paihQHquppTghFMvzouGTSr9Aw1zxpdhPfbwb+gPuUhQLJjOFIwQespD6xjNTGrsBNS20jXO3+ghAYfItVnOJYm9hQ1M7ht9SMWjA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(22082099003)(18002099003)(38070700021)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dit2V05ybGovS3lTc1JEamJNdWRHZGVMd2hoZjd0cnl0cTd0VTZabnArTmtu?=
 =?utf-8?B?WXRFNjVMVWxxYWJuVVU1eWYrUzR4WlJnd1dpcDNaTXB1ZGs2a1R5UUtROGFi?=
 =?utf-8?B?QWdVWkQvQ1U3amRKWHB0aEN2TTgyWC9nTTgvU0p6T1FicEQvdEwrdGNRUENq?=
 =?utf-8?B?cEJKOGp4ZC91THdoQWxIZmd5YlpveGJ6eUxkdjJNamJUOXFTYmV1SkF5OU9h?=
 =?utf-8?B?Z2o2WUdKQStoeVFrTFNZLzFBcnR4ZjFEL2ZHa1pvUDAwTzJGcW5GSW84bENi?=
 =?utf-8?B?azA4Z2pSdFVEM0lGbXJ4SzFJbWVER2M0NVNTSHROUDZjTW9GWHduRnlZV0tt?=
 =?utf-8?B?NHFYd2FKQjNReUdheWt1M2NKWVY2REh6MGphNG1hVFBqZ0oxY2hiaWJSOXZh?=
 =?utf-8?B?UjFza0lzbmNUNzVCczdRblE4YTlGVkJXMGFQYjJXZXFpSzJ5Z1BCRk45TVQ2?=
 =?utf-8?B?aUd3eWQ4UURpd1g0V1g1Z0NlcUE4STE4dGxNM2RwQ2w2YlNqOU52SlZBVnpx?=
 =?utf-8?B?eFNERnVTUHNUc25VRUJvbERhR0tmRTNLRzd3V3B0azIyc3FkSU43dDh3NEVa?=
 =?utf-8?B?UFdHZ1dyZlErY0JHZXF2eElaeXNWbitLWU5xRzFzQlVPMFIyTnhES3piOVc1?=
 =?utf-8?B?b2toeEhXK2RBV09RbmNFTEVFL3RrNGZUa3Y0V285MEc4bGVoTmJIMldQNjBw?=
 =?utf-8?B?SlBLdUM0RGxRSE53ZXJkSE1WeWRvVHA4ZmVqUnIvVlRtV0ZKcHpVSHFCY3Bo?=
 =?utf-8?B?Y0J2amp6Y041SVIyUExqbzVERi8rRW5lOFgybVJRSkpZSGk2bnZadUlXWWNj?=
 =?utf-8?B?SC82bzg0c2VpQ21SZTJBYlJMUXdZSzNjMGc5MnJTYkNySVlnUVZ0QVdRVDNU?=
 =?utf-8?B?TlVtTUhhVWVxNXhmT0NpSjJDSnNDUmx0MUt2QWo2dElJQlEyWUFIQkRwdUpM?=
 =?utf-8?B?N1UxdjVYYWtLSStWQmZzbk80dGpncWY2aWg3Y0NZUFJCVW45bXJBbW5CZWlZ?=
 =?utf-8?B?MlVtalBtM0hJaDdvUCszRFYyMFlDTUJKcUpUVjZ2amdkTzB4VEY3VnJ4eXFs?=
 =?utf-8?B?STNiaUx4aGlGdy85RjFFN0hTWFBYVDEyZkxGRXZMNmxOMHJxNEI3ckNSTVlv?=
 =?utf-8?B?U3UvWStRZmg0TDlmMmNhSC9CN1U5N2lFOUtDbmVNVWdSNlh3YzNxSmRnV0pB?=
 =?utf-8?B?RTNSc1QyZlJlOFBXMTVseWMvcDRtWW9Jc0J5VnFnWGdkM2IzWWwzOVVOZTNT?=
 =?utf-8?B?aUhhQmJzaUs0YlNLUTNRQVlRUEZNcVFLLytHbWRXSlhNU1RuR0xCSFNDSlRT?=
 =?utf-8?B?Vy9BaGhRb2JnaElqdWtTMkp3RUcwZW9Rbkh3T29pYXNhRHFmdElYbUQ1MEZo?=
 =?utf-8?B?VTBjdUtzN0xpVlJpbWF1L21VdmVISWpZNEhRaU1GQ2R0dDdqbThoYzJLTk5w?=
 =?utf-8?B?bFR1V250ejE5Umx3Q1RyVWJmeDhIdWtkaDJPU3B2WEp5RmxVT2w1bjZKbHFG?=
 =?utf-8?B?QkJSYmEzaFJ6MDl2SXdsSC8vdXZ6Skg5bFhzWE9yN3czdTFBc3NKTnVlOGFn?=
 =?utf-8?B?RGp3U2xGRFNyTzlVaTVnYnFNRGF0K1htSWJ2L3FnQzVtYmliQjFJeHFWL3BW?=
 =?utf-8?B?SVNnYkIxeVNkVThJeEgxTnh5eTVMMVhTeEdkVE0wbTBsdWlkY3VvMURQUVBs?=
 =?utf-8?B?QkN4dExuNXM4c0dSVnpUNVBsZFZhRlAxeVE3S3NsNW1GUnluR2lFbUVPQXVG?=
 =?utf-8?B?TEc4L1Uxb0I1S0pkYjN4bXBYbmlZeFE2OVFzQTJURElyNnZSbmJCL2NGelRK?=
 =?utf-8?B?M3dXL2IxUUxvK0dUUUJDUWtiV2M3eDFmTk03MmdhN1o2eUN5R2hQcHdWdmt3?=
 =?utf-8?B?Y3BNZldSTkVYQmFnWGw4b1NaTTQ5MDcrL0xVUGdEa2VTYjZnNkZEaFhyWE9V?=
 =?utf-8?B?WHNTd01yWHMwUTBVWjV5Vk03Ym5QVjI0WXQ1cjRONUhCdktzeFVqYlRtZEtR?=
 =?utf-8?B?aXFVOEZOZStJb2hlODI4cmJhTS9wWE5LTC9hZmdBSUFJMzVlemhpeW9GTGlT?=
 =?utf-8?B?STJnWGtiNHlwMFBpeHJtU1ZJSE9NYTB2aEZZNjdJVTZjRW45OE0vZXZ6YUZy?=
 =?utf-8?B?VHBqVVR2c2w2dWhxcTEvVmpZMnFSTmtPYWRPaXUzYllUbU5vc2dXbEhIQnkr?=
 =?utf-8?B?NlZjd1BqZGc5Z01wZmtOL3VuL3J0c3ZldC8wcnlia0xFU3VDcVpxNElDbXJL?=
 =?utf-8?B?cFRxSDJ1ZC9QT3AzNEx2RCtyNFB6ZG5WY1h1WWphSTd0Wkp0c3dRUExBemFO?=
 =?utf-8?B?dnNCb0Ntbi9ubzhuT29vSDNpOXpRNFJSUWJ6NjA5SXNFc3pXOXBrZz09?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9ad3a0c-e1a9-4530-10a8-08df5f8a74c9
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 17:47:17.8733
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: E5O/xNgTRMYembi6enNcsGH4U3dRi+SdgeXJStztcVJB3yPjJTwKPVXP9qYChDVGpTaNRO4xdvaRcbJ/t7gmhy+MkTh+7CQFpa2UKraY9m0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB13804

SGkgQW5kcmV3LA0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IElnb3Ig
VmVsa292IDxpYXZAaWF2Lmx2Pg0KPiBTZW50OiAyMSBEZWNlbWJlciAyMDI2IDE3OjQzDQo+IFRv
OiBBbmRyZXcgTHVubiA8YW5kcmV3QGx1bm4uY2g+DQo+IENjOiBCaWp1IERhcyA8YmlqdS5kYXMu
anpAYnAucmVuZXNhcy5jb20+OyBXaWxsZW0gZGUgQnJ1aWpuIDx3aWxsZW1iQGdvb2dsZS5jb20+
OyBuZXRkZXYtDQo+IGJvdCtzYXNoaWtvQGtlcm5lbC5vcmc7IGhrYWxsd2VpdDFAZ21haWwuY29t
OyBsaW51eEBhcm1saW51eC5vcmcudWs7IGRhdmVtQGRhdmVtbG9mdC5uZXQ7DQo+IGVkdW1hemV0
QGtlcm5lbC5vcmc7IGt1YmFAa2VybmVsLm9yZzsgcGFiZW5pQHJlZGhhdC5jb207IHNoZW53ZWku
d2FuZ0BueHAuY29tOw0KPiBmLmZhaW5lbGxpQGdtYWlsLmNvbTsga21laGx0cmV0dGVyQGdtYWls
LmNvbTsgeGlhb25pbmcud2FuZ0BueHAuY29tOyBuZXRkZXZAdmdlci5rZXJuZWwub3JnOw0KPiBz
dGFibGVAdmdlci5rZXJuZWwub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggbmV0XSBuZXQ6IHBo
eTogcmVhbHRlazogcmVzdG9yZSB0aGUgUlRMODIxMUYgaW50ZXJydXB0IGVuYWJsZSBvbiByZXN1
bWUNCj4gDQo+IE9uIE1vbiwgRGVjIDIxLCAyMDI2IGF0IDExOjAyICswMTAwLCBBbmRyZXcgTHVu
biB3cm90ZToNCj4gPiBQbGVhc2UgcmVtaW5kIHVzIGFib3V0IHRoZSB3aG9sZSBpc3N1ZSBhbmQg
c3BlY2lmaWNhbGx5IGFib3V0IG12NjQzeHguDQo+IA0KPiBJdCB3YXMgQmlqdSB3aG8gYXNrZWQg
TWFydmVsbCwgYWRkZWQgdG8gQ2MuIEJpanUsIGNvdWxkIHlvdSBzZW5kIHRoZSByZW1pbmRlcj8N
Cg0KQXMgcGVyIHRoZSBhbmFseXNpcywNCg0KIiBtdjY0M3h4IGRvZXMgYSBwaHlfaW5pdF9odygp
LCByZXNldHRpbmcgdGhlIFBIWSwgaXQgYXBwbGllcyBzb21lIGV0aHRvb2wgc2V0dGluZ3MgYW5k
IHRoZW4gaXQgY2FsbHMNCnBoeV9zdGFydCgpLiBTaW5jZSB3ZSBhcmUgY2FsbGluZyBwaHlfaW5p
dF9odygpIGFnYWluIGR1cmluZyBwaHlfc3RhcnQoKSx3ZSBtaWdodCBiZSB1bmRvaW5nIHRoZQ0K
ZXRodG9vbCBzZXR0aW5ncyINCg0KQ2hlZXJzLA0KQmlqdQ0K
