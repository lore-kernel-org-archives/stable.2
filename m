Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.75.118
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165531;
	b=uCRM5V7ZSJxL9+I3VjueT+fnkeGEScU8jt/LBugaXBHIH1ol8eAZomauiJeXt7Cwt0V8
	 5979ssnkRCshfPJ2syTNgiNyxs9c2o208zmu8TLYVSQkGXKvUjEqlwdFQcf5trfszfhtN
	 Xf2sFmnf1OAok0c/o+XDmQGGtGLQbgG0wVYKx58x/Lc4T2SXPW5cuGYXD8g7Nrs84ZPvT
	 m0z/FJ67bV7ZthmmJobB+MDZJddUu1P6Sc0SFmrT10MnreZuGX6UdDmiegbuNLkwuXTu2
	 oDkahf52UX6wI59jyaV8WS69ZEPZdEL3SO6dtbslCWXRHcBtVNf5kr5ISLr+bD49xtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165531;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=46kF82bf3fYYTInfl5HJlez4l5bgEqOz8/rPrBJNW94=;
	b=h3BZvylS7feDKbrCX0VuNP2JvATxttrT9Jj0Eyzk3BJcH6xApLHmD+UmVs4qm1zKFpeG
	 +hUin2wFEPchUUSBn6BjXXC2qa2J3y7wu2xwM5nQq67oCdKraASM1A2OpgLmf8W5PKUl+
	 523R5FDHf7mylBf2WE5N9R3F1mz4p2L7dYK9Twd0kOiuZfMcGw/mKJuovBC2jgQcy9VmR
	 hfJdXJaYiI7ld8YsMyK7evwgPRqcga3Z2JrW222c6Nu2oHAehVomSZowXHSzyQ2z2PH09
	 3++v90O4Wu1hmOg+Ed4KIBflBs1x0p+wCkjIEk4Bjp9LnmS3PmbTMhEkyhPLCRFWMQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tritechsolutions.se;
	spf=pass smtp.mailfrom=tritechsolutions.se;
	dkim=pass header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=YBacNka3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.75.118
