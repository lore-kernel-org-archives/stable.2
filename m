Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.101
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796427197;
	b=PNYu8wTnkOQCxGEPZd0JNxXCgIWE7pk+10SsdH1XQCao2eW1EYCSVadhNIWMPanO2T59
	 hi1x0HoEsREc8CL6sWiIRK4ixmouY4Ihify/vl8+nQGbc5ByqGr0jM57NJOtajbbdv3xj
	 Rcmimz6Gf73aXF+KMYAXDIn+c1vey2yxBTkYgGfS5icCcWjcl/toPK+1GjCLYOaNBLc9z
	 Ux3xQ/f7Gz3YEYxieL45rGupmSUCVl+gc6oYJ6xI6H5cPvdwSw1JKbwhADSpEYSQQopYv
	 7cTjBxXEoXPDs4NRtQugqp8pBhUw1rowIKHkdoobBz1gLjqgCfRjiLSvX57iJgpe16A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427197;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qCf3ctJY461ARVkXZKtMKrHZK9KKkxaDJ2LeriY/FiM=;
	b=SxT3LUyZ8ST6jN2LZM5Z43/yYab4o//srUdSczbhrjZMdyZlsVfu6/8XEoqtHKYw9/zF
	 vcQ6iJxk6LfY3dqCWg9BX3MSrUpSprZfY7gsS7z+QAkdL4xFzD2pQNKa2cqLldZqHHGSo
	 M1y/trB96cazC3InRTQ1+rs38C/XneVhy2pgMoQptFxKnUSyYM3Fg+oZGSv0vC6CLgacK
	 5D3CD15ZZCk4YN8boiMMDPA+iQJBzo0/VSQ4xnalMSoLqxFgNHrJLGhPxm/BJ/twiXxCZ
	 1tG0I2tdIvbyPgvev/3dGHzrkXgwZxQCIelczOWtNC97Y993St/JaBDDJS2o5bPTYAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=doany.io;
	spf=pass smtp.mailfrom=doany.io;
	dkim=pass header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=Q6Kg5zOq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.101
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021101.outbound.protection.outlook.com [40.107.74.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3076A606A322;
	Fri,  4 Dec 2026 23:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3076A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=doany.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=doany.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=doany.io header.i=@doany.io header.a=rsa-sha256 header.s=selector1 header.b=Q6Kg5zOq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M47cYDnzFHb9EKKvWlKmSrEHHcwc5RUCKQNgbRuy0f1I1xos9oz3W+aUgtGsLjG3y15z2Zi6g7HIYi+uYkop7Z7IN+BGe77zCxDCDBN4j3w9YBEIT+j8VtSdTdKbmKDPcfDqti7FMPtufnAbc5GfBIay5JKeiCaRED10RpXKwzvxcC0un4yuRxmz6oqPLf5nklzVxQV+s5egzq3lsuKSqIblW32QrbdqZoQAXcbG74mNRVMea3qNmTRtnRr9nvC9czWVWgJjw6srGgp4kn+MCbWZXh0z8yKeYzlNRTAeMBlu9lyOXTj7eE6ZGBXFQ+iq1OrsmFSvtW2bG5n+Vcj5OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qCf3ctJY461ARVkXZKtMKrHZK9KKkxaDJ2LeriY/FiM=;
 b=tc5Ig/vg/RMe7dfkx/N1HoWnI6/g1et9wxTK3jKh284AQWhiPL4bjxCCPOIrSdyspSh4spjsM0KArMVd/NfHmf1SLAKE8c3w9BZ1BpNBtwyxPGPs+2kvQJvsC5eWeo2xLsIVvWSCNEbIFHYUyddXm5u0FKNH46IPjKMtyboYlDKgTS0QL9ZNmI2NyAV1XfwQyhYyCJ4zzMicbD3t1wSghhG4J2C8g8Sm5p1KUggGNRY5ylmhSiJMM0yEvIrGTGgz3BFHdiKJPS6E42ZwmaWm3AgpbKQ2E9LJOvEUVVF5+QOaj/28vFIW9Arw5Kb/70TTpknnNp5KAj4VScvK5psfWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=doany.io; dmarc=pass action=none header.from=doany.io;
 dkim=pass header.d=doany.io; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=doany.io; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qCf3ctJY461ARVkXZKtMKrHZK9KKkxaDJ2LeriY/FiM=;
 b=Q6Kg5zOqnsoDrtnrIP9rDsmo/sFJrZiEnRYxLEHFHsDp2YgdzKRXwDlzwCrgcgHXNCYks8sAv0uVT3ljDJkxbR5SAPBItbo1WajvCI5ZHkoBLHY0iHy1b/24l6gHNS8c4ko7trQJssE3/PihmtlEFdqh5QyQ8uGZyqKkGdE7aCWFKhdl68uOmow/QkmpIkCxnIQIp+52bP25ZLZmJFaDvngEQ4JmCVinvFjrtu+pVWhdvFg8jXuPMEs75/qJDK5n0CUzyY8hPt2l6MiPecDBsbeo/q56BH6TlbYmNsQdsoOOLjPjvNvaqv19DL94c4vNgN0KJS5Uw5iOLUcSjYPiJw==
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com (2603:1096:400:18d::13)
 by TY3PR01MB10076.jpnprd01.prod.outlook.com (2603:1096:400:1de::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 23:33:15 +0000
Received: from TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362]) by TYCPR01MB8850.jpnprd01.prod.outlook.com
 ([fe80::dc0a:e711:9a33:4362%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 23:33:15 +0000
From: Ryuki Maruyama <info@doany.io>
To: Alessandro Menezes <alessandroasm@gmail.com>, Hans Verkuil
	<hverkuil@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
CC: Sasha Levin <sashal@kernel.org>, "linux-media@vger.kernel.org"
	<linux-media@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, ye xingchen <ye.xingchen@zte.com.cn>
Subject: Re: [PATCH] Revert "media: siano: Convert to use sysfs_emit_at() API"
Thread-Topic: [PATCH] Revert "media: siano: Convert to use sysfs_emit_at()
 API"
Thread-Index: AQHdeW0vEn/Y7xjbRUehm8UuxcBv6bdNnMuA
Date: Fri, 4 Dec 2026 23:33:15 +0000
Message-ID: <20261205-siano-revert-ping-5b81d0c7e2a4@doany.io>
References: <20260830172330.3395671-1-alessandroasm@gmail.com>
 <20260924211146.2921657-1-alessandroasm@gmail.com>
 <20261121-siano-revert-plus1-7f3c9a2e41d8@doany.io>
In-Reply-To: <20261121-siano-revert-plus1-7f3c9a2e41d8@doany.io>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=doany.io;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB8850:EE_|TY3PR01MB10076:EE_
x-ms-office365-filtering-correlation-id: e58a5e7e-517a-4dcb-169d-08df525ef810
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|38070700021|56012099006|10067099003|7055299009|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261026140227099003|18002099003|4143699003|6133799003|22082099003;
x-microsoft-antispam-message-info:
 eozXoAxB1bK145LxcARXbPiHA3iq+AFmRUbZG/M+R+GipEKhEnlyYHrj2Sbb/DkfqomNF9NmhMHkIvM3DY+rrmLxAzKI+p6iUmlZ1Pz0iDfh/jQamjF7GG1vDPtCFsGj0luD+Z+fsN+uc1p64g/qOnA4uiO3J0sxNfpHPBq2U0ZpRwOa1gTOOh/bjxga2AKNCKDMS5JZmoyf7KeGayOrt5cYVTx6Owh6siay6ySLtseNoejvZt4mrc7pPmW2mr8vB6IzXivEC0Lowoeg3gYZryjU+QOXfpQSAWkXgP9PZj2vK6vFY7Kn3vKTKSM5eHbENJ6dCSHN/sY7De7iEuJfjtduDWyvCy9Py4RAb2w9mbDEhd9vkzPObHugcYGVjZ4ocJ7YLmBWR0F0M2UAeskhwWP9uZoMqIg0Vh1X30gFh+lLrdsCKHUpyZ2NqZHWD27UaVqeILAfU0RUrd1DlVSjA6soYbhBIRV09twLsJ4C6VVhlkyCGi9c0CE7GyMuzarHL/5efY3qy/LBLNs21XCAZfChgGEQQselEC3do55/MpnB9SkfcdqLXUP4phNp8nYKPq9IVaMoAzZilKowGae7YvAE6eWwM1pcmR5/4ykNpwC2X5ldVOFP5LnuXzMWCHqee9a+S5Lqb/LTVvGN4NgbuX0DdwMwS9pjfw28fKTaVIe0W4K1oqUCrUz0MtB8+0km4CZSqYo4FfF8sjowxa+xPaWtW9LKVD6TJBF1VqR2DOZmXJ9eGURPA4EA/iXJIAMs
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCPR01MB8850.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(38070700021)(56012099006)(10067099003)(7055299009)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(18002099003)(4143699003)(6133799003)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SUZmL3p3aFMxaks3MHR3V081UTdyV09jaDJQVmZnd212K1dJSk92akZPRTJQ?=
 =?utf-8?B?VXFpOWNudEdNTlRVaUFVNXRMbnFVQUtBdE9MbTFQYjlwR050K3MwZldiQkh6?=
 =?utf-8?B?VUNzcXV3eUovWXdEQ3FoN2FPYUlidXJiR0NTN3cyUDU4QzhHL1RqWEJDcEdK?=
 =?utf-8?B?cEdVc3YyekZpZmZCMGQyN3lKYnZUdDhaNzF6bnBQQXlMOW0xV0NNVUxvOGJR?=
 =?utf-8?B?c3JNd09IdHkwamNLQlZFU01ydWlZT0dBbkNyNUkrNVNrcGg5MVFhbzg0OTJD?=
 =?utf-8?B?UGtGN1V5dDltZGlydVB2Q2ZkTVR6bVY5U3c5T2RxU1g1Tk5IVFV6RVhxVERm?=
 =?utf-8?B?dTRYcHk4OUlRMTNtNUdoZmgwdXdlalprbkphR2xORjVUZ1VVZzQvelA5U3lP?=
 =?utf-8?B?NmZSRjlSY1R6aXl0SVcyY1pOb3pjcUNDeWk2WWJvaGtvS1pFTjBpK1VpRUNS?=
 =?utf-8?B?Q09NRjNiL0lxbDBiWjRPZEpxMTBOZkJ0RkFOZG5jaHppaENKa1RLcEd5bzlW?=
 =?utf-8?B?TlJvRHFtWWRreTJ2SmkyWXF4THBVeFVWUzZ5Q0Z0RU5OS1NBMG9vSnFOc3FX?=
 =?utf-8?B?NkZ4c0dkNldBWWZ1dGRnczZ1K3hoVStLT1RNNlJTVmFnMlF4RFJvYTJSb2xS?=
 =?utf-8?B?N2RCZVEwcjRaajNjYnNlVEh6SDV5bmZnQTdxSk4rWXk2eHNBL20xOGhaNllh?=
 =?utf-8?B?SU05S3E0b0hGUnp4UkYyMEI0a1o2dWdYUkxnYm5aVEFHdHVWUTZCTThrTEdK?=
 =?utf-8?B?Z1MreStZMjN4WGdGeUpBZ1JDSlpqQ2J3czBOeUN5SHZ1Z1FYVmF2WDJRRWxZ?=
 =?utf-8?B?cllBa01TeWlSb0huWnYzRVd0dFlOZzZMS3dhdzhscjR2QWx3TmY4c0tVdFRK?=
 =?utf-8?B?MEVUSElEa29BZm9TQ3pCRGpBR0x6d2Uxc2c1VzZKeHhrbWE2QUw5VVMzOCs3?=
 =?utf-8?B?YjJpRUJMWEd5UUJXUXpsV2JiSS83b1hsSTEzRHlLdjlrNXlqdFMxZ0VudC9C?=
 =?utf-8?B?T2FXU0x4TXB4ZXZ0c3J0U0UvMHd2M3g2L216Vk0wakt4Y3h1bnlSaWZPdWtm?=
 =?utf-8?B?VUxjNUkyeWs1NWtkQWljbEUzSkU5dTlnR2pzTU5XN0wzenE4Q2ZhelArVXZM?=
 =?utf-8?B?S1FHc1FLaGJNdVNCV2grNkw3Yk94aVlUcjVsNGdadzZjblRyUHd1K2srdzZS?=
 =?utf-8?B?NXJtd1NkQlIxM3JaSXovS2pGUkFtTnZoVDA0YmwxSmhPVFl4SjViVE1CM1JM?=
 =?utf-8?B?NVJrZXZRM201cUFYWGlRZ0JDNE1DeVNSU01BV3dJVTJGOFFZdS9Ed2hHTkNZ?=
 =?utf-8?B?ejVIT1p0ckxoT2JaKzhNYWlCeXBmdnJ5MWViMmx1VklKenlDNXg0SjZRTDRo?=
 =?utf-8?B?bkZ4V3NEWGhMLzliaW0va1dBR2Q5YVBDQjVKU1pMV09UVzhta01FR1lrUVND?=
 =?utf-8?B?S1F6RDVMTlM0aUI3bk5FRnJQK09PUk9ib25sTmdCdEFja3Z1cTdzOW95M1c3?=
 =?utf-8?B?aVFFVVpTcXVKVWFubHVHNFB1L0Y5Z3YvTTVCa200UnlkbHBzZHZjcDhDYW1H?=
 =?utf-8?B?MzFkUmVscGRNdmd4eVY5U3c2S0dWNjJZOVVVSEthSHA3SHRabUE5cytqVUx5?=
 =?utf-8?B?c25oSlVndHdCZEd2NmhZZlVtK1I5WmdyTFBlMmFJelNId2tOL3ZPMS9ROVZM?=
 =?utf-8?B?QmtJalQzTWxEN2VSZFlvVFJKeVEwQmhHeDNLbExhMmhvMkt0U2t1eTRmdGll?=
 =?utf-8?B?cUFOK3FYOFZ5MTU1bWFhaDVtWGhoMlV1L3Y5WnozcVlJcnJlTW1qbk1LTGk1?=
 =?utf-8?B?V3ZTTmJDdlVleHN3QXJCQzd0RzcyWHlTOTFWYWh4K3V2dnFWcVJHK2QzUGRW?=
 =?utf-8?B?bWVvVko0TDBsUlo1V0V1SFkwdlBQdVQvZW1EazBQRzZJVDZ1QkdKNkExeEJV?=
 =?utf-8?B?dVk5UVU5d2xRTkdFZ0VuRUpOZFp0aWJCdFJGMUt5YWprNUxwZThCT0xsKy9m?=
 =?utf-8?B?c3hyMStBdU5GU0FMbE1sUzNGcWdIK3lXYXFDdDBac3U1SCtoejMvTkNWRTEw?=
 =?utf-8?B?M29MMlVxU2dnNnpHTmwrSlpwYVk5WE1Kb25lSnE5YmpkYkdqVTBSZERTdTd6?=
 =?utf-8?B?T0V5UmlRRVlvK1BrRzljSmcvK056TVZybk42cFk2MmJrSlF0T3A2VlQ1bzZE?=
 =?utf-8?B?d0M0SDhhMktoMWpicitrd2xaOWt4SWthejcyWFNFL0NWT2NOUXI4Nkw3dUJM?=
 =?utf-8?B?Sk9DaTd0UzFFeDJxOEFlQ2hUdlBucnRlK0lhdXEwa081ODh2ckJneEJDUzVJ?=
 =?utf-8?Q?LBtKwKB0vEhxjoeCDN?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DEC0ED81BA4CCD49A91653A79CA5D086@jpnprd01.prod.outlook.com>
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
X-OriginatorOrg: doany.io
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB8850.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e58a5e7e-517a-4dcb-169d-08df525ef810
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 23:33:15.1557
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 22ac977d-b140-4dc8-8150-90d645d3475b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IUIk4mTiKwvbjaGV7Ftv1rK9UhXkJe5i7+pUH4JSQMCb6fGyw+4UHPXS52XdfXdH
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB10076

SGkgSGFucywgTWF1cm8sCgpHZW50bGUgcGluZyBvbiB0aGlzIHJldmVydC4gSXQgaGFzIGJlZW4g
d2FpdGluZyBzaW5jZSBBdWd1c3QgMzAsIGFuZApuZWl0aGVyIEFsZXNzYW5kcm8ncyBwaW5nIG9u
IFNlcCAyNCBub3IgbXkgKzEgb24gTm92IDIxIGdvdCBhIHJlcGx5LgpQYXRjaHdvcmsgc3RpbGwg
bGlzdHMgaXQgYXMgTmV3LCBhbmQgSSBjb3VsZCBub3QgZmluZCBpdCBpbgptZWRpYS1jb21taXR0
ZXJzIChuZXh0IG9yIGZpeGVzKSwgbGludXgtbmV4dCBvciBtYWlubGluZS4KCldpdGhvdXQgaXQs
IHNpYW5vIHVzZXJzIGtlZXAgZ2V0dGluZyB0aGUgc3lzZnNfZW1pdF9hdCgpIFdBUk4gZmxvb2QK
ZnJvbSBzbXNkdmIsIHdoaWNoIGNhbiBmaWxsIHRoZSByb290IGZpbGUgc3lzdGVtIChzZWUgdGhl
IExhdW5jaHBhZApyZXBvcnQgaW4gbXkgcHJldmlvdXMgbWFpbCkuCgpDb3VsZCB5b3UgcGljayBp
dCB1cCBhcyBhIGZpeCBmb3IgdGhlIG5leHQgLXJjLCBzbyB0aGF0IHN0YWJsZSBjYW4KdGFrZSBp
dCBhZnRlcndhcmRzPwoKVGhhbmtzLApSdWsK
