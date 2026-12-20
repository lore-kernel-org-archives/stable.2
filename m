Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.77.100
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797796409;
	b=s+6A6FYe1JXMDI5JzF+8HCB0hAFMHs7hgv3dk0m0fTaKCSH0+OPuUdDZGgNQsl9kB+Ln
	 uW8Es0YxKtMuX+h5jQyTNMuiR43cFchZgtSD60JOXCm0N64s8wV79KrGkECCc0dfpF3bu
	 qImoi8JOIOXqtCWpTML7UI/FHzANAvGFo9o5NbvWQQOEEmoyrFKI4spSRPEqcoXZEYxPB
	 7JoIabGMaZoiAgMJyhiuA3XJRPKrUs38fkomFMk38N//WRDH7n4aLnSWAhH3BH7Q4mWBa
	 2SyMg/1YDlKA29rADHHfZmBARJr3t4pLE2MTJcU9DgqBZ+tm6ohUTf0SgrKjJ+cFK9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796409;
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
	bh=u35RrAWRoHpoj83kQjr0tLDYt6XKtTUIfpEmKZogcac=;
	b=n+t9l4DUKu4ZRYPAtKTYEiZTN1BOWM29iaJiHWsAAOJfhI6B35hvmgldbhihVuGwheyt
	 UuYc9LL5iUA3ZQuegPlXkyCnLY8c8yZFBvdF6U/aIJNR+h6YI3lnaTg1Y7afaShqX6MFV
	 EsT3IfcJSCQmURFQW+PV6rkjc4XK35CG0EBJW51BTiBh/sWV5N8Pkg/3FI2MehXCogCS6
	 H8L4RD7H/Bg3E4yMaZ4MiR3r3/XtI4IXhucG7cZItuRT77MKEbQU/epLlV+A8mWkjnMfD
	 Cftj8UhMW1/eEUIXALAbB4DBDMENoFGgfTY6oomZVnZ/2/xSstczwhNBHmQmR7qCPjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tritechsolutions.se;
	spf=pass smtp.mailfrom=tritechsolutions.se;
	dkim=pass header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=JbGnxIzp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.77.100