Received: from GV3P280CU013.outbound.protection.outlook.com (mail-swedencentralazon11020118.outbound.protection.outlook.com [52.101.75.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4942E606A31A;
	Tue,  1 Dec 2026 22:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4942E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=YBacNka3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PruanA5bdDSscBBskGc+iwen7RuGLhQJwdzi/BS3ewQwox41pSrjWqQIpgVSQAdVDz4AOO33y4mo3x0xVc5fQxkVQ9qwF/m4efOXno5eCq9GXmpw48eZbhory0W6V9waKH3e32MwhDnc2KTx4Zf1B8cXuM139GnD9SNndnilk/bblakNEUn8r1nHcGe1rWXq+evWHvjlM0W0Dqi1On+uvseFVSPnTwC4wW95qCfrj4e37AXBwBbNzWKCObn2lL8Yq+kMCqQq86qLSc7H8zsdvSnYhUIvHlKAmrpUrWrd+dxAbq2MMVA8oGEIf4OocmOdZcdizlzlTnCjOifhjY8Nkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=46kF82bf3fYYTInfl5HJlez4l5bgEqOz8/rPrBJNW94=;
 b=sZqm3OvKNn0hAwAlMKkG5m0CjG4KFiiiQoz3dm0LKIJAxWEP8XQB6MwutJsWwF6YxeiZzp6LMs+69NodTtK/ytMOiFHiyNBGCAOOyrtukE2y9xkW4hCpgXCsghZMDibBx/zPg1ZqdqElfBPejcOtTbslK/knSP0xpmF/O5Po+V3YoOJBq+zqCGizPTGLUls70KheA6NZVBCGFdWKTuSwDxiOrSq3fescloR8tVODmzjilT9xpgEjlMVJOZQcm2akmelAHcz2Qo4eQaXMvembCIg98nX1kAu2AZtpkAVUiPujcdZW26yRT67QPvq7V49FpfrO7T+bEXJSW6fPJWrIPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tritechsolutions.se; dmarc=pass action=none
 header.from=tritechsolutions.se; dkim=pass header.d=tritechsolutions.se;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tritechsolutions.se;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=46kF82bf3fYYTInfl5HJlez4l5bgEqOz8/rPrBJNW94=;
 b=YBacNka3aY96gijkr7MZYpYu2lYzkGvcA0jGdcxLtHO5WHnrBUoX+oNuQ/8azI5bTqt2LoUFIEXjZ2eTHjyPPnEq5YQX4DK7yF9Z0Ywir2v0H7uWEd9awXMpEjsyPgS3cc9ezP9rZBZ8LtqdpuFvkbDx6Cjb5wYLdmPxQWxxIGYEIgtsHl2EXYaX70R/c/FxRKw71fpnK7fTY8Cw+q32h7IXf854PaBLFmPelQ8y3LXJUiZGQNytsrs0GqAF5pmaaDV6owVTsPctlo4akbIgWOHO+4uawqrk4jf/VqXbyDeYJ1gyxi5PFqzzoUugOgb1lleONeNuYbg4Ll57YNbiSw==
Received: from MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM (2603:10a6:190:100::9)
 by GV3P280MB0179.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:e::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Tue, 1 Dec
 2026 22:52:03 +0000
Received: from MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM
 ([fe80::5d03:b37f:107f:8f3e]) by MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM
 ([fe80::5d03:b37f:107f:8f3e%3]) with mapi id 15.21.0639.011; Tue, 1 Dec 2026
 22:52:03 +0000
From: "Wiholm Willie, Tritech Solutions AB"
	<willie.wiholm@tritechsolutions.se>
To: Andrew Lunn <andrew@lunn.ch>
CC: Heiner Kallweit <hkallweit1@gmail.com>, Russell King
	<linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Thomas Haemmerle <thomas.haemmerle@wolfvision.net>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH RFC net 1/2] net: phy: dp83867: set INT_OE when enabling
 Wake-on-LAN
Thread-Topic: [PATCH RFC net 1/2] net: phy: dp83867: set INT_OE when enabling
 Wake-on-LAN
Thread-Index: AQHdfp9v1NYBF7P0JkGnB0vbhGeXcLdCROCAgANT5muAAAlwgIADLK/V
Date: Tue, 1 Dec 2026 22:52:03 +0000
Message-ID:
 <MM0SPR01MB627881224EA83DA8251516DA7F94D2@MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM>
References: <20261127-wol-net-v1-0-769a2aff91df@tritechsolutions.se>
 <20261127-wol-net-v1-1-769a2aff91df@tritechsolutions.se>
 <8abecae4-8a6d-4608-bf97-45423d69541c@lunn.ch>
 <MM0SPR01MB62788E40E924E4B7BF92EFF76F94F2@MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM>
 <fc0234cd-f01b-4e9d-b25e-e496b95ced55@lunn.ch>
In-Reply-To: <fc0234cd-f01b-4e9d-b25e-e496b95ced55@lunn.ch>
Accept-Language: sv-SE, en-US
Content-Language: sv-SE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tritechsolutions.se;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MM0SPR01MB62788:EE_|GV3P280MB0179:EE_
x-ms-office365-filtering-correlation-id: d1d4e7df-b5f5-4cbd-dd6d-08df4ffdb775
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|18002099003|22082099003|6133799003|56012099006|261026140227099003|11063799006|4143699003|261026121527099003|261009223027099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 qd4Jsneuu2UfvLYVCOv0fnnzWS7Y2Kha8owEqKwvcK6NqJ6hC7ibvv/IFO8LoM7NVqyx2YaY7Hr+eG8OshSg3rCRnF5IPX3kFVqSCU0YbltOA7P0pfRJ65bRcTm7I654Nugg1hMh8faFZfAUe4Mwwdm9O2L0sBtcS+GWMQ7hCYtF8SdOXDH2D76/EmqbAk0WV58cens3nRQJB5KuiRxzGqfI/eEWz1lMlJzRpSjd59XLxJhefvo0c09zqYHTHYrPlg1rXKVrndanZwlYeRnX4XRyumcLofgPFBQt0togCOULBtM1Eoi6os6rjecGLE0pc/u1/aTdQVIYlQQiIMFgXT5VMSpxzE0Sidix/GWZuFpqPzCBb6VbH2VhlgzLpFjSDyzH+k+8GluptgYeMxlz43oL0YeDs2d3RM/UZ/UudlvNPlsCEmkCUfSKmv7LkLQ0EHtxrfvkl/UceqdI8wLZCqJ5LL7tRLZfCvDQgxdBxMGT6jumNvCgbDtOXIDu8B0WDLm/UHeDuPV5AISG8tCAYFiNt+K/IWN8+N9zlO7Zo5I6nkZ2mf5Onzh6dgZWEwHcaGrLKhE00wfIRbigFW2vx8yHDkKZo/Vj/UpWyK0latdRgGM1fVYBIZGT4ZY4H74FrhsiYA+WggvM4wkiPBBPWLd2vtveOhxz8EGLcxvwTFU39DXuMwshuAEBI2lS3erzLKTI0oZdmK/aq3xPZSp897umAsRA7BGm0DTkRBmynxY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(18002099003)(22082099003)(6133799003)(56012099006)(261026140227099003)(11063799006)(4143699003)(261026121527099003)(261009223027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?biiTnGA6d251rvMPa7Mo291gW9FK+EzUbLl2ZCjXIs2S+hHhhamCtYGo6k?=
 =?iso-8859-1?Q?pI+xUy6xYSupxTz4IqwumjiBAPQN40sRqtvSGPVQHIdgCr6oj9Vv2JvO2j?=
 =?iso-8859-1?Q?Xi/VGVKAAKOAHEwBdY9YLq2u+R3Pa0j7p5MlGJBZJrKkF+3bmSJkJEMkpn?=
 =?iso-8859-1?Q?fK9ZsHPixBgxOsrBd8yDi3Ds67jZ3LWkDqYupRy++0wrUhwTZvoToC7Lfs?=
 =?iso-8859-1?Q?SRIuIYmx+5ZImaWQtb/4jsmRzmN1quR+fDsUWzYjvB1SDNaqQIXY50g0iT?=
 =?iso-8859-1?Q?OycgOqyy0WfagKcgJXH/2oDlC3snxcep2unwdD89WDgka8zrlqGA6sCC8m?=
 =?iso-8859-1?Q?SGke2auGvG6SXp0twtC0ZFCoNw+HHQSPVPUT7FoqDwiMT0ab21mHrzqUv8?=
 =?iso-8859-1?Q?ot+HGF6tvVXE2eUGMOCGNOp9U1njuVn8DrPKAjna1tMzrhhA2BEGF2A56u?=
 =?iso-8859-1?Q?81fyvn7pwHzooASSQrGVwXhdeweS+Y/kzxeZ3/rvyya8zSPj/TjhUtHvg4?=
 =?iso-8859-1?Q?iEquLRlUGlLnYw8BMnwPkGZloivuhc1etH67o7UqMoG4588nB31qSvr0TA?=
 =?iso-8859-1?Q?Bn3uiU4JgVCGVydT4yxiRPdNf3FGWKki1AfAJi/GYSmL9BdE2wZauYlmYk?=
 =?iso-8859-1?Q?tYpGUuykpOO/gNQGmNz/Pwv8gRYAXGjSFoTinrxa1wu4x9J13I2GcAPEYx?=
 =?iso-8859-1?Q?gZMOYExE2stnSfx55JZSgJTXiUnCiuPAcZGXz+YfdI0BJuc+7DAnCMZPLj?=
 =?iso-8859-1?Q?4j+HHe0sBnckI+4D4nZIP6qMD2hjKy/hHB1adVwk+R6dL6j+1mvwkM4ca7?=
 =?iso-8859-1?Q?XYLVgkVHbzZzovpWh9sePDPZyCNuu4990EmUeF1E+zWSR0gOiYgfHuqQo1?=
 =?iso-8859-1?Q?lo7BWymjAhNCU2MJlDr1d5dpI5oN/9pA4y+Cx2zW/338WxkM1Mz7MathE8?=
 =?iso-8859-1?Q?9N7Kj+JCMi19frH3EfYlaVS4BsEI72AITI3urqgz0Sp6EATFjnNCobXRJM?=
 =?iso-8859-1?Q?07TYbTNBN6aIHb4wGQobbMBBEYbJnnGbA84w7D93N2YmRvTM0VB63Z5ZSj?=
 =?iso-8859-1?Q?LM8Pa9Q9Hx3pRTkd1CvrFC3H1q19kLeOEbeqiueIwgbRyvICBWVpGh9c/T?=
 =?iso-8859-1?Q?3Gxq+T5IH1p+BNo4bFd9BzH9lFw+yPgxBxO66g5O2s2bUE/uLXpTU6wP4O?=
 =?iso-8859-1?Q?5DZmPbJjTqASdutur3uALhTUaV3JOn0KaKKhs6FNPcgtaqGUw3ZBMndMcv?=
 =?iso-8859-1?Q?Sm3hg3c86/emJndDnS2yaJMATJ15pIMbewz/dLUcelX5q6Eqet3YmRj0cB?=
 =?iso-8859-1?Q?07PmnvSyl84PVtua2BDelv7GXifR9WzM5MlloKdDWWitqJ17HdW/RVEEhN?=
 =?iso-8859-1?Q?vA5Ki8ov/FAH2TqmT6JsX9GO6bjwQZr3uTz4EmIycYUx1ci03Izcr/mtWA?=
 =?iso-8859-1?Q?3VZKMkq2R4rzEgVImSXRy4I/5a3JRoldMdxe1gRhStkhph6bK+V+2umB+v?=
 =?iso-8859-1?Q?h0a+K+A5Z4GPl2TihpgzgcK/Xe2qJ3k4Ux5KK4GIBTGW9MIy0PuSe7no79?=
 =?iso-8859-1?Q?KbblBFwaD81sjNFCis/BiE8+rk9+y+64cyNAilIDYzB5x+8EIA005XYtR2?=
 =?iso-8859-1?Q?ilBzLBP0LcN9NnasEfNojmmwdlg6wQah6UVhY4hE2mn979SmDgdvqdbyzx?=
 =?iso-8859-1?Q?OnzXjAgzjcYl0Bf4ho1TSC12QhWHA860JuNV5QOp1ItKD1yNXTYi7Y6ym9?=
 =?iso-8859-1?Q?LiJvTmLulcliJxn9Ihr0V775CQU+xeX4PZd6fymaH7MB5lUqrY9afnjmVZ?=
 =?iso-8859-1?Q?lNvjQD2dE9PoWi3pZoFw1cf73nNk5I4=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: tritechsolutions.se
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d1d4e7df-b5f5-4cbd-dd6d-08df4ffdb775
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 22:52:03.2267
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 150427fe-46aa-4d8a-8b27-19fb6f0a7670
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Z8fuslIuQ3ZCWH//hMYhoCUhrqMjPPvMhOdV+cVAUee0WPrphyISVbTprr4c2u4qjWCNaPfTsY+1MSkT3IHwD3/NTVm3P/sbIPoCdWlQNA8KUH69MzAQ/SbW0IVNkgPq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV3P280MB0179

On Sun, 29 Nov 2026 23:19:41 +0100, Andrew Lunn wrote:=0A=
> Great. So you need a Linux interrupt controller, so you can then=0A=
> ideally reference it in DT, in the PHY node, in the normal way.=0A=
=0A=
Since EHL is using ACPI the PHY gets the interrupt through stmmac's=0A=
existing probed_phy_irq path. The domain is created on the device=0A=
fwnode so a DT platform could reference it, but I have not tested=0A=
this.=0A=
=0A=
> There are a couple of DSA drivers which embed an interrupt controller=0A=
> in them, which you can use as an example. They support more than one=0A=
> interrupt, so are a bit more complex than what you need.=0A=
=0A=
I have tested this by adding a single interrupt irq_domain to the=0A=
stmmac driver for PHYIS, and the PHY then gets an IRQ instead of=0A=
POLL. Link handling and WoL wake work, but it has introduced a new=0A=
issue: all the interrupts enabled in MICR will wake the system when=0A=
WoL is activated during suspend. This is because the single shared=0A=
INT pin triggers a PME event which wakes the system up, for instance=0A=
when removing the network cable or when putting the system in=0A=
suspend before autoneg has completed.=0A=
=0A=
Other drivers solve this by keeping only the WoL interrupt enabled in=0A=
suspend:=0A=
=0A=
rtl8211f_suspend() in drivers/net/phy/realtek/realtek_main.c, see=0A=
commit b826bf795564 ("net: phy: realtek: fix RTL8211F wake-on-lan support")=
=0A=
=0A=
an8801r_suspend() in drivers/net/phy/air_an8801.c=0A=
=0A=
One last question: the PSE GbE INT input is active-high and the PHY=0A=
is active-low, so the PHY2MAC_INTR_POL bit in GCR must be set. On my=0A=
board the firmware does not set it. Should that be handled by the=0A=
firmware, or can it be set in dwmac-intel for EHL?=0A=
Willie=
