Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.76.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797796169;
	b=UftquxdSocqHHrywD7i8+K66V2rG11JLFpm0jZ5/WD/0qckl6LoimG605HeVnB8g5ub2
	 Sl+XIeOvDQ3cvf+wRFCJ+eiDSAI3tlP9e4HwhmaOIWds19lq9RVSszzWXpjgeBfX4jN+x
	 KVUhv+mkDEzenTKfg1Vr4h3lGKyTTSMW9zX2zTNRnK+gLx7OcYQ8lB1AxXjWKeuwQuJi4
	 pdqvHtg+qB68S3vYMOCxtG84w6+62GXY5N9aZguivL9IBCIFCPsrDTP5i1PCYvuz17ydM
	 5WAFTwXHEp1gAycYw7I9yGV+z71nULFjUOvP7UbWQFneCg1Oapo37iIDl0oB/OCz5dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796169;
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
	bh=ixB5YdZSebPAckxob0qE1GzBqFsgrSnI21fK2eHykr4=;
	b=Bza1H7kkPt/32+c893l4xTTH5oS+uzMY6q1jy7lRSYsLiAhlj46TpM8kox/iSHy9aTJE
	 11M0yAZAd5nOeCcuyqmWUKzha0poJPD8Tg9q3A+05V9f88UDskgXC05i9NpqUKQ/DKdWu
	 PgFNx5V3xchqZ9jKDNdNDRJNGx9zEsuF2540ueX9iUynjne1pu0+3OFb3oD2tkEe0EPgw
	 DfEp3pB0Jfx3pYFTqPvnVACIC2RQpm15QQr9qAb9m2a4NInZyNnkY0M0GFnKEzI8ObOpK
	 hDGly/eG/FDaCcleYANxSOcwjr+nzb8lXAzxxLA3/5H9SLBtuZrC7khb1dPmSwzbJSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tritechsolutions.se;
	spf=pass smtp.mailfrom=tritechsolutions.se;
	dkim=pass header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=jjhsSiGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.76.111