Received: from MM0P280CU010.outbound.protection.outlook.com (mail-swedensouthazon11022100.outbound.protection.outlook.com [52.101.77.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1D4606A31A;
	Sun, 20 Dec 2026 19:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tritechsolutions.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tritechsolutions.se header.i=@tritechsolutions.se header.a=rsa-sha256 header.s=selector1 header.b=JbGnxIzp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WTGpalLEdOY9Ro4Pexslw1o7zqXlXdBToWZeaaq1U2+7pb0G90dh7kcSAdkEmip9TkwoRxGudDb9Vdrx0FPqZSzC1OrmkIGqCMvn3e4H0D8h5IAvUCGudA/YjLmxQVeMm6WC9r36u0IPnI7Sq6YNY7guFXUstBZO7BU7cYVR1ySkEm/YD/eodOY0ilrChb9wb4E1PlDLjO9n8m1sStoCe2DPAn7Z4kzypQAr+v6oP5kGPnSX03HD5KvVvTxJFifuoRuZYrXeaDj0RWKmy9VgGz/EdEbP922OnaGoGcN0JH8xlnxUg/UrWIo9NW5suQCqA4Vqqr9+83l95udCVRR6xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u35RrAWRoHpoj83kQjr0tLDYt6XKtTUIfpEmKZogcac=;
 b=KLQHlhzvawfMBY4HObGfybskPviLFUJKh0tDQgxcBjlyJaMshDG3xGHRlp+4sQAJ1YHJidhNufqZYCbKiYd84bZisxGSB7YvTzQ8k4SMKPR6ACCzbtV1WtCL8htsP5OkU95oyahKNv+kJLRHjiyEouicfK9qRIKlpYS9kurdOsC30ird5UiusHHqnAtcZQRfrIpLFh81bSHHShvevGr+BxrMYz0ULt+Hm1rYtxPaZBI+AY36NyAkosmT07BYRPMuyUIMmRq7hvdi3+hYgknA/neOUCrQYhDulmRvs+eZxbc0/KvsvnHq5y7EJNo5BQSWB3AXmeUzzbC2vGGR42IsCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=tritechsolutions.se; dmarc=pass action=none
 header.from=tritechsolutions.se; dkim=pass header.d=tritechsolutions.se;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tritechsolutions.se;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u35RrAWRoHpoj83kQjr0tLDYt6XKtTUIfpEmKZogcac=;
 b=JbGnxIzp4/vbs0DlfDvbu+JYc/lx35PyYZinpTBl7QreoO7/m7cM1lBkPt6P4IX1xBiCMvo8850Los6YrspS3/aIP+DuIz5fLDEkS6uNNQY94IyFaCtGauLseCHtLylVQVvzOw7D2nVHXJAnVe8tPDATJlzz0cIOft4gtjUQkLuCr9+/o+W26TNy2tkWALNRd34QNBSuDPFfMWfO5E1/LGONsulFBYzLBhEmwInEuUncdB+kv1r/WHIjZ8wEC63N0XipaKR9XJsA7KlcUeuZJeq3zqqOH0BIbUqnjj9AxKbDzQvTw/891SYlgbqvY0q+M1W1wckMSkPsT3dSyo+gXw==
Received: from MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:100::11) by MM0P280MB902031.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:100::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 19:53:26 +0000
Received: from MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM
 ([fe80::9df0:3cf6:fe7a:82e4]) by MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM
 ([fe80::9df0:3cf6:fe7a:82e4%6]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 19:53:26 +0000
From: "Wiholm Willie, Tritech Solutions AB"
	<willie.wiholm@tritechsolutions.se>
To: Andrew Lunn <andrew@lunn.ch>
CC: Heiner Kallweit <hkallweit1@gmail.com>, Russell King
	<linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Thomas Haemmerle <thomas.haemmerle@wolfvision.net>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH net v2 1/2] net: phy: dp83867: set INT_OE when enabling
 Wake-on-LAN
Thread-Topic: [PATCH net v2 1/2] net: phy: dp83867: set INT_OE when enabling
 Wake-on-LAN
Thread-Index: AQHdkJUTgI+0cnO170+LbRhhayR/KrdmGwyAgAA6M0Y=
Date: Sun, 20 Dec 2026 19:53:26 +0000
Message-ID:
 <MM0SPR01MB69836DCBD8C0062A05EA7BF76F95A2@MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM>
References: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>
 <20261220-wol-net-v2-1-d8cf66d9a264@tritechsolutions.se>
 <25273d39-ea97-4556-9d80-48ddc4d6db85@lunn.ch>
In-Reply-To: <25273d39-ea97-4556-9d80-48ddc4d6db85@lunn.ch>
Accept-Language: sv-SE, en-US
Content-Language: sv-SE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=tritechsolutions.se;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MM0SPR01MB69836:EE_|MM0P280MB902031:EE_
x-ms-office365-filtering-correlation-id: 2c111d5f-db99-4086-4627-08df5ed2e991
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261022075727099003|56012099006|5023799004|11063799006|4143699003;
x-microsoft-antispam-message-info:
 USvvy93QjXlQ2zfq37cRXNK3I46SfffNvku/8ejahvK2yv16r3D/fIJPfhyw16kLonWx+fSWWIh+8j5qd9jGWgzu09DvGarBlkNgpubkVwYMJH/T9o54+pnkxXUpulMMvjVVDSFUc5e3TC++S+J6VAt5tCvRXkgUwC2utrBxMTq1kxMSD7FtXId55BMkrK7Kqq2pfoppjMjDWS01O9MbbZ4PNBFBxS4gos2Yqfbnp6WR1j5Mquv2wES9mYSjPsydb+RWQ0h2i0WxPuOtAk4JnLEu8cI8H7p7YC64iM182nVTwRopl+Iii5Vi94La5vuN0jvGQegOyDwaiJQoRzGBiph0VawK0KIwtIx4m7Asl3/del/f/CeSFnZ7eNtMawEu89NZFuQVe4RplhGNBKQfz/JcR10OCAzslNd1hFwARlFq25hHZDLKhlBMu6u+HPSwfQCdGytBItZnpl1ntqf/P6pXsfwuCUvjoK3p3OG/bNzmh7/rggvzqHOfnuPUclG0tEwGdJj7v0RRlM55AuvA+xcQYu9jMxA7Y8xPYZvvi9NtzH3cWk6Ncv1MWSFyBMvxagsmtNBnm+3g35HKUDykwhRQILqngSMVO5Trzpw1fvlELoWXC9a1Bo5ArE6FJywKR3jNnkF+WyqkY5XvjPfG8h6UGkuNfugmH4cMsOO7kDSEu9AN/9FdI12Wiu5JAeL1b4Kmge39lLZjmiYfDIpGVSna4TiSj/mUZIlnceCXXZc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MM0SPR01MB69836.SWEP280.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022075727099003)(56012099006)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?SzmVtBeebSSqXOnuDVmIaeNChEhM0beCbhVrAVcHBVGWyG5gCAcBLeZ9iR?=
 =?iso-8859-1?Q?7mJnPu/lxwyiRRJPDy2FFLfNG8m2TSW5LC2JP08n8VAlEb59Dflk4RAQca?=
 =?iso-8859-1?Q?yLJqdJIMOx5/mZQNTEKUcktaxKVXBxbrQcRtkNlGREuwit94p75GUqXm8j?=
 =?iso-8859-1?Q?96oMSissGT1e4tmAQ1cYa4JwBfPZoSm6PckwLyXK9V8416unw0VVhX2Cv1?=
 =?iso-8859-1?Q?W6B7X30Vqt9vNID0aNbmi/llbt/KaoNGK4bplaYkhBELux9OkohG4UbJus?=
 =?iso-8859-1?Q?sEpdQBW+xuh27thoHxYopyl2pr9EVwOMmSVUqRUmAVyXIIr+H7z+pyUX9y?=
 =?iso-8859-1?Q?pbRekR2MYb4lc8Iad6UvXK+ur3RZSAfPrpI08+DPAt/2p1EGl4VMurBIcS?=
 =?iso-8859-1?Q?rG42DeMLNYd0f4aU49QEfn/S/IbmOo2+m/iBO1vk7c2lhePq7uqCF9J84K?=
 =?iso-8859-1?Q?v1gIEE4dWX/tSi6BJFJYzqr9qf0MHQIObQ7AGWZMGbV/J7WLRSoUo6KO/p?=
 =?iso-8859-1?Q?l6qYqbISuMOfP1U/Y4KqiZDxrYb9UcNPrUa2sPKOzmeuxVMvcJ2LyzRVZN?=
 =?iso-8859-1?Q?YDT2P9rkVDwx2xo/jNm0k2TNDioqicYCbiBvDn+HXq91z1vTsxodEVCK/c?=
 =?iso-8859-1?Q?bxbpLRO4YvseNKqRJ/fTseUduFwVW9f4+HgfNpuUOoBQtW+RWJhySOQ6pF?=
 =?iso-8859-1?Q?gNak5Lnzfr+5u7baRcGqqqGs3JY0NFGkbfSCrfEm/QiknYxgEFxwziEQNj?=
 =?iso-8859-1?Q?9t38zo33V5bbLru4pEUQdLB4of/V4hLN/WZ4RtvuS8yI4e6nVLG+1iAQeb?=
 =?iso-8859-1?Q?lTVFs5czXr88SsNgkrs3qY9TAlQGESKswd7xRKR0e0A6EOp1c15dKSJKcE?=
 =?iso-8859-1?Q?4aDcQ6ERajq2t8fufkkgi1ARi/MMxv0eSgjG2MkPaID9x/kq+oj6uk/LEU?=
 =?iso-8859-1?Q?1Ru7uGM/ltQVt7Pki/Z77KC4IMTOuTlHj9axZV6xVjK2ty0AeVXeg/YFFO?=
 =?iso-8859-1?Q?syBm9Rsr7qANhhjc3IoDTZ6nGBG7w5t+/dBh8N8V6IlYppS0gHYknZz80j?=
 =?iso-8859-1?Q?PGptHFMbMICCa3+UWDloZe9fGK+3oWOqw0nc/JDDgPlqKB1rBmkWdDIS1k?=
 =?iso-8859-1?Q?BM2i0dqpZCnXpFZJPnRpJPwL0SzcYKy8rYSiwyKQGg+FLmkwAc7FlC6l/8?=
 =?iso-8859-1?Q?It9GfkaWLY2R4CwMK9cnJpeP/yGIIhGwb2vfWOYbZT/5Ec9wfnxDce3rqz?=
 =?iso-8859-1?Q?EnbLodHtok9t3Hpk47LQph9BizqlvPK6EL2odlH8d/uWGR+WAVobNdffMT?=
 =?iso-8859-1?Q?GwhWR5fJXftawz07gvjCcHxZtyhJK0GADLQskfU1+JGV53DZQq7UCRb6vd?=
 =?iso-8859-1?Q?jg4FNxhUpzDQ3BHHyTME4M+blPGO3IMcZTXIO+At8ERhdsnTzONKi9mBLK?=
 =?iso-8859-1?Q?+PGrw1LjJHAwbkAdb9+bxGG7P430GtCbif5reG5vVxKCBPr2cUig4ndfCa?=
 =?iso-8859-1?Q?mvJnXiJQ5PH6Y6vIjAM0ydovwDQ42Wa2xB8QXw7L38UuoQ8NYyVc6X9+rX?=
 =?iso-8859-1?Q?KwafRsd/iPb1t81JUvZnATXZVMLlo59uPYMESBao+sAglyG8+fywl6wQBY?=
 =?iso-8859-1?Q?b42cnNGHowpvmxE0ZsjddwoB9igZNcQ2S5nXnky/z20skFk6Jsn+dxOjdt?=
 =?iso-8859-1?Q?l8vKoxmCvkyl0cuzar5AZUIDUs95GgycEisFFYGQTuvAguf6o6CWQApqjj?=
 =?iso-8859-1?Q?sA55IC/pzV2wtPXV3HTJbkqvZXSeu+jiDl8TIt9MgMmbHsyxYPbDpQ1bPz?=
 =?iso-8859-1?Q?M0DpfosUzDNC5ojT0VWsC+M80/yR0gs=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c111d5f-db99-4086-4627-08df5ed2e991
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 19:53:26.3999
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 150427fe-46aa-4d8a-8b27-19fb6f0a7670
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: h6vNuLP5fJP9gkSIP8800WwjM2GskblA/9kXLzNgMLB6QjjMObCmjMaSquFGNxsmmlNYY7PPhbTZQq63Usu82/qANtPpW0bC3lcnFnKAfmq/kCF9YIwNk0FazQxp7O2k
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MM0P280MB902031

On Sun, Dec 20, 2026 at 05:21:03PM +0100, Andrew Lunn wrote:=0A=
> Does the firmware have any ACPI properties which indicates this PHY is=0A=
> capable of waking the system?=0A=
=0A=
No. I checked the DSDT and all SSDTs, the PHY is not described at all.=0A=
Only the PCI function of the MAC has a _PRW. So the "wakeup-source"=0A=
check from the realtek driver would not work here, and nothing says that=0A=
the PHY INT pin is wired to the MAC.=0A=
=0A=
One idea would be to match the board with DMI in dwmac-intel, like it =0A=
already does for a few boards, and only then register the PHY interrupt,=0A=
set its polarity and call device_set_wakeup_capable() on the PHY, as you=0A=
suggested. dp83867 can then check device_can_wakeup() in get_wol()=0A=
and set_wol().=0A=
=0A=
Does that sound OK to you?=0A=
=0A=
Willie=0A=
