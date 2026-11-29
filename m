Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.77.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795989823;
	b=E+dE2wPtsd7PvEQIgsQvF++VhMxfNRwle2qs8YaaWrfcB/gZVISBvJb8kuevuCozFYyE
	 rx3eA9BL3sB7oSjJFDkvL1Yb1TBw849uwneC+wZA7UCx1T4po9gljdcvUzpIa5Pm1DtTt
	 mdmSLlYe9NbA27uph+Lrva8Qtgu5+9yzFm+92gSNmTX6dMZytz6IjEgYn49TimJcWO5XS
	 jnVoekHER5QhCJuW3EAym2ej8LNPU++eYbSZglJq+/6LZsB8jExWpJzfqvt2zpBsTPOcG
	 BQjFIDtMf5Z4CWKqawsPuA5FmhuGTTrdNy7Ea+rXWAZvfrpLSR3XG4nZQmYmRGUnUpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989823;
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
	bh=RGSdFS4DbakOU1kQmqv+727r1gezHuO63h4jyu+xwno=;
	b=RMCiB+DRZaCTpHUjf+9G/oVzvdx0IT9vJTiGnR+bdePtFKyVU04n0csRlz86C18RUlL1
	 atxQZxwic2F5OKQ81g48Ltcd+gTckkEuHxWfm2KFaDFvWPk7LtkbEbD+rrwQgeaRJaIiT
	 +leG9vblxQi1wMzWndrqVLH4ke2dguGM0y1ZwVWf+7HyoZjX0m/rloLtWfEI56t3OYF+v
	 VdGNuEbW+fegkstbfZ41a9p0wFonqpGO6P5LYqV/5EsQ2NhlGoyAQCizRilDjh6otEG5v
	 ABEM7Rby96sQxTl8Um0mFQj39iWKLMNtyytZlSl8mfYGqBcjTMylzdOSRknOdW85xPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tritechsolutions.se;
	spf=pass smtp.mailfrom=tritechsolutions.se;
	dkim=pass header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=iH9UosGk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.77.139