Received: from MM0P280CU009.outbound.protection.outlook.com (mail-swedensouthazon11021111.outbound.protection.outlook.com [52.101.76.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1626606A31A;
	Sun, 20 Dec 2026 19:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1626606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=jjhsSiGi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cKLcvzcDQFrzFAFVnE5muhxjQR5Nv13Jq/VYCOzLGOYh4TQ7uboCsHB41wNFVR0vvVmAxnosUHaF7r5J0QtFbqMudN2aeQY77YB2OKj4pGscC5mhelks33kKlm/G40iyMtI9arhLHpDoJpfryE0Uo/L+fWW15nW1lewcIRTq1kscjVY7LVuJrZPXi7WIC6FYYBy4+6hIgCMwD98H9Q+Z2aqrVCDdbmpclIka2JY1v7jIPR2i7qucEp8kSfb2GZYMdB6ItqFJNms0NGuv3dY4N8ztFLi3XSVZn10VU9lHez6/YHfHvPeCM4eLVPVGDKyBtb9MXmXuzIvlEtpC5AUWDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ixB5YdZSebPAckxob0qE1GzBqFsgrSnI21fK2eHykr4=;
 b=rvYhss6t5ZLOGQrwQZxTE6wI3n0a97LnnG/XkJSOxedB6IMKHrBeW6BesWlz21VRQpbaIsux1T1DBBdr2M7h3Q4F0PPYS7Q9nr50KglmUp/OpwTYDiGF0rfdrA0vl2zIVsVBnfecGD8DhCPrYtaGK5fTjk8p1Lk+whO3yTfVXVnex5jRmwFJwz9SrWsAtenio/UknTbiVmbW4jN0MAfihIEglbh4vR4P2qoOAL/NL46AuHv2TCuyO/ndXA38sxc0hJ9BUxpTO29Sp6FtaeiHHi0KWNz2GpPvrIngEkd/veEoxnxLQOqTVYfDqZqyS+qYPRZzZjBbXSAuJ+tkjUrWug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tritechsolutions.se; dmarc=pass action=none
 header.from=tritechsolutions.se; dkim=pass header.d=tritechsolutions.se;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tritechsolutions.se;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ixB5YdZSebPAckxob0qE1GzBqFsgrSnI21fK2eHykr4=;
 b=jjhsSiGilAEeQLCR//AmuuK/8n7DG5hCQdu48X3lXUDYG7URHwGhtbaioTNlqsomC8TZPFdOfBxW/3xCurGP11xxk8yqkf8xg9yiZSYTJQZf0DijPtwYSZWuiwjjWUoxTL5wlHt2j/ZKUb2EQ2dA5fJ1jbUCS/ddMaKCYogCa06fYyGCWB3Pko5x47W9mmx5XYGzCHGE3UDDrYiiFbXosZiJrC5CUUSInjS1O2MAJUr5xuZ1X/AdZOtMXgJJ2b5K9L0tm2GuMBjLAf3UqyozFe49DOBtUWpKUwSb6VHnjb04MGdw+OwjIvz4bcq/JsaRIQtVlh22L++E848OhwjXAQ==
Received: from MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:100::11) by MM0P280MB902031.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:100::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 19:49:23 +0000
Received: from MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM
 ([fe80::9df0:3cf6:fe7a:82e4]) by MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM
 ([fe80::9df0:3cf6:fe7a:82e4%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 19:49:22 +0000
From: "Wiholm Willie, Tritech Solutions AB"
	<willie.wiholm@tritechsolutions.se>
To: Andrew Lunn <andrew@lunn.ch>
CC: Heiner Kallweit <hkallweit1@gmail.com>, Russell King
	<linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Thomas Haemmerle <thomas.haemmerle@wolfvision.net>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH net v2 0/2] net: phy: dp83867: fix Wake-on-LAN without a
 PHY IRQ
Thread-Topic: [PATCH net v2 0/2] net: phy: dp83867: fix Wake-on-LAN without a
 PHY IRQ
Thread-Index: AQHdkJUUWQWiCYhrdEa6TNVHDqgDurdmGeEAgAA5vGo=
Date: Sun, 20 Dec 2026 19:49:22 +0000
Message-ID:
 <MM0SPR01MB69836E679F0902F8BD34D85B8F95A2@MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM>
References: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>
 <f1ab4fae-e0f4-434e-9f48-7c9cb081284a@lunn.ch>
In-Reply-To: <f1ab4fae-e0f4-434e-9f48-7c9cb081284a@lunn.ch>
Accept-Language: sv-SE, en-US
Content-Language: sv-SE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tritechsolutions.se;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MM0SPR01MB69836:EE_|MM0P280MB902031:EE_
x-ms-office365-filtering-correlation-id: 0d605a4a-bb39-4095-5834-08df5ed25867
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info:
 SQV/Dj16iSPnGBX5aVcQn34QJw79wtRlxFPAC3V8XkE0/qFB4GAm0P4uC1P/HSfAzjwYl6rc1JYcvQSPUdYr8jrsoZozDRYp9W22oEBznQBhKmGhNv9pk5Y8kNE314Le2xo2qXWr1H7BUUQCSK1I9cc68AoEXeCDoCihVrEsOKci3DGLO20bu6LLWguVvZLWT1Q4Ulfs/8KUYddWL1eiBRDdCoeVQ0LqVtPB6NmdThavcXeBfTkxNr/CvgH3tPhOgP5aeoaHDQkN8iCk4mG9obCm5IQDdoYhdvu8I79l5jDzaBf1qA4hq070W5KsMwvUgjODnoOiCWWROzeR1OyJcbx9BtI7AWkTlHDbsq6QqIZCw5+a5VG4RGxCh0cNVYakYS3VIZUWTuzGqdSQqBu6tRpys42l924Yh/d5eQn0Wb0WioA9KtDUfBOpxv+DXtuqqFvKTbubBNHNHIshKqcWUWL14sX2FlfL9PF0796Jvz00TAJW7f/3zgpqhPB79qzLXXRxqyvNcLNaHU77/V4CxoWqJ6iC7TiilsIYeDWyZsk22QoDdMae/Iy0cdPxSzDnV7GKl0ed4C66WTnMoqyAlnelzMF0rFgHHAekFiIeNyz5gFilBoCjL1Ddb9c3wiDiaQSuWcTyKKKCkpncNd2TLrQxIF8a6daajoS187SH1lIpfuy0N/ilcqOabsESDpVnMj8gdBKjyWGA09IysZ2UBN76SjrEsiA++JCJdN7pU6k=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?BLI6ONvNZFUo5lOANgr3SsO/1OujDgWe8PqwwFtqptsjmW1MtVvwfzr7Kz?=
 =?iso-8859-1?Q?Fk48Rl+TMvlLcYmOmdTn9k8yFMw0pHPPhZfPJRhkGKVLpyarvKZpMZNKtK?=
 =?iso-8859-1?Q?zq61v2inOjWaCY9REdmHmsi4rB3xbeSC/5seib+Y0OlGgZxV9X08ndW95h?=
 =?iso-8859-1?Q?ptkTx7fYN6vDAChWIN5fywPJ8m/ghjMDpYxBNfSdSpq1Z7Hnn7uLBC6Uve?=
 =?iso-8859-1?Q?k83TYhLa5SPY5uUTPtfQ/86blQ3QOwxR2w2jfrN2u43GyhqzLJdXyyTRfG?=
 =?iso-8859-1?Q?8Z18hLrHEfb8/wYK2isIjOGnKnyJoRrjOduYjWr+CJncaqn4C3rVdsuuPQ?=
 =?iso-8859-1?Q?JyPvSwPNjzW0DHtaV2sIuZvHkLcfI0gcQXL1tT6oU++qbJtucxwDnwuprX?=
 =?iso-8859-1?Q?+b+16ZZ0QmBgWNplOhCP4qvSJFk7irm/Ei56bJfDRrsGrXusbnsOE+7crJ?=
 =?iso-8859-1?Q?Bp5bAA4sV7dzWkojg1nklWcJIy3R+UrfmojIhpER8U4F8B0wq3f0EThh2A?=
 =?iso-8859-1?Q?nlUhk1FNtE5rCCWv7lcgvVGGfrrgWCW+xK8kCw+ed/c6pgaSjcnxIF+YM9?=
 =?iso-8859-1?Q?FHb/EtrHJOI4Re9JITdiKkMg7koQ6+iQxbbh6OR63b9kJFWDDrtpIx0KWM?=
 =?iso-8859-1?Q?rQQ/54Tk11ObsluuFNbD/gqVB/1Kjb6nhNKJezXza6eb18yJ7I/JiJx1OY?=
 =?iso-8859-1?Q?QJwZBWkkLl2niOdfQ2OPX9W55jYK92kxo+WKoz2GpUZi8dPcD1eKBsBWSk?=
 =?iso-8859-1?Q?pwxX6GWWjspFSHPB7z75asBnX1Hzcctr27lJLtyWVVAlHvs3hkReChgLNl?=
 =?iso-8859-1?Q?05HtzOyrFKLWG03PWoYSlfO1cV/jHkffmfgCU9Vn8k94+YrSQmW7ymeifn?=
 =?iso-8859-1?Q?bjARWFL4/YM4be009pF3PkeLgQncGFuxm0/qnJCipi8Ckmuak7IQ/BfwiO?=
 =?iso-8859-1?Q?otY+GLTM2S20Wx0n9pKbqLP7nvuMcWX131Gc5vHi/yVOpNO+498rJ1Q1Vx?=
 =?iso-8859-1?Q?V75WQ1tJ2z3sFEIGQm6k+INinuG1J1OblgfHams9whRND9W1PYtOiRrab3?=
 =?iso-8859-1?Q?rm3k7c0fFNQnRAQWNA+KW37H3bodeZYliTJDZIc+gXM7zFauvDxEuUvgeq?=
 =?iso-8859-1?Q?zPT0CXFE2th/Olc2qXV+EY1hY4U8uomqvpcl0nfw76SrrMFjriuDQ4j/AH?=
 =?iso-8859-1?Q?362jeVmdBWPr73jBeAA77XMmgBlHutxe0OlOp7ko/iGT6B7qwdwhIGbBY1?=
 =?iso-8859-1?Q?YQzXvytWhoYWj1YT8Wb6UwDAZIBKXFMCZdkUN8Z/ZPgsEeOfch3/4xdPVS?=
 =?iso-8859-1?Q?EF1/yfugDYiSPTxxmX8pJdhWpsMUZ6/vRJx9Xdqfd5y0wujmPhQrOMtJIK?=
 =?iso-8859-1?Q?cDCsqumIMcWPXwG88KttFScmu6lOH8wprKG7EilJOXLXwXCO8YYd6SCsFv?=
 =?iso-8859-1?Q?GNsLf4aaCRpEc4nNDg/lSP+Edt757xP6WySkaBAeWryIYpYWW3PIZyxCrA?=
 =?iso-8859-1?Q?uMW/0j986bFso2yLfeXNS8Ox3znr98ZZS9rNhncWfNE4cF3f/NFdFeKzSq?=
 =?iso-8859-1?Q?T8puN4eoG0YFW87EWaejsZ0RuDASPJP+S4LhALnTmz3mBABhHC83rQ4AyG?=
 =?iso-8859-1?Q?R+Ct7mPCBSBi9OGauQNcSHnOMFvPvAf9Ut8u+XZQnTVDAFBdmQmTdromXW?=
 =?iso-8859-1?Q?X5BvUtOaM+F4olk30ijXJipDfYKy4xhDiDVpapFrfI5oBNehBabG4pN4Jw?=
 =?iso-8859-1?Q?QecaHhrocaDIIgC53wz/S1EDq7b2WgwnxnPMUVbf5KtwDJQPjSA5FXYjHu?=
 =?iso-8859-1?Q?sgfCWBIWMacHeov7kOQc5d6aQQUe0VU=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d605a4a-bb39-4095-5834-08df5ed25867
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 19:49:22.8198
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 150427fe-46aa-4d8a-8b27-19fb6f0a7670
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Q7O1AhVUVLGUnxsRE97fHUYO52oB2Lz/QmfAKjMfyaIbK0CULrej0RszLK/+P5H9TpOZHk/VA+00zKPGzUByHpozkjBnpo1P/YQ0HaDtadC33es1H4CkG4c7CwcrjKhW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MM0P280MB902031

On Sun, Dec 20, 2026 at 05:16:52PM +0100, Andrew Lunn wrote:=0A=
=0A=
> This never worked, so this is not a regression fix. Please post to=0A=
> net-next in the next cycle.=0A=
=0A=
I tested this, and the first problem is a regression. On 6.4-rc6, WoL=0A=
works right before a129b41fe0a8 ("Revert "net: phy: dp83867: perform=0A=
soft reset and retain established link""), both on the first suspend=0A=
after a cold boot and after a link down/up. With only that commit added,=0A=
both fail. SW_RESTART kept the INT_OE bit set by the firmware, SW_RESET=0A=
clears it.=0A=
=0A=
The problem in patch 2 was there before that commit too, so that one is=0A=
not a regression.=0A=
=0A=
But I agree with your other comments, also that bcm54xx is not a valid=0A=
comparison. I will drop this series and continue with the interrupt=0A=
controller in stmmac for net-next, which should solve both problems.=0A=
=0A=
If you think the regression should have its own small fix in net, I can=0A=
send one.=0A=
Willie=
