Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797149963;
	b=keHcxyP2yw+p2X6eMfxkum3Y13LUDG6wbouvZpVnZoFKgVMh0ed3bAds7+KEBQTFWqQ8
	 gbwYbef2P7dDNAbMor8+vaMJ7tZ1JLcweUE6KBKXREyp7gCMK0bhCOvhTmWCH6OxzqKrM
	 p/QV5F0nqnKYsQcHJYl8DxZfDpMq3UZGJ8HeQQhS+TkIO/9/VeYLFe5xi6tXfSZBauGUV
	 MEuF5X/6naZXoAI3Ze/9pnbq+3VrZ7arumH+1yRwATC54O1KudXdYpkl4p8mQE1TNdeb5
	 T/qsct/4wdRGSxbunoehcsaL19Xf8WIoijqdWSQORgMUVBYBic4PKazI1gdbnQEqDLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149963;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=DymtA0A0uf2zVKSwTujj3kOlJ71MUhMfEhLuumScwBQ=;
	b=3WT16nPnZoDVTj8BF4UZChAbRXPdc8pmsXxxjxwf+hEZF/v0adEKOrd4dPXz2ujvEOvw
	 yBhPEFYLDAwW+ciDhJC98http87HsqTQccZEINkQtQQCvmHPCN/C3kP07kQETGSW2x+rR
	 bcC5wUV5sxWCRzCpKWJdI7GpvtxbpG15yuLxDXBXzhqRoq21i5aVqWB1wCMMJZMCJuhEd
	 tsxmKaICp0iWmYz+8f17ECAFi4clGPqZI+xKLZRoTEua0rd4T5BiNnYMxwrX5xS//Tj8N
	 Dw8e/ert4Ltt9MSRoW4+3UGsTFcGrF41Oue/Z3yxZPbRhQmnvjww2HMKclU1vmvouig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="fIxHc/K/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.228.62
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazon11010062.outbound.protection.outlook.com [52.101.228.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0FA606A31D;
	Sun, 13 Dec 2026 08:19:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=fIxHc/K/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QPLmvk/ROASyGvN6rNL9EGGMdnQPoshGJrMbZ8VWYCeaBXvBn+VKtAi/MGJvHdKJN64Mzp7WyGgghJ6GN2JPkuQVeSV51GXAxCE5zWzcTMcrwv/ydYDUfJn+IH39Bx7MvIVv7xwUZxVluqPM1+FONMBnqHETMxzoTPWOSa7VX5J/H+7LE50OmYRcUAMBT0WXCt/ms0wTtTyGOblWQCguVNYIccWdqeVpFXvHysppYGfFFD8HZIAyXKxipmwp222Xgr8TkI52fhxmEWYzor5cj34D3oOhi/kgWHztR0VvM7Dcd7lpA9SfQUTnpId8lYZvvq7sxv2dZoPh5iX8pi84Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DymtA0A0uf2zVKSwTujj3kOlJ71MUhMfEhLuumScwBQ=;
 b=LS8E7m/2SE6If+0moJ8UDPfOcrxdE8jydnyabHggkyM3GgqRC5QGNvRTYajF6lRlP5uweiTjYtjS7SgS5d9Am5onOd6GGEu1W4xHHaHUs+RshqA/omhaGo0I1km9KRSJnWqkTYRbnm8ELkYDlt29e/33G5WOgAGsMw25p/GbDDvd+mGBUVXq1SoBSzjnLIEr6IcE1D5c7GgUl9wgC0shSPvExq/xcFATsunNLzOMj4+QYstIMQvsjKPAYB2C0Z0ZEGjT6jrB/Ia0EFVlKksfeoBl03uVwsy4RcP85N3fc+c/98Q24zAZHHSxfOa0aH/5B8EpPwRXyyYxAOpN22LRUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DymtA0A0uf2zVKSwTujj3kOlJ71MUhMfEhLuumScwBQ=;
 b=fIxHc/K/0ojyeOjyYIw5oZto/pzZO1erIWphr/X6tAfaE/yTerjb5d6AwY9LfCmaz0DK6PjD6obORoPcZnHVYmlRokHB9CHm93dJPHKmSXxHZDG2fJ/J2KXP/butjo6+hT9Z2WlSq9oyOwPJeIdIYG964ch3vUSqFcJHH+Yvdd4=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS7PR01MB11612.jpnprd01.prod.outlook.com (2603:1096:604:247::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 08:19:19 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 08:19:11 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Xinyu Wang <xywang2018@pku.edu.cn>, jacopo <jacopo@jmondi.org>, Mauro
 Carvalho Chehab <mchehab@kernel.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "linux-renesas-soc@vger.kernel.org"
	<linux-renesas-soc@vger.kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, "yuanfuxie@stu.pku.edu.cn"
	<yuanfuxie@stu.pku.edu.cn>
Subject: RE: [PATCH] media: renesas-ceu: free the IRQ before the video device
 release
Thread-Topic: [PATCH] media: renesas-ceu: free the IRQ before the video device
 release
Thread-Index: AQHdijpyaeeIWMDyN0aVM1yc8Vd8dLdaoE+w
Date: Sun, 13 Dec 2026 08:19:10 +0000
Message-ID:
 <TYYPR01MB66033E6DBCE32AFF3D3E2FAC86512@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <18f9bbe.412b6.1a26a61070d.Coremail.xywang2018@pku.edu.cn>
In-Reply-To: <18f9bbe.412b6.1a26a61070d.Coremail.xywang2018@pku.edu.cn>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS7PR01MB11612:EE_
x-ms-office365-filtering-correlation-id: da070c0a-6c40-48f7-597f-08df58f1c419
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|22082099003|18002099003|38070700021|261026121527099003|10067099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 6NpYdGYiCeoyyZVqI8bOUgsaNLkzhsui7IbsNtaHDLQET5oWBfJ3ELsubnpuoFdHMmTq1mk4NuVY9ue005eB7bd9eWo7qn8vymMdlKXlk7qIO6wGx1wlPETG4fGUJMWJI4F+5OW/0K0VFgPOreI48zh00AtBFMW1CEcPtE/ClWwmZY8Gkz141cQ1GMviGTuOYDHP4WhYXl19D52DkT8ljoulXkrnwknwGBrOPWU1SgWO3LADoO8ImxEQOyVYg1aZTz6zZ60WIf0tyCuRyb/j4gQUK99EGNo4ymwM17IgdJEWXDN4kHm3SGGsO2nnVPJ2z3DLro6hBWjYvfxwJOvil1vkTAw0dKEq8s87PJNklSH11p5JoAvMkv4Af+loJpVKZyjGPvJKfQCW23wESUq6Rl+kVkaSiYqYmJbHsJM1f7/ICYVktq2AJksZRacKrxPWrMKgjpDOs6pavRZPg34kUkXPdgllti8wKHFT/fI5MNSFJrBZ9RXLjcqEr358xOdKofPpHOq2S8cV+02geF0ikpEb43s6JoNxO0Ufzi22EnyZxaec2sHr18xK/vtHhQpXq42oWCv3DOJZRhlX5+soY1gtg90ACI16cqUBWEAV22E8lZTksrmgcHoCsOiPIsDfCdrdGQVH9mTh3Dhs4+o4n55kCKSzNmoSEeHMSz8OFK+tA4R5bOCbqQ3vUX3tS0Qg3mEwvSUGpRs/Ce17B+seT9zWd7TsruwPrW6zMTHL36I=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(22082099003)(18002099003)(38070700021)(261026121527099003)(10067099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bVpwOG0rcHJEYzIzU3NVd0dyd3BNYTBTc3FtcmZoem85akpHRUJyMUo5MCts?=
 =?utf-8?B?VlpTQ2FOWEVIdGhrOHpLdkZTMWM4NEs2dmluU2xGWmZrZVZWR2hHNXJPWXg5?=
 =?utf-8?B?VXkyZVA2UFk1Ni9Kckg1amdOSTJnbFBoTE1sZEF0bDN6OTNNMmpQSk42TWpo?=
 =?utf-8?B?Qm9vakZmTFN1VXdsb015dWNEQ3ZZVWhhUHlyMTBMSG1tSzlUbUxkU3AreXEy?=
 =?utf-8?B?ZC94eHdGSi9VcUtDNWpzNitlWEVKQ3RKVWhTQ1BiY0tjaXVBT0M2L00zQUYy?=
 =?utf-8?B?VERxTE9HYm1qVlY1Vm91dW5aQzhwTStDeVdKWkdjbHVnUiszdnFORDNWK2kv?=
 =?utf-8?B?S21NTC9DdnNRSFZJVmlqSVlOb1NRcUJBOWthUW1DdmdrY2lsdURyVVIzTHpz?=
 =?utf-8?B?RkVXUDlxdUZaSmVPbUdMKzhROTJRcC9KQmowU1dsUWZFMFRpaHZzcm10Unpi?=
 =?utf-8?B?dG41RUIxVUNkMEhWR2NWVndoSjB6OFZiYThKT1VVK0VncXNzN0s3am4xK1pt?=
 =?utf-8?B?bkJyZCtMVklTVlgrRVpoR3hhS1hicUVhcnZOL0tQbkF2akRaY25wZ3VQejR4?=
 =?utf-8?B?NVlFVWQyNWdTaTVwNjZVWTJkTUN2ck1rMnRualQxZ2Q1SE9Zd2UzK3BHcCtU?=
 =?utf-8?B?TGpnaG84L09xUGEwS29lSDFhMFE4QUlXZFd2QWd3YSt3Uzd5WWtSUHVPK1U4?=
 =?utf-8?B?TkhxZGVkSUxvUVZvb1NMUkdkVXp0WGpDZThaTmdJQWh1M0x5R3JPWGtPbVR4?=
 =?utf-8?B?dHJLc1Azd2V3YS9relhSL3BJOXgzb3hDKys1STZmQWxrc3VXbTM3OENZdkRh?=
 =?utf-8?B?bk5VVmozSmt2ZHR4WW11Q0FVcG05VTVxL1E4VWRFK2FZODJLNWZpNm5BUys0?=
 =?utf-8?B?dExDMEhPWVpubHp2WmZnMDhpektqSURFd0k3YkxhMXhXQWNYN2M5YnRBckpH?=
 =?utf-8?B?UDYyMGdIdW1ITy9ZZVk0aTVXQ0RMN2hoZkVPY1MvZ0FZVXI3SEhWcWp4Mmhq?=
 =?utf-8?B?bVpDT3AvbTBqYTNITjRWVDdlcDdMcXlBd1QvMitHVEhKc3VrMHc3S2p2OExI?=
 =?utf-8?B?eSt5eXV0ZkxnR1RNZzFpZVVOMEFJaGRSZjRtOE5oRG84ZFBYa01ES3J2anpL?=
 =?utf-8?B?Q01hU0JLV3pPSmJRS2Z1K0RYSThSdWRsa1pSYzVWaThPVnQ5dFFXLzZVcXFo?=
 =?utf-8?B?R3VtTzhFMTBUS203bXRuL1JBNWxIeXpDbU0yOS8wNWZUNVFRR3VCT0N3TDZY?=
 =?utf-8?B?dDVvMEc5ODVKbDJvUzh2anNhSjM0RzlnMWhqUVBXTXk3a0RBNlU1OHRDeUho?=
 =?utf-8?B?YlpoV3ZFcXZKVDVjb3RiRkFwRUplU0prL3FiSGt5OFo3MlNzMXRqa2JGNWdl?=
 =?utf-8?B?bVlYRnBTWC9FUkNpQVk0VEFhdWh6TjgxZlVJWjA0STZJN1lhRmZRRUtXMTVM?=
 =?utf-8?B?TmMwOGowSDJCQzZaSXB0Vzltc3FrZFBwSDNUMG5UV0ZtNXlKdmZ3Ykdqd3hq?=
 =?utf-8?B?bmNXZitxTm4yamI4bVFmT2lyS2cxelo1aHZCQmpyWEczdjVjb202WEpDVnJP?=
 =?utf-8?B?SlhNVzZqMllmTjRtaEk4YmUyNGV2L0VFQk01eUJaaFJqNk9sV1RYQzBoNEJE?=
 =?utf-8?B?NDlCRVYyMzJuQzV6UGROY3RGc3A0b2NtTTZPenk3djRLZnpoVkVpY2Q3eHpS?=
 =?utf-8?B?ejdxdVdOcEQzMXhqcmFPdTJodkxiSDNkSnlNL2FuVjZ5ek5qUTdKdW5ZaCsv?=
 =?utf-8?B?cDEyQ0luTkMvSE0xZTNPZFkrMFcwSlVGSFdNSTNxdEZGRUx0KzRyZlltZXJw?=
 =?utf-8?B?a1cvL2FjendBcGpWNkxvVHFXTmtQNyt5MGFHeGt5dWZRdDdOUTl1TTdSYXFE?=
 =?utf-8?B?YzJwQ1M0NG42UXFRVjY4ZE5Wbmw2eGYrZ2dGbDNOY3BjbG9DM2NyeVRTeGoz?=
 =?utf-8?B?ZVJIczNBM2tuaHlKZ3BiM21ubFBmRmxld0lYbmhyMWZCRXlVYU1mY0Q1L2c2?=
 =?utf-8?B?ZnVXTUd3cktqQklwMXB6YThrM09MdUpLaldXVFVJYzJtSHVSdldRWjlqSU9B?=
 =?utf-8?B?UFFYdnd5R2VtU1pkZXVmUnBxWVNKT0RQTUlMQkFmTXJDa1RHQlY0RmY5SEtw?=
 =?utf-8?B?ODRqMXowUzR4amgwekVDa09VK0oyUWFQeHFhZTdLWDhiWXVEaCt2VXQ5SmZU?=
 =?utf-8?B?eGlKOVNCS2s5TGpYSDB4ZHc5TEZxbjEvMGVwVXpMcVNrb0xPT1p5RlVWUHdh?=
 =?utf-8?B?aStONzR2V204a3lXU2F5cGhiVFNMV2I4cDQwRWgyODhoVXgwK0dwT0pKMEJo?=
 =?utf-8?B?KzVIWG9lOFE3NlBWQ21oVmtxUmd0anBTcDQyVmJuY0xodnBJSDdkQT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: da070c0a-6c40-48f7-597f-08df58f1c419
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 08:19:10.9741
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TG8xSoiGQnq4cTqlfBciAnGOlOxe6HNoTlJDBfJznitiwlCCsp4FtbsNFGKCPpleHNLx7uJBYgmVUXLRSxdqjj1IHnom8BjXyl83ap74v6E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11612

SGkgWGlueXUgV2FuZywNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBY
aW55dSBXYW5nIDx4eXdhbmcyMDE4QHBrdS5lZHUuY24+DQo+IFNlbnQ6IDEyIERlY2VtYmVyIDIw
MjYgMTM6MTENCj4gU3ViamVjdDogW1BBVENIXSBtZWRpYTogcmVuZXNhcy1jZXU6IGZyZWUgdGhl
IElSUSBiZWZvcmUgdGhlIHZpZGVvIGRldmljZSByZWxlYXNlDQo+IA0KPiBbWW91IGRvbid0IG9m
dGVuIGdldCBlbWFpbCBmcm9tIHh5d2FuZzIwMThAcGt1LmVkdS5jbi4gTGVhcm4gd2h5IHRoaXMg
aXMgaW1wb3J0YW50IGF0DQo+IGh0dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlm
aWNhdGlvbiBdDQo+IA0KPiBjZXVfcmVtb3ZlKCkgY2FsbHMgdmlkZW9fdW5yZWdpc3Rlcl9kZXZp
Y2UoKSB3aGlsZSB0aGUgaW50ZXJydXB0IHJlcXVlc3RlZCBieSBkZXZtX3JlcXVlc3RfaXJxKCkN
Cj4gaW4gY2V1X3Byb2JlKCkgaXMgc3RpbGwgaW5zdGFsbGVkLiAgV2hlbiB0aGUgdmlkZW8gZGV2
aWNlIGlzIG5vdCBoZWxkIG9wZW4sDQo+IHZpZGVvX3VucmVnaXN0ZXJfZGV2aWNlKCkgZHJvcHMg
dGhlIGxhc3QgcmVmZXJlbmNlIGFuZCBjYWxscyBjZXVfdmRldl9yZWxlYXNlKCksIHdoaWNoIGZy
ZWVzIHRoZQ0KPiBjZXVfZGV2aWNlLiAgVGhlIGRldnJlcyBhY3Rpb24gdGhhdCBmcmVlcyB0aGUg
aW50ZXJydXB0IHJ1bnMgb25seSBhZnRlciByZW1vdmUoKSByZXR1cm5zLCBzbyBhbg0KPiBpbnRl
cnJ1cHQgYXJyaXZpbmcgaW4gdGhhdCB3aW5kb3cgZW50ZXJzIGNldV9pcnEoKSB3aXRoIGEgZnJl
ZWQgY2V1X2RldmljZTsgdGhlIGhhbmRsZXIgcmVhZHMNCj4gY2V1ZGV2LT5iYXNlIGFuZCB0YWtl
cyBjZXVkZXYtPmxvY2suDQo+IA0KPiBLQVNBTiByZXBvcnRzIGEgc2xhYi11c2UtYWZ0ZXItZnJl
ZSBpbiBjZXVfaXJxKCkgd2hlbiB0aGUgQ0VVIGludGVycnVwdCBpcyByYWlzZWQgYWZ0ZXIgdGhl
IHZpZGVvDQo+IGRldmljZSBoYXMgYmVlbiByZWxlYXNlZC4gIFRoZSBvYmplY3QgaXMgYWxsb2Nh
dGVkIGluIGNldV9wcm9iZSgpLCBhbmQgdGhlIGZyZWUgc3RhY2sgZ29lcw0KPiB0aHJvdWdoIHRo
ZSB2aWRlbyBkZXZpY2UgcmVsZWFzZSBwYXRoIHRoYXQgY2FsbHMgY2V1X3ZkZXZfcmVsZWFzZSgp
Og0KDQpJcyBpdCBhIHJlYWwgc2NlbmFyaW8uIEFmdGVyIHZpZGVvIGRldmljZSBpcyByZWxlYXNl
ZCwgdGhlcmUgaXMgbm8gd3JpdGVzIHRvDQpTb2MgcmVnaXN0ZXJzLCBzbyB3aG8gY2FuIHRyaWdn
ZXIgdGhlIGludGVycnVwdC4NCg0KQ2FuIHlvdSBwbGVhc2UgdGVzdCB0aGlzIHNjZW5hcmlvIG9u
IGEgcmVhbCBwbGF0Zm9ybSBhbmQgc2hhcmUgdGhlIGxvZ3M/DQoNCkNoZWVycywNCkJpanUNCg0K
PiANCj4gICBCVUc6IEtBU0FOOiBzbGFiLXVzZS1hZnRlci1mcmVlIGluIGNldV9pcnErMHg0NDAv
MHg0ZjAgW3JlbmVzYXNfY2V1XQ0KPiAgIFJlYWQgb2Ygc2l6ZSA4IGF0IGFkZHIgZmZmZjg4ODAw
OTBmNGJiMCBieSB0YXNrIHByL3R0eVMwLzM0DQo+ICAgQ2FsbCBUcmFjZToNCj4gICAgPElSUT4N
Cj4gICAgY2V1X2lycSsweDQ0MC8weDRmMCBbcmVuZXNhc19jZXVdDQo+ICAgIF9faGFuZGxlX2ly
cV9ldmVudF9wZXJjcHUrMHgxMzMvMHg1NzANCj4gICAgaGFuZGxlX2lycV9ldmVudCsweGE0LzB4
MWIwDQo+ICAgIGhhbmRsZV9zaW1wbGVfaXJxKzB4MWM2LzB4MjQwDQo+ICAgIGhhbmRsZV9pcnFf
ZGVzYysweDlkLzB4ZDANCj4gICAgdmlycV9mbisweDFlLzB4NTAgW2NldV9zdHViXQ0KPiAgICBf
X2hydGltZXJfcnVuX3F1ZXVlcysweDJjNC8weDZhMA0KPiAgICBocnRpbWVyX2ludGVycnVwdCsw
eDM3OS8weDk4MA0KPiAgIEFsbG9jYXRlZCBieSB0YXNrIDg0Og0KPiAgICBjZXVfcHJvYmUrMHg0
ZS8weDk5MCBbcmVuZXNhc19jZXVdDQo+ICAgRnJlZWQgYnkgdGFzayA3MToNCj4gICAga2ZyZWUr
MHgyZDkvMHg1MDANCj4gICAgZGV2aWNlX3JlbGVhc2UrMHhjOC8weDI0MA0KPiAgICBrb2JqZWN0
X3B1dCsweDE0ZC8weDI4MA0KPiAgICBkZXZpY2VfcmVsZWFzZV9kcml2ZXJfaW50ZXJuYWwrMHgz
MzQvMHg1MzANCj4gICAgdW5iaW5kX3N0b3JlKzB4ZDEvMHhmMA0KPiANCj4gRnJlZSB0aGUgaW50
ZXJydXB0IGV4cGxpY2l0bHkgYmVmb3JlIHRoZSB2aWRlbyBkZXZpY2UgaXMgdW5yZWdpc3RlcmVk
LCBzbyB0aGUgaGFuZGxlciBjYW4gbm8NCj4gbG9uZ2VyIHJ1biBvbmNlIHRoZSBjZXVfZGV2aWNl
IGlzIGZyZWVkLiAgVGhlIGRldnJlcyBlbnRyeSBpcyByZW1vdmVkIGJ5IGRldm1fZnJlZV9pcnEo
KSwgYW5kIHRoZQ0KPiBsYXRlciBkZXZyZXNfcmVsZWFzZV9hbGwoKSBkb2VzIG5vdCBmcmVlIGl0
IGEgc2Vjb25kIHRpbWUuDQo+IA0KPiBGaXhlczogMzJlNWE3MGRjOGY0ICgibWVkaWE6IHBsYXRm
b3JtOiBBZGQgUmVuZXNhcyBDRVUgZHJpdmVyIikNCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmcNCj4gUmVwb3J0ZWQtYnk6IFl1YW5mdSBYaWUgPHl1YW5mdXhpZUBzdHUucGt1LmVkdS5jbj4N
Cj4gU2lnbmVkLW9mZi1ieTogWGlueXUgV2FuZyA8eHl3YW5nMjAxOEBzdHUucGt1LmVkdS5jbj4N
Cj4gLS0tDQo+ICBkcml2ZXJzL21lZGlhL3BsYXRmb3JtL3JlbmVzYXMvcmVuZXNhcy1jZXUuYyB8
ICAgIDUgKysrKysNCj4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykNCj4gDQo+IFRl
c3RlZCBvbiB2Ny40LXJjNiB3aXRoIENPTkZJR19LQVNBTj15LCBDT05GSUdfREVCVUdfT0JKRUNU
Uz15IGFuZCBDT05GSUdfREVCVUdfU0hJUlE9eSBpbiBRRU1VLg0KPiBBIHRlc3QgbW9kdWxlIHJl
Z2lzdGVycyBhIHBsYXRmb3JtIGRldmljZSBmb3IgcmVuZXNhcy1jZXUgd2l0aCBhIDQgS2lCIE1N
SU8gd2luZG93IGFuZCBhIHZpcnR1YWwNCj4gaW50ZXJydXB0LCBwbHVzIGFuIGkyYyBzZW5zb3Ig
c28gdGhhdCB0aGUgYXN5bmMgbm90aWZpZXIgY29tcGxldGVzIGFuZCAvZGV2L3ZpZGVvMCBhcHBl
YXJzLg0KPiBBIGtyZXRwcm9iZSB3aWRlbnMgdGhlIHdpbmRvdyBhZnRlciB2aWRlb191bnJlZ2lz
dGVyX2RldmljZSgpLiAgV2l0aG91dCB0aGlzIHBhdGNoIHRoZSBLQVNBTg0KPiByZXBvcnQgYWJv
dmUgYXBwZWFycyBpbiAzIG9mIDMgcnVuczsgd2l0aCBpdCBhcHBsaWVkIHRoZSBzYW1lIHRyaWdn
ZXIgcHJvZHVjZXMgbm8gcmVwb3J0ICgxIHJ1bikuDQo+IFRoZSBkcml2ZXIgaXRzZWxmIGlzIHVu
bW9kaWZpZWQuICBUaGUgdGVzdCBtb2R1bGUgYW5kIHRoZSByZXByb2R1Y2VyIGNhbiBiZSBwcm92
aWRlZCBwcml2YXRlbHkuDQo+IEJ1aWxkIGFuZCBjaGVja3BhdGNoLnBsIC0tc3RyaWN0IGFyZSBj
bGVhbi4NCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lZGlhL3BsYXRmb3JtL3JlbmVzYXMv
cmVuZXNhcy1jZXUuYw0KPiBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcmVuZXNhcy9yZW5lc2Fz
LWNldS5jDQo+IC0tLSBhL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcmVuZXNhcy9yZW5lc2FzLWNl
dS5jDQo+ICsrKyBiL2RyaXZlcnMvbWVkaWEvcGxhdGZvcm0vcmVuZXNhcy9yZW5lc2FzLWNldS5j
DQo+IEBAIC0xNjk2LDggKzE2OTYsMTIgQEAgc3RhdGljIHZvaWQgY2V1X3JlbW92ZShzdHJ1Y3Qg
cGxhdGZvcm1fZGV2aWNlICpwZGV2KSAgew0KPiAgICAgICAgIHN0cnVjdCBjZXVfZGV2aWNlICpj
ZXVkZXYgPSBwbGF0Zm9ybV9nZXRfZHJ2ZGF0YShwZGV2KTsNCj4gKyAgICAgICBpbnQgaXJxID0g
cGxhdGZvcm1fZ2V0X2lycShwZGV2LCAwKTsNCj4gDQo+ICAgICAgICAgcG1fcnVudGltZV9kaXNh
YmxlKGNldWRldi0+ZGV2KTsNCj4gDQo+ICsgICAgICAgaWYgKGlycSA+IDApDQo+ICsgICAgICAg
ICAgICAgICBkZXZtX2ZyZWVfaXJxKGNldWRldi0+ZGV2LCBpcnEsIGNldWRldik7DQo+ICsNCj4g
ICAgICAgICB2NGwyX2FzeW5jX25mX3VucmVnaXN0ZXIoJmNldWRldi0+bm90aWZpZXIpOw0KPiAN
Cj4gICAgICAgICB2NGwyX2FzeW5jX25mX2NsZWFudXAoJmNldWRldi0+bm90aWZpZXIpOw0KDQo=