Received: from MM0P280CU010.outbound.protection.outlook.com (mail-swedensouthazon11022139.outbound.protection.outlook.com [52.101.77.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456EA606A31C;
	Sun, 29 Nov 2026 22:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456EA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=iH9UosGk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eLUt1AMXzgjkmWNEa2KyyFdhIhGmU5NpPnIySMf1Gsd4JsSwHbgZeTNwsOiQiV7iT1TYZsYV3LxmxhZTomuz4WguYAZUH2F4tll9oxTzQpMfcQf6iEfrN6J2PnmHtshPz9gYCXboirsCvTIyiNqojGe3hM5i3FgzRrixJI9r4+HT1aV6dLUeUHkYxXkEqX8rzKK/GeFx2tzvLze5vicZF4AeYE4kLRILbSYGDDSVquR8pxA21/gr6Zud2Bg/9lphx0IpmYn5Lgmf7WZJlIjQ9hvKO5aPfoBeiebpRfmW7owJC7c/DSMlbkzw6Xbjyis7uuNGftyvl/UdAiGu4dsYlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RGSdFS4DbakOU1kQmqv+727r1gezHuO63h4jyu+xwno=;
 b=BjkQ/waesF1jjbMt0+r+mK32d03OqWenZlc5C5hb95d9iRi8qfQfLMu6tfQonhmT6YUaA17vmIWDRMU1R1em9OzkdoHzBrUzxNZagEY0gbGOKw1lEHK4T2o6q4WhOlsF6QrIYEzC/0UV/SyCURBBphq///VYkdJrlTa4Fbr1ctaPDIQh2VqJEVDr0RHAn95zhYVo9+oS0lnJbZK/NkYVw+8ujr6Nso9AY2CzkKUHK0mqonFZAR4PHFWm78/PWVq0Izfn/apiZGbW2hrlRFukHqluXgDK1yZZ4ExvObbo7t/DVMVu1rnm6fbsIcNk6y3Dk3oKZupt0JAdRZbgcUq1zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tritechsolutions.se; dmarc=pass action=none
 header.from=tritechsolutions.se; dkim=pass header.d=tritechsolutions.se;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tritechsolutions.se;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RGSdFS4DbakOU1kQmqv+727r1gezHuO63h4jyu+xwno=;
 b=iH9UosGkvbbV7VUa0lgHlXsYq0G1ey3AfJPBfVc+z+IW7kSGZFFruyoEKNC17/PZRbMuOyrwBxBIFAUCbmjYa+woThpYPzIs575dxeV4C5BxRvQfGooKQ1yD3IbYDlHLPla8SU6x2RywYIlcUJ7bLT74ftyebLiFYbEIfg9QKnLVx3PUA3zxydCdwPQ8/vyQiXgkM6phrhijhGn1hNmKUPIYSBpD8hrpqElhehatrHhfkW1WHP62323u0kFDfrgU4x+U2QyKvr2/TKgLoBWDjgB9i2cG4gnBKwVpVnZHjhEHi7OeQelGDzQDUfeK6Dw+H7fFMIVWS2Npgln4uJhQzQ==
Received: from MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM (2603:10a6:190:100::9)
 by GVZP280MB1971.SWEP280.PROD.OUTLOOK.COM (2603:10a6:150:23a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.14; Sun, 29 Nov
 2026 22:03:37 +0000
Received: from MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM
 ([fe80::5d03:b37f:107f:8f3e]) by MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM
 ([fe80::5d03:b37f:107f:8f3e%3]) with mapi id 15.21.0639.011; Sun, 29 Nov 2026
 22:03:37 +0000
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
Thread-Index: AQHdfp9v1NYBF7P0JkGnB0vbhGeXcLdCROCAgANT5ms=
Date: Sun, 29 Nov 2026 22:03:37 +0000
Message-ID:
 <MM0SPR01MB62788E40E924E4B7BF92EFF76F94F2@MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM>
References: <20261127-wol-net-v1-0-769a2aff91df@tritechsolutions.se>
 <20261127-wol-net-v1-1-769a2aff91df@tritechsolutions.se>
 <8abecae4-8a6d-4608-bf97-45423d69541c@lunn.ch>
In-Reply-To: <8abecae4-8a6d-4608-bf97-45423d69541c@lunn.ch>
Accept-Language: sv-SE, en-US
Content-Language: sv-SE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tritechsolutions.se;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MM0SPR01MB62788:EE_|GVZP280MB1971:EE_
x-ms-office365-filtering-correlation-id: aaaf5cc1-6567-498e-0b96-08df4e649e7f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|22082099003|6133799003|18002099003|56012099006|4143699003|10067099003|11063799006|261102123227099003|261021121427099003|261022115727099003|38070700021;
x-microsoft-antispam-message-info:
 +feAcdEiHBL5owcqSixYVupQqk+kPxQKGIxglg5VVM1UBb+2jCqyTOhHKbX610jJzZQW80X34YCsH1qKO1O8wUEBIFuXDrRe6FQgsj5CTsRUEnDKoYAxdkn6j4dsQj/FqohWXyxYaX8acflwz48LFWAWi9uQQDTV5UobCiAyS9odrfHB4uVzEqtvOpwqI4g013P00PMTjhkWx6+8giR2siJPZZcFrKyk39m94BkZToPkvk61W6OS3P0tuWNwrDIXvll17uZJckr+WyXu3r96cYtQuB4dTKuBTKffWvCI+rnoyhs06Wdd/CqYdVf+CgOywcCBrjix2jSCoUmE7uN4BcQPvcFFiGmNGBwhXwZPH6d5UYQ0bc/F9qFQfxPr2MtjIR07kBjUUESqdtujYkNqoygiOJlSlHonLjJoQ042AT3zl8zRbxfxColrz0+Y5LvfnYFoebPumKHcazc3dtttj8328KJi4kUuhlwj+vXtoxZfP0EW9xH7QMwNLhAMUERNxQnFcJ83u9hVlnDpEZNB/WyNPnaVe/pI77Cgnq4JnDs1IrzmV/EDwAdr9K8ccoovDrnYBkhKUYqaGZY7n+c/p9Wufxw78QjRBN6ucArLlc7/NtJoTVD6elXOe+Su8QhJYWHqhcN+C8bZKpk5aJfdNtyszL9Whii+yUjH+CC0fL/wy5YrWWZ6TEgSwBdJBc11qLzvZpIBahBKzNssedAem8T/vlC83ABoHCBMStp3NBo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(22082099003)(6133799003)(18002099003)(56012099006)(4143699003)(10067099003)(11063799006)(261102123227099003)(261021121427099003)(261022115727099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?bV7nAbMJmmI6M8tovhvWX5yRl0kEOvOFLksflsYpIYCrjo9dQ0a2JwXyc6?=
 =?iso-8859-1?Q?UdHjowDfsNlQlWYuJJSbtlcOl5Td5X4E7RMqjVtIXhH5wqG4Gr7fgdS0+l?=
 =?iso-8859-1?Q?f+IDxo1pxvhYZvR9uqBaig69S8WVVKkRCchnAN5Cp+h6a7JNk7BAdozAYQ?=
 =?iso-8859-1?Q?yR+DwqP97wjibN/ea7Uf4jC5GwghDAW8VW+vnwWukBidHtPnfpxio/LEs1?=
 =?iso-8859-1?Q?+A1xRS+ewzzjamGZbrWz/ORVMQiXWGGf3+bFJpF52bF1SVd1GLpIxsikXl?=
 =?iso-8859-1?Q?rN+leaG5F+ulu3Fnh18+X644ThMBsIUheiE19mamfywNdD0yt75iWKoEPB?=
 =?iso-8859-1?Q?f1fvN3/bN6ffOOcVI1xI5cbHYn9G2Foh+KrT6YU/yZP/dxyDqZBZ13SurI?=
 =?iso-8859-1?Q?mg2yfgBHv5OTflY+BzJk30GAZVCwxSPejLsLxaNuEcLZnFUmJlV7GxQki1?=
 =?iso-8859-1?Q?42VDAs0NkMhMXVEyx6clF1vnOJEqv6V4gqqpSshmtri+HhIt/5WO5ZMxE8?=
 =?iso-8859-1?Q?eudfRWGEKulpR+vKDjvoxV24wGgb/qPQr4XPmuiOQqJRQ+hBRih2vAIxBw?=
 =?iso-8859-1?Q?Ove6QDJA+WJsNv2BzjpB5Kf+sRRVWuKTrpi1/JGKZyZoe2bwUptl+DIaNs?=
 =?iso-8859-1?Q?FZNEkFDnX3DBHYD4zSBLRT7PXXXj5iDpomyggal5eLY/OFtR4ejbhEngZj?=
 =?iso-8859-1?Q?uGOJGaPKwBopkg3kILf9tK4rYpR2Ct3gKmcTIxxbIGSMQHmuuIVMzfZRiv?=
 =?iso-8859-1?Q?xk3NDTAFicAYmIPTPJvW5Eax1h4qySeUlDRzholZE+OXRDcAigjK7by2k+?=
 =?iso-8859-1?Q?xc4/CjBVmjOorKGcPtzt390tvkWOpJ5+WgTXovkdHjJq/bsxkeEgNB4o7D?=
 =?iso-8859-1?Q?eo4mEx75MkkHhZ3teOJyVhKv4kAk6BVC8R3SqIQEflkYTMHovIt7BlddWO?=
 =?iso-8859-1?Q?k9/VR4f+lSg1phuWuHafOnLPdnxPbiB4+HZYiNPjOwh5hdDOhuT0DvcAdT?=
 =?iso-8859-1?Q?ME5IanLlFLVWh99nDnvq8U9onUTwgdUBGwyjmieIbiP3nWnTlgxCidU44Z?=
 =?iso-8859-1?Q?m9g8IuACAUjUa0NGC3iiYzb4uzmBFcyDX/JNqwsMFUnmWxX+ohJmxtTKgf?=
 =?iso-8859-1?Q?g4ZpssRvW8hmyR5JquP6eaGj1dSysMCObguYxnogrMYJHsC+P2GaQPsgg2?=
 =?iso-8859-1?Q?iDQnji7pgFGRosxaWmT2gie50h0kFkWbKYDQehOH8D/idUYPZtvY/EmV6y?=
 =?iso-8859-1?Q?IEd+hU0pOSpRtNUn7aNwfxc6AC6gEnT92M949ke1GcFFbg50tM9Q9VJpRf?=
 =?iso-8859-1?Q?4Xg2m7rHvPFq97zwN2n45SNvQS2FxPRxEWPlMxdGUUSzYWsBR5W0XzaokN?=
 =?iso-8859-1?Q?/CqGhqrAuLjkLDAHsRB23X32nWtU1sjRUqv1Tu8xIzfdpUjfS9fPmmQiPE?=
 =?iso-8859-1?Q?5vmXlhzzExQprKurhGPu5m4XfPjiuSfo3ldC9wudLhElnJhfd8JGbfnHJe?=
 =?iso-8859-1?Q?Iq7dWmYBehYGMlmAa1P8PvRCTm682TAQFffRfievJ5iauSNpsaOvOtOL78?=
 =?iso-8859-1?Q?LB0xoTjxDps+7Ucw2aPNu+nkjT8ySGb/6cjhgdLFrjGNpiUFz8pRZiG1kD?=
 =?iso-8859-1?Q?vsU4me6W2jUVIcPnjI2tFlrxEtQ5sH/IrLJ5JSnaNf8OMtbCKJkc7vHFKl?=
 =?iso-8859-1?Q?6Gsx5y5VHXS/+TOWjWPlk5VHwOzBl6TGyAnPu5KWxNPS5VvjYPXtDh/iZQ?=
 =?iso-8859-1?Q?CTdZK25Nn4Q3L1QCbBFWpl7PpryHG19/MrTDloMsLYLy91meafyWgtgiNh?=
 =?iso-8859-1?Q?ItW8y8Ze05Z7+wgeS2oJ2BJvaqDoxKI=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: aaaf5cc1-6567-498e-0b96-08df4e649e7f
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 22:03:37.1952
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 150427fe-46aa-4d8a-8b27-19fb6f0a7670
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1UAcxl4zFIPu7EZb9fcZr9o9exr6o5/snHblMyldfMxj3SxMqlwlmamTDpbJD8MkBW8icGm/2MJIJSjfKWNDkpdlLUVUf6z0WxBj+XnjwwzIBu8Lb7w0OGrplzgbGS19
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVZP280MB1971

On Fri, Nov 27, 2026 at 07:56:51PM +0100, Andrew Lunn wrote:=0A=
> Can this pin on the MAC actually generate interrupts? It would be=0A=
> better to turn it into an interrupt controller, so all the usual=0A=
> mechanisms just work, like PHY interrupts, not just WoL wake up.=0A=
=0A=
Yes, by setting the PHYIE bit in the MAC_INTERRUPT_ENABLE=0A=
register I can generate interrupts. It also requires=0A=
PHY2MAC_INTR_POL in the GCR register which was not set=0A=
by the firmware on my board.=0A=
=0A=
I tested it by manually setting PHY2MAC_INTR_POL, PHYIE=0A=
and INT_OE (DP83867 CFG3). Magic packet then triggers=0A=
an interrupt in eno1:mac.=0A=
=0A=
Willie=
