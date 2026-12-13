Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.81.101
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797164893;
	b=TcE6byf0sMOjsosorCYcL3uXQitVg2/OYgTJZh56P7Yio+K+PWWPVI3tOVyuAa8llAsD
	 5Bx3r+bezSfKwkFWxpWpsUUtE1JfNm1G6JsXOJCg8SDwhcYrYN4CvNbUXbSdmHwbOaTdx
	 QtpNCbAui/IANgyx59naW8/5e4foWBkdlQTCq0bGISgLdWQiKXI08SSIq2WcEML9qW4gM
	 KQQ3wmHw+GlD5sPRiUmK4BJV8kddG9FXcUZ/n5TTuOm74x82LEo9iPulhQfBRjAY/za6k
	 z0MFp9VomIAbTCmr+M4q9IiV0Flw9eiJiXjCXll98d+rfXOsu+t1aURO+qbtCWhE6Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164893;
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
	bh=JVz6l+0q30Rp6Et/0SetDWa8kmAYk32Zoz/a0oJbo+0=;
	b=qo6MSwuUq82+dIndwvWO3Co2IePkpwBEKqMmqyAcp8P9f55mE+vb6UxaQ38gVZz+Du8T
	 AfTVULIH4Fb6EAklyqdmEw6b7TXH7gOeMHqSshknav/ACnH+YjpLq8kj/QzgR6XDD/EBn
	 ov2cxPhzTKFbBSlKrJ7GcZp+d7R5gJpWms3hNO4aqgdKvcIZPFuaBqG+gynIY3vP9iOm5
	 gG7U0HO/xGMsbm0P3KDC2Mxn3ql+xgHpbenNFdP0TXDYj+RLTTjH/q8sSWRTrWIKLVk23
	 qRRjJLV91TbUaDfWKh90IA2V5kv4hsRflBQ6ejMX+Ur/Edm7YgMFzvQb6beTM0wI7OA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tritechsolutions.se;
	spf=pass smtp.mailfrom=tritechsolutions.se;
	dkim=pass header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=TEfg6cFT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.81.101
