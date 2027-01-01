Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798767428;
	b=OP6yhLAxoxTjzbRIMtRdhROtwiPLjJH0WNFfLGCV504ptJ40r0IIvS8bC9RL6bg30g1a
	 kJdN/MIGRwRha/s1YHCpwWG7uTJ9sOADYSTS2TXc/rC+JzSdKN6HLtOkwufvcLAy52mMQ
	 HnYtmlAwwznYmY86iFQbIv/OzNkVI972hPN/wWZplmuL0E3BfyZxfEUaQkFw2+TQB3S88
	 gkdvZ0ONXvUpMOOe/aE5NhnGk6EX2ifAygy1zLERbyhXoocK3IA/yEDbvlpTDlhK9IgZm
	 JuwXmTKoRTss7vC3yPwNPpqn2oImpcLwJ507148uhGe5SFfSS+TRfB4ALfWazmKRHGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767428;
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
	bh=mLwthl6KQR5irvFzMYK64eMk2Q8HzETdWEtoBBIM7j0=;
	b=M6c/Qgf8nuvZnR4KJF/mrk68q2mh7GX0CwxCXEMJxwLReqLPzBxOX9lRoOmbnCrwvFnt
	 j95r3OOMzDvHDRqMYN1Gz2sLuOCmaq5JDGudr0Z+zbJcOkubw1yGYS4Jw4TyWtSsPCEOz
	 zpVaNBiK7qcdwOR5F/Ywf33NLVm9pdNLYk21PcsgT+ySw+Ta0ub7PiwXavi4RqLLcGi1R
	 J5nkM16weQJiW90T4SGKFpRSKT5f6V6VvG6wfosCPjdJlsQ3oTD5jz5gKz5E12Ah2dxlh
	 HvZ2zpTsSeJ8S12wSENRPHnhsvBRp956oE7HrZmvB1uJKH77cfL7pk+AL0/t5wJD5FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cBWy3OMj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.24
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011024.outbound.protection.outlook.com [40.107.74.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3902606A31F;
	Fri,  1 Jan 2027 01:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3902606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=cBWy3OMj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WKA2d/FbQpoy1dNuTzHwTzUAAwm3ryMyc8ZGe78XjYm+S1MIf2CKwYTmWbfxrx4eTwh5HOfvF9dfb0jsuLIMIsXR8yFJ+vu9X7E/ce/jw3DoHp0crLpdtTjqgyKyVbVQPx0Mdac6Od97OTfgZAg0SBvOsbe6VEW0n5rEDok+EsT5Q21gR0a+vyVVKAdX0EaX5EobhcvYCzQ9srT+Z//9QFopgGm03/FRDTsj2GyWirSNb4Z0IId7h+F1tnz6df5JOEpJ0Tz+wbreHdZuFP5cETbX9ocF3KD5rGV5qKktrGU/kYKz6KnjqzCiThGQAd/BCoR0uTL56MSeY6cbcClE1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mLwthl6KQR5irvFzMYK64eMk2Q8HzETdWEtoBBIM7j0=;
 b=a3JGoQOaCjyEZcw12Di0Q8yG8Oa+wvjkhPTBVJvpX4E1BXJlrrqlXe38prQtZZf2BxTbzL0u2tbNCjEFe45IVfRwCBZUNsjMAB8+fGakQjp8tfMJQXC+IANGpFyGiibEeABOnjgmSh5Exx+fOXAEE1oKpjhzFV4FYmGDxctoqQBIPfJ9whFM96sbcdkiangb9ZkYAMwCtzRcIcUM+zX6U0W8JQTUUyTbbsfQ7aXc7KDR+bBWHITyPVbL4VaDaX3dA7uJy8+QJk5LHP/azjyYGlifAuQlLrHrqmP8RB3fDSkNM9HxQL6p2LCjGJdw1y3MAV3MLwTRXqwyjgwyDNuKFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mLwthl6KQR5irvFzMYK64eMk2Q8HzETdWEtoBBIM7j0=;
 b=cBWy3OMjfSEatknDzRfcbS/EvZ7INYIsQxhst4jSxs/gDPuo1qtAsneWByz5OVrQlqVIjSH1bOCM+TjCslIWvRa8TfcaCZ6jsARdcPnNTv2Z0aGYmc11Sc/tAMyjGhzxCfKkTgUx/CxnkVOVkIfwK2IZ1uEW7pZ+Om11v1mXTjs=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS9PR01MB15802.jpnprd01.prod.outlook.com (2603:1096:604:3d5::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.10; Fri, 1 Jan
 2027 01:37:02 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 01:36:52 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: =?utf-8?B?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, Kuninori Morimoto
	<kuninori.morimoto.gx@renesas.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] usb: renesas_usbhs: check the endpoint number from wIndex
Thread-Topic: [PATCH] usb: renesas_usbhs: check the endpoint number from
 wIndex
Thread-Index: AQHdmYVtk+knnZI7QUKeCprOf7czXrd37UZg
Date: Fri, 1 Jan 2027 01:36:52 +0000
Message-ID:
 <TYYPR01MB66037DDB537146292887ACC8862EA@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20270101-usbhs-recip-windex-v1-1-e217977a1fbe@gmail.com>
In-Reply-To: <20270101-usbhs-recip-windex-v1-1-e217977a1fbe@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS9PR01MB15802:EE_
x-ms-office365-filtering-correlation-id: bb11a17a-806a-4a65-a1cf-08df67a7b67f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|56012099006|261009223027099003|6133799003|38070700021|22082099003|18002099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 SswIbKjmI6S1ZZbUbH2MFn2IyQXpfWEXoiI+V+sWQ/xmISpM5eHU6qFGDsaRceOihTYwHjnBgv9h/LuhwYKanT+jMft1OCYwBYx0vTH9FvDI6WtmlLEtonjbSN7NRaFOqE9nwleZzpcAmr//9oRasmRgorh6sbO4VRvcqrEnyE5to7Pj+7WZGpCqCFTDEeH8cCQzgUsjxJ6YMikeMnYE9Dc0qSnA55mXTiVDqLkIwgAd8BFwGcQcCjNihhNuz+viNnOT0rbI4c6KsZcAC3Q6uSenWmhrpRoqeIkqCdRf2UR7neqMjnDvFvyOd470NHc71X/qAnEailb6nwAEYP5DPMpOiwRK4GpFKO+++zChsdsfTl02QLIc4zK6nGhMWMpTBV1pkfEzC5swjnzdBhJPMtc+6AT4/lP8XvReN2uHf5ix5Tby3IKTFZDfnecQIbi9gxEddzRdqLDI6Fb9J+DkjRoE/iJieEvPjzGj0uUXuUyk37DICr5sTNvAn7L+J8eb+7gp9vm7K/XmznwIOMeV/DvJ7OhXucDSbLdPA3rf/JTCQ0lrdGdExEy1N18tNmNMduqXiOTqUytNC/3cOjZt6n6YlG3AURbqGQm0GWjv2UsBZsF42YfqHK8TQ4upslMnRHOPfc8dExJ8TvNbr5xBtWHXI8iWY0a3R9e4Lk4261WN819vQ2m4v8SvrK5XPoluAuBjBfPH6lWL7aeDHuXfFbnx7h6X1nvSbpARIzn3uZI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RmFacTYwNHhKYVk2S0dMUWcvT2R0aXFmU2w1SFRQakpRUThCSXU0NFdKUy9S?=
 =?utf-8?B?bmlaTklMWjNSVTdQaVA5OENTb0tEQWtNeWx4TWNuRjJlTDVQTzdiUzEzZ2tJ?=
 =?utf-8?B?RlEzdzZnMTY0amozaU1HZGJPZm52dGw0ZHZOemlFaTRveWR0N3RTMmpaNEVG?=
 =?utf-8?B?M0lpTk5nZGJ1a3NjUnp4U3ZNSmkzOTB4Skw5by8wZksxOGRDcWtLMGRJVHor?=
 =?utf-8?B?ZXo1Q1lldmk2ZCttK2hzWjZ0d3R0VDdjSVF0UXJTZEZxSTRPZTk1WHFqRnI1?=
 =?utf-8?B?RytWSFJJcFY4S0xDWWRFS2Q1bUJra09pTDRqVDFkNE1XMnhYekdvMnM5U0dR?=
 =?utf-8?B?Rnd3aVRPdFovdElORVlHVGtibWtXVXh6a1JKRUdMMm9TTThNY2ZLM2RsWitX?=
 =?utf-8?B?eHVEK0JuZk1iMXJobVJGYlcrRTJhdUEvZmNSejFxemE5NTBkcE1mY2FGK3pu?=
 =?utf-8?B?cGxMWVRJeHFIZlJQcWc4SVVyTUxWeXRNMDR6RWVlbmhVZlRwbGJMWE1LM3NK?=
 =?utf-8?B?dFNldmF0OTdwbTJaYzY3dHpISXlwcHNFRWQvcC9NTDhTdWxLUC8wTHBCOEVW?=
 =?utf-8?B?TXFXL084MXBtS2txME5SaW45UGNKbURFS0cvSFpxUFEwOUorMEoybUppS0dJ?=
 =?utf-8?B?STVBOHdGdUdlOE01UWNtdHErcnAyMFB5bGV0V3E2RnZFSnN3aTRzN0FJS3k5?=
 =?utf-8?B?WWJxdjY5K2JNS3RGSTBPU0ZKUHZzWld2SzV4YmtyRFZERXRVSlZ5RjhNWm8x?=
 =?utf-8?B?c2JZUWZzRmIzdTFtRnRFaVNQWWRmUEZCbXdFa3ZMMXBtODB6SjBWemRwSzY2?=
 =?utf-8?B?ZTFyWWlTNnRrYTdjclRNaUFickRPeHVDV3lFbXlQK3BqY0swQ09pYmlQU2F2?=
 =?utf-8?B?Z05tYUt2Z0dhZzNxK056d2tFRTNZaHZDWjVYZWZrT0p5ejR2c3ZaZTExejhH?=
 =?utf-8?B?QktqQVR0WWl0MjI3WWJuUmYxajlVRCtMUFdZNTVqQTNwT1JoWkhTZld2c21F?=
 =?utf-8?B?NnFSTURDN0ZFY1FtRVJWdFhOOWQ3RndWNUdkMEhTT3M1Y0dTK3c2STN6TkdX?=
 =?utf-8?B?a09KTjg0VStKYjltS1FIdHU2bFZOaC9IeVNDR05jZXM4RCtZTkJYWng1SVdD?=
 =?utf-8?B?MTc0blRrMU90NmkwZktGNXZMZ3ZsRGFtdlIyMFVvcUo1RWVjNzBGaDYwRllT?=
 =?utf-8?B?dHpqQitXRENGZ2RRR3Q5U00ybSs3dWtBazlqT0Fvb0dmUWZCMlpEMVpBWk1R?=
 =?utf-8?B?Nldza0FzZmd0L3BmWUlsUkhqSTVDUkF5UHBUTFhJcGJJQlpIcmhjV2Q5N0h1?=
 =?utf-8?B?WVhIdnZtTGVjNmRxUU55bUF5elhuV1hsb00yY3BPeXVNNzBCQThPVllOU2tz?=
 =?utf-8?B?d1RYeVpkSys3MmhpMDlNdXVqazdsSkpJb1VBQTdjZ2NPYlpGZVV6N3ZoVHh3?=
 =?utf-8?B?SUxESWIzL0hYcVU2YmVNVExKRDdObVJWOHc5aG5CTXcwZGNaVDFoa2pTT1No?=
 =?utf-8?B?cHRzc1lDWnYyTmk1RGw3M1BYZXlTRVU5bnRYUW5VTVFINlEwZTUvNU13dkU2?=
 =?utf-8?B?cml3TjFUY21QeVY5MDdpaDh6NlNhR1o4dlo3eXZzOVB3U0JCdGRDK2FUUEhE?=
 =?utf-8?B?M05wSU9vTWljbWFuS2ZreUhJRTlVMXhtZzI0ZXF5K2xUZEh6QndTZVN1TVFx?=
 =?utf-8?B?R2IyOVY4WjlYQzlTcytCTkNGQWw4TE41MXhrS2dXSVpkeCtpWnF4bTBleWd5?=
 =?utf-8?B?TzR3OHowbzAyR3RGZVVPYW5rZnhqRFdIb3JiNDdyTUZYQ0JGK3lCVll4N2dS?=
 =?utf-8?B?ckp2ZXNvam44bUxhVkEzaEhBQWwzaHFBSU1CTDVLai8zTXBCS0ZCQ3MrTkc1?=
 =?utf-8?B?cnlsVlRaSXIyMlFibnlFK2VNQkMxZ2ZoOG0yYTNWWS96ZGZlNHgxYUUvWld3?=
 =?utf-8?B?K0lqckdxS05LRkZDK1hQQVJINytKQVEzUEpraU9PYWZPZ2hZZTBranVRcWNy?=
 =?utf-8?B?RUpkTjZDTHZEWG10R3FEM1JtVzZDK3Vta0s0SDhMdm52eVZKZlNTT3kxOTJ2?=
 =?utf-8?B?UUIzMk5TV2dZem1UTU1IYkRnTnlyYXlvb1QwajRqTUxhR3NDeWh4M2dKS09v?=
 =?utf-8?B?SmNmY3FVazZJNlpGQ3RpQk9yZ3JkZWtwc2ZoOURYVnk4U2MveFZDS2hUQWQr?=
 =?utf-8?B?YXFkMGg4Wi80L1BjWVFwY0ZlUmR2VnlTbkN4NGFBRUM3MzkyckU2bWFIUWov?=
 =?utf-8?B?N3pycUVrQ2Q1eld3VCtYb0VvajU0eWJDMGV6ZFl1RG53UUllMVEyM1BuMzFq?=
 =?utf-8?B?Um5HUkp5dWR3Njl1dlZmL2NBVjJENGtla2x2NUZTSFF4bVZMUXNyZz09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bb11a17a-806a-4a65-a1cf-08df67a7b67f
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 01:36:52.8338
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 42Z/asMOwdD27UG70jfSQM5VZYr8rt/+T3DCdClZHQCHysEVkQfHsFaHgx9XV2XE+8YjPdnuWCKTFeiGl3gDbDZf0u9qgqkNzjk5Rripv7s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB15802

SGksDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogT3JrdW4gRW1pbiBT
YXLEsSA8c2FyaW9ya3VuZW1pbkBnbWFpbC5jb20+DQo+IFNlbnQ6IDAxIEphbnVhcnkgMjAyNyAw
MDoxNw0KPiBTdWJqZWN0OiBbUEFUQ0hdIHVzYjogcmVuZXNhc191c2JoczogY2hlY2sgdGhlIGVu
ZHBvaW50IG51bWJlciBmcm9tIHdJbmRleA0KPiANCj4gW1lvdSBkb24ndCBvZnRlbiBnZXQgZW1h
aWwgZnJvbSBzYXJpb3JrdW5lbWluQGdtYWlsLmNvbS4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0
YW50IGF0DQo+IGh0dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBd
DQo+IA0KPiB1c2Joc2dfcmVjaXBfcnVuX2hhbmRsZSgpIHRha2VzIHRoZSBlbmRwb2ludCBudW1i
ZXIgb2YgYSBzdGFuZGFyZCBHRVRfU1RBVFVTLCBTRVRfRkVBVFVSRSBvcg0KPiBDTEVBUl9GRUFU
VVJFIHJlcXVlc3QgZnJvbSB3SW5kZXgsIHdoaWNoIGNhbiBiZSAwIHRvIDE1LCBhbmQgdXNlcyBp
dCB0byBpbmRleCBncHJpdi0+dWVwW10uIFRoYXQNCj4gYXJyYXkgaGFzIG9uZSBlbnRyeSBwZXIg
cGlwZSwgYW5kIHRoZSBkZWZhdWx0IHBpcGUgY29uZmlndXJhdGlvbiB1c2VkIGJ5IFJaL0cyTCBh
bmQgb2xkZXIgU0gtDQo+IE1vYmlsZSBwYXJ0cyBoYXMgb25seSAxMCBwaXBlcy4gQSBVU0IgaG9z
dCBjYW4gdGhlcmVmb3JlIG1ha2UgdGhlIGdhZGdldCByZWFkIHBhc3QgdGhlIGFycmF5IGFuZA0K
PiB1c2UgdGhlIHBpcGUgcG9pbnRlciBpdCBmaW5kcyB0aGVyZS4NCg0KDQpDYW4ndCB5b3UgZml4
IHRoaXMgYXQgY29yZSBsZXZlbCByYXRoZXIgdGhhbiBmaXhpbmcgYXQgZWFjaCBpbmRpdmlkdWFs
IGRyaXZlcj8gRnJvbSBjb25zdW1lcg0KQ29yZSBzaG91bGQgZ2V0IHRoaXMgaW5mbyhGb3IgZWc6
IFJaL0cyTCBjYXNlIGl0IGlzIDEwLCBpbnN0ZWFkIG9mIG1heDE2KSBhbmQgY29yZSBzaG91bGQg
bm90DQpjYWxsIGJleW9uZCB0aGlzIHNpemU/IA0KDQpDaGVlcnMsDQpCaWp1DQoNCj4gDQo+IFJl
amVjdCBlbmRwb2ludCBudW1iZXJzIGJleW9uZCB1ZXBfc2l6ZSwgYXMgaXMgYWxyZWFkeSBkb25l
IGZvciByZXF1ZXN0cyB3aXRob3V0IGEgcGlwZS4NCj4gDQo+IEZpeGVzOiAyZjk4MzgyZGNkZmUg
KCJ1c2I6IHJlbmVzYXNfdXNiaHM6IEFkZCBSZW5lc2FzIFVTQkhTIEdhZGdldCIpDQo+IENjOiBz
dGFibGVAdmdlci5rZXJuZWwub3JnDQo+IEFzc2lzdGVkLWJ5OiBDbGF1ZGU6Y2xhdWRlLW9wdXMt
NS01DQo+IFNpZ25lZC1vZmYtYnk6IE9ya3VuIEVtaW4gU2FyxLEgPHNhcmlvcmt1bmVtaW5AZ21h
aWwuY29tPg0KPiAtLS0NCj4gU2FtZSBjbGFzcyBhcyB0aGUgZHdjMiBlcF9mcm9tX3dpbmRleCBm
aXguIE9ubHkgY29uZmlndXJhdGlvbnMgd2l0aCBmZXdlciB0aGFuIDE2IHBpcGVzIGFyZQ0KPiBh
ZmZlY3RlZCAodGhlIGRlZmF1bHQgcGlwZSB0YWJsZSwgdXNlZCBieSBSWi9HMkwpLiBCYXNlZCBv
biBjdXJyZW50IG1haW5saW5lIChmNjkwMzVjODFkKS4gTm8NCj4gcmVwcm9kdWNlciB3YXMgcnVu
IGFuZCBJIGhhdmUgbm8gc3VjaCBoYXJkd2FyZS4gQnVpbGQtdGVzdGVkIHdpdGggTExWTT0xIFc9
MSBhbmQNCj4gVVNCX1JFTkVTQVNfVVNCSFNfVURDPW0gKENPTVBJTEVfVEVTVCkuDQo+IC0tLQ0K
PiAgZHJpdmVycy91c2IvcmVuZXNhc191c2Jocy9tb2RfZ2FkZ2V0LmMgfCA1ICsrKysrDQo+ICAx
IGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy91c2IvcmVuZXNhc191c2Jocy9tb2RfZ2FkZ2V0LmMgYi9kcml2ZXJzL3VzYi9yZW5lc2FzX3Vz
YmhzL21vZF9nYWRnZXQuYw0KPiBpbmRleCA5MmY0ZjM1ZjhiLi5lZmVhMGQxMzg5IDEwMDY0NA0K
PiAtLS0gYS9kcml2ZXJzL3VzYi9yZW5lc2FzX3VzYmhzL21vZF9nYWRnZXQuYw0KPiArKysgYi9k
cml2ZXJzL3VzYi9yZW5lc2FzX3VzYmhzL21vZF9nYWRnZXQuYw0KPiBAQCAtNDEzLDYgKzQxMywx
MSBAQCBzdGF0aWMgaW50IHVzYmhzZ19yZWNpcF9ydW5faGFuZGxlKHN0cnVjdCB1c2Joc19wcml2
ICpwcml2LA0KPiAgICAgICAgICAgICAgICAgICAgIHN0cnVjdCB1c2JfY3RybHJlcXVlc3QgKmN0
cmwpOw0KPiAgICAgICAgIGNoYXIgKm1zZzsNCj4gDQo+ICsgICAgICAgaWYgKG50aCA+PSBncHJp
di0+dWVwX3NpemUpIHsNCj4gKyAgICAgICAgICAgICAgIGRldl9lcnIoZGV2LCAid3JvbmcgcmVj
aXAgcmVxdWVzdFxuIik7DQo+ICsgICAgICAgICAgICAgICByZXR1cm4gLUVJTlZBTDsNCj4gKyAg
ICAgICB9DQo+ICsNCj4gICAgICAgICB1ZXAgPSB1c2Joc2dfZ3ByaXZfdG9fbnRoX3VlcChncHJp
diwgbnRoKTsNCj4gICAgICAgICBwaXBlID0gdXNiaHNnX3VlcF90b19waXBlKHVlcCk7DQo+ICAg
ICAgICAgaWYgKCFwaXBlKSB7DQo+IA0KPiAtLS0NCj4gYmFzZS1jb21taXQ6IGY2OTAzNWM4MWQ3
NDM1NzQwMTUyMmI3ZTQyNzVmYTZkN2Y0ODJhODUNCj4gY2hhbmdlLWlkOiAyMDI2MTIzMC11c2Jo
cy1yZWNpcC13aW5kZXgtZjg3YTNiY2NjNjFhDQo+IA0KPiBCZXN0IHJlZ2FyZHMsDQo+IC0tDQo+
IE9ya3VuIEVtaW4gU2FyxLEgPHNhcmlvcmt1bmVtaW5AZ21haWwuY29tPg0KPiANCg0K