Received: from GVZP280CU018.outbound.protection.outlook.com (mail-swedencentralazon11021101.outbound.protection.outlook.com [52.101.81.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728C4606A31D;
	Sun, 13 Dec 2026 12:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=TEfg6cFT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jfV2m7qylq/xuBUzbJnH5kcHFAISHIn9dHnBDWUbnpxgAWydlOt8CmjlSDdyjkIrLUK/Hqszo9gaiOQ87He5tyNQppPZXnovDHD/Rb5WCtZi0ZEAnGt6l9POkQM5BgYW3IHhL7QjYiiMD4F8rlvI4MrsmyiAA2NuQXwHTdRzlQDNvF0UhYxIFgn9MPI5M57q0iiLeX452vIRffttrk2N0KSTJKtPCfjOSpHmYcAFlRsTZ4tWyKI87Y0dqhwibzesyz34eBpyG/EVdhEy6h8WHdboStfGRbhjhKW+V0iPj76LUypNSGuZBkGUu13ktiwdXIe/SGojP2ZNQZesWQMQVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JVz6l+0q30Rp6Et/0SetDWa8kmAYk32Zoz/a0oJbo+0=;
 b=PNJSX3NuvNkYaYngegzl9cDqpw/+qVQZE83Pfzd6jwiQu0kT6IcmjNvb+ZWyTcRv0E8z8iO6a/2YeLfJCIu3atmPUmbp8KITETj6Vw+ii0JdBqjV1XA+t41RMd2X9e4zB/Yr8sN08zT/qTEronkAyKzaJKS5Lnaqn4tZgijyY+eYCirZfG3H5aMBCTSFrAWEKZh6yGKZlDfx6qabk2YFNNIJq8qRhXKZzXXYIGW6EeehOilYrTQdaxaZ6k7JMUeIqTtwZIt8ZGxB6mHHYtLRrmj3MXRfjYghd9UUd2Cq453TiInXi0MuAbGACjFrCVKYTxfHHBcBnZegPRajGQWq/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tritechsolutions.se; dmarc=pass action=none
 header.from=tritechsolutions.se; dkim=pass header.d=tritechsolutions.se;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tritechsolutions.se;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JVz6l+0q30Rp6Et/0SetDWa8kmAYk32Zoz/a0oJbo+0=;
 b=TEfg6cFTYaI4KCU7JDT2xMbiSwx7umLMEmiLqGid3Ft3CudWI29GfdjZLl1vpNdcBzI2c57frH56QZOY5hx6m8EHtccgwzEs1jYnISCSYH56PB8hlMDlaIwGUc8tzle8EKQxMr1efNjjqdHumvz6oxnigRC/bQDwZPX6yeODmKKV8f7bU3ky3oXzwJrnEfDvWlzLtTkzptw0rpc/acGlD8l9W5UiwoLA4UkVWmnhkwDqtWnwiNB75280GhLQHXJU/dnBUIcKmxRkA2V7AJY2LS42QplfcohXeO4sd3MXII6ySXDzPx+30/LUu5coPfYdigLVyOAFX8+xOA4XdAQTzQ==
Received: from GVZP280MB161394.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:80c::19) by MM0P280MB0631.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:14::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sun, 13 Dec
 2026 12:28:07 +0000
Received: from GVZP280MB161394.SWEP280.PROD.OUTLOOK.COM
 ([fe80::8d40:a4c5:6a79:5b6]) by GVZP280MB161394.SWEP280.PROD.OUTLOOK.COM
 ([fe80::8d40:a4c5:6a79:5b6%3]) with mapi id 15.21.0615.013; Sun, 13 Dec 2026
 12:28:06 +0000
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
Thread-Index:
 AQHdfp9v1NYBF7P0JkGnB0vbhGeXcLdCROCAgANT5muAAAlwgIADLK/VgAAs7ICAEgFn8Q==
Date: Sun, 13 Dec 2026 12:28:06 +0000
Message-ID:
 <GVZP280MB1613943C42D4005D016C5A6FE2F9512@GVZP280MB161394.SWEP280.PROD.OUTLOOK.COM>
References: <20261127-wol-net-v1-0-769a2aff91df@tritechsolutions.se>
 <20261127-wol-net-v1-1-769a2aff91df@tritechsolutions.se>
 <8abecae4-8a6d-4608-bf97-45423d69541c@lunn.ch>
 <MM0SPR01MB62788E40E924E4B7BF92EFF76F94F2@MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM>
 <fc0234cd-f01b-4e9d-b25e-e496b95ced55@lunn.ch>
 <MM0SPR01MB627881224EA83DA8251516DA7F94D2@MM0SPR01MB62788.SWEP280.PROD.OUTLOOK.COM>
 <538ae920-2aa5-4b86-94f8-8b716ad59588@lunn.ch>
In-Reply-To: <538ae920-2aa5-4b86-94f8-8b716ad59588@lunn.ch>
Accept-Language: sv-SE, en-US
Content-Language: sv-SE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tritechsolutions.se;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: GVZP280MB161394:EE_|MM0P280MB0631:EE_
x-ms-office365-filtering-correlation-id: 8d9ce628-a1a5-4c16-9bd6-08df59148a8a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|56012099006|11063799006|4143699003|3023799007|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info:
 otQ6hHYUSk+dbYkIY1WPXn+jBtPMp4m/Y4JAZ699JibYgwWqj5PrGiviDavclroDTEoNkFq2q5uqY8E3DlooOg3tZ/fur6PR8Tik42pL3YsfbyPHf24F1Mo6WNvVt9FL7a53DEj5IwMy0hcJjNkvmU4o0TnP+Fi8ZoDwjBw+2p7cSammlheLSnzFvyY+7lFhdGusZ7+JSgMi25LfwTn7mNOMXaSTWD1rDv5nnJ+rjzllpso84BT3MBNlU9RzYim/ehXbiy2flvYHGZsMgSfMXu4znX69k4NHl8m7YqxcWPVnkMIu1aYYY7/mttW41JAxaC5YHm5ih6AV9My1xxRpFqTReVjwvdc0pBKNuRGpqeShWo/URLpDmA4tQN2vAb83+ynRs3u+DLukpgj6cucjf2oFUsAOpHL68UddnpcLRKuUjl65t7d3Ukw5v/I/Kp/tZ6aqeGgnkJGJMY3izKgzqvrGcHZg0xepeuPuIbtTK+zD83gVlvyzXceToKsGHbq4x4tnoYRrNwmMBcJKCyiWUIly58rFv4N2n2C/HkdRCnCbq/yVIVj9MBtf2yvWBxcGEulmS3A9bgoonXRUPgpL+ZyqyouuC781XuE8ImCOY2+3LURuKEdHdJX0KiuLS97g5Lq0i8kxegtQHjfoX3bucW2TDgcxZUAHYRIAds0SRXtf2Ip1oEh11KbWuYGeKXt9Tb8EkuCM0Nvz83X4MSQtmPlPEdt2wK3WPO9vRznt7T4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVZP280MB161394.SWEP280.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(56012099006)(11063799006)(4143699003)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?nmo5vr6uO+h+J94bxhYWhR8r2szfI7E9NXERJp58cDLRW3ZhDl9yQDRfAR?=
 =?iso-8859-1?Q?dA7+WfKQX0aHyq73hKYp+JlWp8p5aKeVyipOy30snBiaAWYQWEoAxP7ItY?=
 =?iso-8859-1?Q?0uQsjftCfzjmZ8gaKYKmtKI4D3G7B8FzyvL2zpp8404ThqfbVm3Y4eKyOV?=
 =?iso-8859-1?Q?u1QuztWJZNzekUWdAXP8l6Ls72kXTr9W0Ejx89d9QoLmRj1T0EW2wJIWkU?=
 =?iso-8859-1?Q?EXfQ+h6JZTjVzpQxn+yroSnsiQ3VmtfGePPUmw7H4LI2IcAqClhpRelyOe?=
 =?iso-8859-1?Q?rAc0WBWAm3j5OiySTfJ5w8h7/QsXBGl3d3o8YPacET5w1jUIWYXwXzOlcF?=
 =?iso-8859-1?Q?47/Mn1Fq3OuxXmdBU7VUQcyxKxTwfi8RvbJmOQIrfaubXfdsT0sP4mcOx3?=
 =?iso-8859-1?Q?zhMyeBLQ027qDald0vCFMN3SHhOR0JJCeQIMDWX34avVqLx3YFGnRSRe44?=
 =?iso-8859-1?Q?+0KY6VukHglcHhl/Qg4MipZfnwFqn1nDtDBi2pKduHBqR28LgyD34Dmb7y?=
 =?iso-8859-1?Q?6LhJJz6oBXlBV/EZvRfCyFMt0pHyreB8MvKdCmi8OC91WkjJuq1aI9oG62?=
 =?iso-8859-1?Q?KiV2Rr6fQLiILdhJmgGPji5tr4iRny1FrLKCVfsOe57fpOA27FYOhTlWi9?=
 =?iso-8859-1?Q?OaC7ffNf6gh0Nv/G2vGiAtOIhrV8FOBa3XsWU/Pmo3OiDoZM6pOrjwnsBl?=
 =?iso-8859-1?Q?dXagH1TJ0QypqPtz87ZFtaiMkEhOVAH6Aj9fHCn0scXhO4LldRADmSK7IU?=
 =?iso-8859-1?Q?xzXP/l7SkexUwS1OaAzIJPhj9v/ZXa/TU1pkzpxiTSvyp0kpnHfS7IvHBN?=
 =?iso-8859-1?Q?zIS7oSSDmiuEaB7t0jJYmPvsLytCGyDyj2MPNaOicrMCJdepoms7oAFNmu?=
 =?iso-8859-1?Q?Cp+X1rrKSYybpJiCqcxqQR8Ww/ZCD6Y9Sb9wxepnHaBceVshE6yGWVwyj7?=
 =?iso-8859-1?Q?84qvVIvneYzKiHaHRo5lEqbvSduKqy5YG2xeuw3GzcvmVO5X/w4DI+Ui/k?=
 =?iso-8859-1?Q?ZRbwXbMwgSAnJ3NuGZvGFv+8OxZ6EUWkW+/GBbXKmpPgpAkjf/XpkM8mxi?=
 =?iso-8859-1?Q?6LdM9qqdtEfiPEcon+z/e+tjcdRA6DkvgkZbsz1pgzyBDN49AVqleznvm0?=
 =?iso-8859-1?Q?FbhEiWnmgcTD/YPGTw2ecl3GLgvWaf4gvrEbXIBJUxN0nZmej6V47zXpsP?=
 =?iso-8859-1?Q?1pgbOHLcaCw5XEHuwAsbrI9nMwOHo6MuToxfepwb0clQ6y0hY1Dn5CPPEt?=
 =?iso-8859-1?Q?3lxLk5L5Ni/56C4ijy03HbFF8xuA0vr18kqM9TwAb8fP9EipI0O2Uf/p5/?=
 =?iso-8859-1?Q?sNd1J8wD2GjRXS+zX7VJkAI/UAOVVm3hBbb015VnxBlkw+MXfzZJQD7p2t?=
 =?iso-8859-1?Q?HEVIXXno0UmjvN54wfGGKS9bfuJw8pmjell/uhurq3o1NkYH0RCVRkUyg7?=
 =?iso-8859-1?Q?yrExYY0vDvfkYMjJoOLP+JmrR1On2WV0IraQbhHD44sXykABqKsFZhelp3?=
 =?iso-8859-1?Q?I+PpEIeYiZU0M6Z2QQdIw4PEqkcBSPDsZO+3gyGeVW0TDLN5To/8QhF5bU?=
 =?iso-8859-1?Q?/kQWH84rD8ey9pj8e4VYz9OW41OVgf1gYOfcOYqpSyCwrv1p9jUfmB9eFa?=
 =?iso-8859-1?Q?lJVquFPR1X4fWk92iE4VHC08oSbDpyZc+6qFnvS95HU7S5RP1x7ErGluWy?=
 =?iso-8859-1?Q?NLy5fY0JoGRC5/kGoOq83+9LgENivoptsnTHo08lmHr0earRPOeJdDv5sS?=
 =?iso-8859-1?Q?Snp6QmIFN1gPVFLm3+fdI8oKOe2wZDkjECWA/qZHVs28xOWlWg8qwmvWOe?=
 =?iso-8859-1?Q?XYK5ib/9NSXQaIjnOheZLEP1ZZopQbE=3D?=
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
X-MS-Exchange-CrossTenant-AuthSource: GVZP280MB161394.SWEP280.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d9ce628-a1a5-4c16-9bd6-08df59148a8a
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 12:28:06.7925
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 150427fe-46aa-4d8a-8b27-19fb6f0a7670
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pc5fiqLYeKf4cKD0ZhKvK5EBKcOY9izd8l5g88DAGdvtkU2mZ+EWl9EL0zqM348WZ5w7Z7haVBHwU0gp2rt0H4yuFh24c/8TCoV4lciR75uzHHVBGQyMkAObTLC/upSU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MM0P280MB0631

On Wed, Dec 02, 2026 at 02:29:11AM +0100, Andrew Lunn wrote:=0A=
> I try to avoid any dependencies on firmware.=0A=
=0A=
OK, dwmac-intel should set PHY2MAC_INTR_POL itself for EHL=0A=
boards. I will look into adding this together with the interrupt=0A=
controller in an RFC for net-next.=0A=
=0A=
I still think this fix is useful for the polled case:=0A=
=0A=
dp83867_set_wol() enables WOL_INT_EN in MICR, but INT/PWDN_N is=0A=
only an output when INT_OE is set, and config_init() only sets=0A=
INT_OE when the PHY has an interrupt. With a polled PHY the driver=0A=
enables an interrupt that can never leave the PHY. Is that not a=0A=
bug in the PHY driver, independent of the MAC?=0A=
=0A=
The MAC interrupt can also only be used where the board connects=0A=
the PHY INT pin to the MAC, and ACPI does not describe that, so I=0A=
think the irq_domain would need to be opt-in for known boards.=0A=
Other boards would stay polled.=0A=
=0A=
Patch 2/2 only changes the polled case as well, so neither patch=0A=
should conflict with a future the irq_domain. Would you consider=0A=
the two patches for net?=0A=
=0A=
Willie=0A=
