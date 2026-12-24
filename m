Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798120778;
	b=uBYG8QebPJNeastxYTr+aLVSyf3JCa5nVebisBrSvPcCkU3iae9kx0f0gBmdD1kbbjme
	 3VFQBzxf/qalx2ngL/kXTA2ywOw0mL2aIZo0b3HexDMxSnvOe3c9JiB6CRgG9BwYOtsO1
	 nuI7Bce/1t6/TCADKVgur5hXCBKsSkVAg60MPC5mds/H+4jqTbeDfxrfQjC0mxJ21qs1j
	 OIgR6HG0FBY8HLv4AoKRnw2SmC2zKCARkyqfZcYDfAwZHjHKK9f46ydzyQW8Xu4lVgamh
	 nHkr6IGLQot4fx5hQ7Hz6p8xJwNK+uXY3TzcmK4Jwzy87gcnUBVzX0iCiWM312Kvyqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798120778;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=v6/5TFL1SFhWd13EdtG/nbCVjoJjgX/GdRU8k7Z92yA=;
	b=jPJ9uiIbBFP1FEoLfC18NvgvtewRUYmXCli/6Lzpoj536X3fVxy46pZTWulX6Ij2aT86
	 fbf1qyGqW1z/vBuMVjjzOMWd6Z/gOyUa9ahIEHg7DV3OwmL04ts6DFmsz4Q8t2dS82K4Z
	 Y/Ev9NfPJeifzwRQnU8Gl3QZQDe+cLcFhYukumc3H++MLHgDjIU0xHu/uWefpaIu7aP1N
	 AZqVFwit+iCCOZxkM2fhw4FvTzLpg2DDmlv0whsFH9M3i6i8jC3ol3+ouTXK6vjS3xFBt
	 7c6CnJCLnyO8JrHSwpsQZjCHh4m6Z7eXB1hMebJQfWBg+ENelonbXrQ/VxnsOKEtV+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=V9yZ1tWu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.12
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013012.outbound.protection.outlook.com [52.103.33.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E436C606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E436C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=V9yZ1tWu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FseRiQSBKFcG6uXMlNZjtbwphwI2JpdVVZc14nosqNaXVN9yorN1ViLXAWo6T/78qnwfnrQ3UvcZUIRk8LmonMhHe2sjeS8Go3gRj2s6cda2vMF/0AJPN/A0by8Qw39afT7qxWzwZP2NVFdU3mpK2u+H0FIZzG3PczByvzdJMSNUtt1dMkM2yJVfDL9A+Vib0HKIOlX7rv3RJylOHVPZ4UvTNppNN7ExM6eNUtY6lsMuhaB0PVk73RDC75MAakTRdmpokOkQiHtHpy8t9tHRGyg2G6fH3ENcMLyjZDstJK5mVE5Y7+K/8UGl2MuIERZ3k32VuLb5r5yCwdmd2N7tyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v6/5TFL1SFhWd13EdtG/nbCVjoJjgX/GdRU8k7Z92yA=;
 b=eg6HOTg84TEtDPG1244Vux1cqKP4/rfm2f43Puy/WLaRbbQmaqGAKhRdWOunTgqSDEXGMD26D+4hjcgKcj69sQKI3TsB/5kTFv/o1HsEFfd4swEilan/mV/aARCy6WiC/XHqIZmb/1/MgKszS1vsXg8V4BgOfW8yIYkB9i1TLkjqetiBLzC5NpHUyDudA2Wk7pWFDTvBxGrH2ge0tLDVv83m1dehbF+zy3VFQbNLkynzTWIiGGC/35wN11p7TQrajCWMabxBFwtSK9kUegv5vksOl3nQ+6gZwfxytaDbo21Pk0W06/DVuMwj5UHLuQJGjnqBjbqbvteghsnXp4gYSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=v6/5TFL1SFhWd13EdtG/nbCVjoJjgX/GdRU8k7Z92yA=;
 b=V9yZ1tWuAUXZaMibOyTnwr52KhdeEBy6qnkMWv8uaXaX+2FAHonZmweRa3KJCg/BuaU2bVNdofSddUEnJq4SCbF/7t4+gFDXGWINf+ZG964A0vmnZVsD+/YO+nI98GB01yM8WbSL6O5P1jRz8W3+KaiLSm4uEUcYOJP94T4XL983oeh0wltLwHPsjVMFHGg7jxVcpF0AVTw5g4BisSxeakp4KXchvv7My8OhbKlgLATkPx6+oQpOSC/HS5OTNE8+jj6pXr/ajxPP9Zc0XuapNYkMv+3ixsicuXhLN6vS/W1ZWyEpWftg7i+DP3PNrsuVmZY4fxCPO9HZ9Erx08HMhA==
Received: from DBAP190MB0870.EURP190.PROD.OUTLOOK.COM (2603:10a6:10:1ae::10)
 by AM0P190MB0657.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 24 Dec 2026
 13:59:35 +0000
Received: from DBAP190MB0870.EURP190.PROD.OUTLOOK.COM
 ([fe80::ee20:3e92:3726:2220]) by DBAP190MB0870.EURP190.PROD.OUTLOOK.COM
 ([fe80::ee20:3e92:3726:2220%6]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 13:59:35 +0000
From: =?koi8-r?B?7cnIwcrMz9fJ3iDkxc7J0w==?= <d3nchk@outlook.com>
To: "ntfs@lists.linux.dev" <ntfs@lists.linux.dev>
CC: "linkinjeon@kernel.org" <linkinjeon@kernel.org>, Hyunchul Lee
	<hyc.lee@gmail.com>, "zenghongling@kylinos.cn" <zenghongling@kylinos.cn>,
	"liubaolin@kylinos.cn" <liubaolin@kylinos.cn>, "regressions@lists.linux.dev"
	<regressions@lists.linux.dev>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: [REGRESSION][NTFS] Linux 7.3.9 rejects $BadClus:$Bad covering the
 last partial cluster, forcing read-only mount
Thread-Topic: [REGRESSION][NTFS] Linux 7.3.9 rejects $BadClus:$Bad covering
 the last partial cluster, forcing read-only mount
Thread-Index: AQHdk65TGTKxS/atlEiGWB1ricvmFw==
Date: Thu, 24 Dec 2026 13:59:35 +0000
Message-ID:
 <DBAP190MB08704041C4667B4CE5B9D4038526A@DBAP190MB0870.EURP190.PROD.OUTLOOK.COM>
Accept-Language: ru-RU, en-US
Content-Language: ru-RU
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-traffictypediagnostic: DBAP190MB0870:EE_|AM0P190MB0657:EE_
x-ms-publictraffictype: Email
client-request-id: 20419734-e785-4422-b254-2447af4ec020
request-id: 81b7433e-fd95-44ad-db8f-08df61c62473
x-ms-office365-filtering-correlation-id: 81b7433e-fd95-44ad-db8f-08df61c62473
x-ms-exchange-slblob-mailprops:
 ZOmchpTZWj4tKufRuEHUxMxzXcnp0BJInTneyYzTGqUiDs6AVVuWSjtWwYExSofcziZcCmGvYJKVKOCsxdVG/BqV1KRVr7lyLEAklT0JhS8waVUF/nNwBfQn8XLqTPqtvFxyr5RVVrHrPE/2KkmWkHroLJdr11u/t5v6B5ypr30PZ9Q3NmiCEVyxMK+Py4IskC96ZBHoLSpgMcN9odyv9H2/vRoShaitce6mL/ErTo1G8oasz33YX1n7kFlZkBc+5xYwBSGAf/j491N2LJpRKJOEi9T6X9Fy1dGx688eCe4JKO3ibcJpVcDx6rhOU0MYQAe0IyfiY/BK531e+Ci+ePNFWyR7M8FH0o96iv77C8+tWdZFDTaveibq3nu7k598RFtdS9NXTY452gsoDwTqShIVAYqXG9FUyV3UHf3pBuQUx6KtwMVrgnmP8g87FZzfv4S3QPsKTslmFltcqOhV/ALdqV04jBxk/oy1ROvw/XQ8EH4IKfoV3X6CDeu8/SYLQ22376MFQb/Ycn/tbD1ZQZagOq61Tt0cuuQ1xFZ/1DdH9nOS6vI1eAEg6iwAQEC/l8C+X/QHU5qE1iIL/3rXIn6E/KILKCDCG5LbjPHEMQrrxG6ORAwBCmBn6OngQm9BHRFr+1ZjM7PJs8ilJeDPzKStdZ/Gab2hVWKCjjsLCZyJbGG78IG+SXbUr1xJkLGQbICsOWDSct3GMEHkKdP9E8TWj+VjR9PZQKE5fEQ6tWR5jU2rS0TX0XQPD+Ylta5teHvnmYtHHix/TwOO94u9c1LFl1POTwj3Q8zG0wvN46ib09El72JCjhgFnwQIPMgRYmEY8jrdUEGqP0dqKFH2LMGxj9P+ECYdhzdisH3e9mmQHcu+QQX3J5UNIzi1Mfa13CRg9SQ2M78=
x-microsoft-antispam:
 BCL:0;ARA:14566002|12121999013|24021099003|15080799012|41001999006|4140399003|4040399003|22091999003|15030799006|19110799012|31061999003|24121999003|8060799015|8062599012|5062599005|51005399006|261223233016899003|12091999003|40105399003|1602099012|26121999007|3430499035|102099032|4302099013|26104999009|3412199025|440099028|10035399007;
x-microsoft-antispam-message-info:
 =?koi8-r?Q?oDEykibe1rejdxzWh48RbRwP1LoBdMQPXHF+0GDi6Sbibsgm5Y0HK7IMG/cpe5?=
 =?koi8-r?Q?iQ5KHpQKzFPZu8qOS0evBlhKMzttB3yTyYI0a3wVEL2XXL78pbBSowYEZjQz9E?=
 =?koi8-r?Q?aVG3T3NeGIgkiKJm5f6t7i/37UQUWiNH13m94ZfNdWp8fkPOQd28yRfVzODfY0?=
 =?koi8-r?Q?36RpJ5JFIXOIxGuA09+z6hjXNKJLgUVw81o4lGiA2aqWc2H38CdOCIyd1h5Qh5?=
 =?koi8-r?Q?AGfCNMyGNQdbDMuzcfzuinGiMglkSny9JMCqCiXEz7qUFy/OSBhN/aZL5A1p2f?=
 =?koi8-r?Q?LlLwkFhTzQ79fUgRellhrop1HnwOPCYi1lbIcfZd6CLX/oVgAeqJuRWvrCf/oo?=
 =?koi8-r?Q?Alkk8UALako4rFIcseHoGiaOofVuuXnOzVfcQB5Gd+RMdt2Er7Jf/8CMoqLEfx?=
 =?koi8-r?Q?gtP7NJpv+b6zHRqol+tkc7YScEhfu1347UpE5RJQZ5YfC7OMHxZ63Juz4wu+sG?=
 =?koi8-r?Q?VoAofRU9oOke2efeKUv7ZMGfzaEzGzpPup+gcGOTjMqalKP9WAjTECkBfnYiYE?=
 =?koi8-r?Q?2LErezY52AOcXkZkq81IlRIxX8IajzPkt2QZ6vnUfNjMUbXRF7goyOcb6jD2zb?=
 =?koi8-r?Q?67RqVVpdA5kOcZD8SW/Xi4Hw/VqU65Eaf63YPVkFuwEGLXdTLNQLY7Aorc9VjJ?=
 =?koi8-r?Q?2DdfrB23TS2GmY87HjRlhP5feLRO6QBUEcXZxhTtmb/M/yOqxLe95koLNb86tv?=
 =?koi8-r?Q?mHJPzyTxP/TvlsStxiCCik31QGLLJa7yF4lIwUHRzEOB8QJatWLWA23LSnCeCC?=
 =?koi8-r?Q?XsAOL2e9fIi/P05sg2XkgKNZi2hOvC3xNx32GguNZea0W/0t9efMvKCVk78//N?=
 =?koi8-r?Q?VAxHKEPQk+gZoqfrmMJV5EoLJFrTt2hV92Q9cWinz3K76Whj9uIGqt0Zpw+3MR?=
 =?koi8-r?Q?xSU9RJ35Ag3k/ZHfxbKdPGY4FzV59ImRWGG9q06qJ85ECrkbGuHXHzgXhwwjP4?=
 =?koi8-r?Q?xMk/dWOdQ2WkWpWEXohUm7/xj+MXYHxheTgFy08mRa/s9tVDFbkAs3LhUCodD3?=
 =?koi8-r?Q?Bftz7AmiJhMTchYxRari5X1ce+mEhFVHI4ZSoWuJjmLkpnEYfoQvV4LoO+ztM6?=
 =?koi8-r?Q?3lHiHSMxulkLsHVaSFtFJZrI5yTJn0buEgk38XaNAXcdEKB2c7/n7wpFYd/URE?=
 =?koi8-r?Q?Hb6pwMQYtT7X/rmyTpvLrp/aixR+mJ6wFZxC6Z3XKNacdK8f9tDv3J8qxZkAZ6?=
 =?koi8-r?Q?0Q1WqQvC+B3LVL3DzSo=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?koi8-r?Q?i4/lSvV8E2ox+1Nu+3k+DrFf8LiVFns84InAHLeFfmBnKbRy3U93FjprFX1cTy?=
 =?koi8-r?Q?YGDYFVqTsISrqFIlzqyHzB09fHLHKdfnkkA+lCHwi9a1us8X1kW5BJ/f1pgpY5?=
 =?koi8-r?Q?MuYfu1oehG0Ubc2vjFeOv0W2LEEiMpqSSLrTD7dJQnEXY1GiruGjSub2X4K+Co?=
 =?koi8-r?Q?g4pRx4WrjJVtt7VAI2UYbYUIOthMiO4gb3lkTwh5oNsaP6ar/7qCgfC6hj2e4j?=
 =?koi8-r?Q?AArqe7micI7Z44JK3/4dXG7NAxDH2SIcVQUSflJ/JVBZlvVXkwmn5mA4i7+aB/?=
 =?koi8-r?Q?KnSU+NnvzRlhLNE2cw6ueTUTKGtnAN53Ow6FPq2VKMKH9KWcfzT8LDJUPbB7e2?=
 =?koi8-r?Q?Ju6HPzDWutioOYUTiLcMx+ism25WOAMa6YYAHr7N6L4a8THBR8MGiSQhNid5Ff?=
 =?koi8-r?Q?mHKwuYCJlHIDxwA0djis6mbq6BQWoH9kBrhNKG0W3JSyQov58Or12dZD7caFEz?=
 =?koi8-r?Q?6UATdDaJrQwV9hhbEl09KtrPL6AqNB1pGWq9R0OAtXxovjjbRyqtxOY6bMhvCn?=
 =?koi8-r?Q?x1x4V9nAZ58BMSshmfHxVnmI2s0ekEpwl/nfkJVVQogcJoIBKpNjkH0N1X98q7?=
 =?koi8-r?Q?z+eMWB9zyQPiQHv3tPWCPNPIlMSfPsSqAXj6FeS854Me+MIHP/QeXZdoX5sLky?=
 =?koi8-r?Q?VatDp0soFxMIooFh8R95ziVFCj/DlKu7zWc5x5VXNztm4DX2PrH6DsT+b9Nr7Q?=
 =?koi8-r?Q?WUq2A3qQtP7q1iy+ygPPL6lm+HOdQNpaT7YJF8Rs/5rOtHhLGHxqRqs2t1/ugW?=
 =?koi8-r?Q?S5ag5+sN/21gGwzv1toW+dberF273lMOmilsaztxAQ2jgLs202YygWslg+RgYE?=
 =?koi8-r?Q?LKjUcik2BbnPmP02vlGbO486zRXSwqvrjHEX8gCuvr3p+uBlu57UXx+SGDdf84?=
 =?koi8-r?Q?J2Jplde3jvepruq7ZFL3xyytYHcBzw2KsXacaZ2/Tq4GUAH0xr98LCDYiAPGpN?=
 =?koi8-r?Q?I/nnnYNULvfAxJ5NOYDH5dwX2jDnYrR3xygG72cPlcX/OqBmCG21K/xQU6ege1?=
 =?koi8-r?Q?Q7xtYJ4Oz3m86YfA4whd/0b8lH3VYidq/pGlfEFaXrbDzsCEnY1YkBiScD/PIt?=
 =?koi8-r?Q?yokSbclQI4qNatcsuOT0nNTVDH5Io/ghfpyEYRrOnxqXus9sRKOoO+VLddAsrQ?=
 =?koi8-r?Q?MeAq0saXxfFg9UR4ms3zSfkJZ1s3KJpT5nN8lncuTX84nkKUlH+awjcISiaon2?=
 =?koi8-r?Q?V8si7osYjJE06Bm5971J9y964N53gZJxnMxrRG1Ik8XoDVq7/6Vyo/rtS+x+2S?=
 =?koi8-r?Q?rVbMMf+rjZZFjo4ySOQOu0N3aBXfwWo/7zptq2pG1lg8PjANCO9Ny1ihn4/71p?=
 =?koi8-r?Q?KcfqCZNTSg/XlVV2+iB+/cs=3D?=
Content-Type: text/plain; charset="koi8-r"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DBAP190MB0870.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 81b7433e-fd95-44ad-db8f-08df61c62473
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 13:59:35.2676
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0P190MB0657

Hello,=0A=
=0A=
I would like to report another NTFS mount regression affecting=0A=
the in-kernel fs/ntfs driver.=0A=
=0A=
I previously reported a regression involving $MFTMirr mismatches=0A=
on an NTFS volume with 64 KiB clusters.=0A=
=0A=
Previous discussion:=0A=
https://lore.kernel.org/ntfs/ee94181c-784f-4f9b-8697-cca5abec6b07@163.com/T=
/=0A=
=0A=
Thank you for investigating and fixing that issue.=0A=
=0A=
I have now tested Linux 7.3.9, which includes the following fix:=0A=
=0A=
98b1c5b674e3 ("ntfs: limit MFT mirror comparisons to system records")=0A=
=0A=
The previous $MFTMirr error is no longer reported. However, the=0A=
same volume still cannot be mounted read-write because of a new=0A=
$BadClus validation failure.=0A=
=0A=
I have collected additional diagnostic information, including=0A=
the NTFS boot sector geometry, the complete $Bad stream mapping=0A=
and NVMe SMART information.=0A=
=0A=
1. Suspected regression=0A=
-----------------------=0A=
=0A=
Upstream commit:=0A=
=0A=
8506a8031ebfa0e60aaffe7cf4170826399b1f24=0A=
("ntfs: validate and reserve bad clusters at mount")=0A=
=0A=
Linux 7.3.9 stable backport:=0A=
=0A=
5111cf12a0508acae751a99f791efe154be0f947=0A=
=0A=
This commit appears to introduce a strict size and runlist=0A=
validation that may reject NTFS volumes where the $Bad stream=0A=
covers a final partial cluster.=0A=
=0A=
2. Environment=0A=
--------------=0A=
=0A=
Distribution: Debian 13 Trixie=0A=
Architecture: x86_64=0A=
Kernel: 7.3.9+deb14-amd64=0A=
Kernel package: Official Debian binary package (7.3.9-1)=0A=
Previously working kernel: 7.2.12+deb13-amd64=0A=
NTFS driver: fs/ntfs (not ntfs3 or ntfs-3g)=0A=
CPU: AMD Ryzen 9 7950X=0A=
Storage: Samsung SSD 990 PRO 4TB=0A=
Firmware: 8B2QJXD7=0A=
Partition table: GPT=0A=
Logical sector size: 512 bytes=0A=
Physical sector size: 512 bytes=0A=
Windows environment: Windows Server 2025=0A=
Filesystem: NTFS 3.1=0A=
Cluster size: 65536 bytes=0A=
MFT record size: 1024 bytes=0A=
=0A=
Driver module:=0A=
=0A=
/lib/modules/7.3.9+deb14-amd64/kernel/fs/ntfs/ntfs.ko.xz=0A=
=0A=
3. Observed behaviour=0A=
---------------------=0A=
=0A=
Linux 7.2.12:=0A=
The volume could be mounted read-write and used normally,=0A=
although $MFTMirr mismatch warnings were present.=0A=
=0A=
Linux 7.3.4:=0A=
The volume was forced into read-only mode due to the previously=0A=
reported $MFTMirr mismatch.=0A=
=0A=
Linux 7.3.9:=0A=
The $MFTMirr mismatch is no longer reported, but the volume=0A=
is now forced into read-only mode due to $BadClus initialization=0A=
failure.=0A=
=0A=
The relevant fstab entry uses:=0A=
=0A=
UUID=3D<redacted> /mnt/Other ntfs defaults 0 0=0A=
=0A=
No explicit read-only mount option is configured.=0A=
=0A=
The block device itself is writable (RO=3D0 according to lsblk).=0A=
=0A=
Kernel log during normal boot:=0A=
=0A=
ntfs: volume version 3.1, dev nvme0n1p1, cluster size 65536=0A=
ntfs: (device nvme0n1p1): load_system_files(): Failed to initialize $BadClu=
s (-5). Mounting read-only. Run fsck.ntfs or chkdsk.=0A=
=0A=
The resulting filesystem mount is read-only, with=0A=
errors=3Dcontinue.=0A=
=0A=
No NVMe I/O errors were observed in the kernel log.=0A=
=0A=
4. NTFS volume information=0A=
--------------------------=0A=
=0A=
I unmounted the volume and inspected it using ntfsinfo from=0A=
ntfs-3g 2022.10.3, independently of the kernel NTFS driver.=0A=
=0A=
ntfsinfo -m /dev/nvme0n1p1=0A=
=0A=
Volume Flags:              0x0000=0A=
Volume Version:            3.1=0A=
Sector Size:               512=0A=
Cluster Size:              65536=0A=
Index Block Size:          4096=0A=
Volume Size in Clusters:   61047135=0A=
MFT Record Size:           1024=0A=
FILE_MFTMirr Size:         64=0A=
Free Clusters:             26369092=0A=
=0A=
The NTFS dirty flag is clear.=0A=
=0A=
Physical partition size reported by blockdev --getsize64:=0A=
=0A=
4000785104896 bytes=0A=
=0A=
5. $BadClus metadata=0A=
--------------------=0A=
=0A=
ntfsinfo -i 8 -v /dev/nvme0n1p1=0A=
=0A=
MFT Record Number:         8=0A=
Filename:                  $BadClus=0A=
File attributes:           HIDDEN SYSTEM=0A=
MFT Record Flags:          IN_USE=0A=
=0A=
The unnamed $DATA attribute is resident and empty.=0A=
=0A=
The named $DATA attribute has the following properties:=0A=
=0A=
Attribute name:            $Bad=0A=
Attribute type:            $DATA (0x80)=0A=
Attribute length:          80=0A=
Resident:                  No=0A=
Attribute flags:           0x0000=0A=
Attribute instance:        1=0A=
Lowest VCN:                0=0A=
Highest VCN:               61047135 (0x3a3815f)=0A=
Mapping pairs offset:      72=0A=
Compression unit:          0=0A=
Data size:                 4000785104384 (0x3a3815ffe00)=0A=
Allocated size:            4000785104896 (0x3a381600000)=0A=
Initialized size:          0=0A=
=0A=
Runlist:=0A=
=0A=
VCN    LCN       Length=0A=
0x0    <HOLE>    0x3a38160=0A=
=0A=
Total runs: 1=0A=
=0A=
The entire $Bad stream consists of a single hole covering=0A=
61047136 clusters. There are no allocated bad cluster runs.=0A=
=0A=
6. Independent verification of NTFS boot sector geometry=0A=
---------------------------------------------------------=0A=
=0A=
To verify these values independently of ntfsinfo, I read the=0A=
first 512 bytes of the partition directly in read-only mode=0A=
and decoded the NTFS boot sector fields.=0A=
=0A=
Bytes per sector:          512=0A=
Sectors per cluster:       128=0A=
Cluster size:              65536 bytes=0A=
Total sectors:             7814033407=0A=
NTFS volume size:          4000785104384 bytes=0A=
Complete clusters:         61047135=0A=
Remaining sectors:         127=0A=
Remaining bytes:           65024=0A=
Rounded down size:         4000785039360=0A=
Rounded up size:           4000785104896=0A=
Boot sector signature:     55aa=0A=
=0A=
The results exactly match the $Bad stream metadata:=0A=
=0A=
$Bad data size =3D=0A=
    NTFS boot sector total sectors * bytes per sector=0A=
=0A=
    7814033407 * 512 =3D 4000785104384=0A=
=0A=
$Bad allocated size =3D=0A=
    NTFS volume size rounded up to the cluster boundary=0A=
=0A=
    61047136 * 65536 =3D 4000785104896=0A=
=0A=
$Bad runlist length =3D=0A=
    ceil(7814033407 / 128) =3D 61047136 clusters=0A=
=0A=
The NTFS volume size is exactly one sector smaller than the=0A=
partition size.=0A=
=0A=
7. Suspected root cause=0A=
-----------------------=0A=
=0A=
In fs/ntfs/super.c, the number of volume clusters is calculated=0A=
by rounding down the sector count to complete clusters.=0A=
=0A=
For this volume:=0A=
=0A=
floor(7814033407 / 128) =3D 61047135 clusters=0A=
=0A=
The expected size in load_and_check_badclus() is therefore:=0A=
=0A=
61047135 * 65536 =3D 4000785039360 bytes=0A=
=0A=
However, the actual values are:=0A=
=0A=
Expected size:             4000785039360=0A=
Actual data size:          4000785104384 (+65024 bytes)=0A=
Actual allocated size:     4000785104896 (+65536 bytes)=0A=
=0A=
The following validation appears to reject this layout:=0A=
=0A=
    ni->data_size !=3D size || ni->allocated_size !=3D size=0A=
=0A=
Both comparisons fail for this volume, even though the data=0A=
size matches the NTFS boot sector geometry exactly and the=0A=
allocated size is correctly rounded up to a cluster boundary.=0A=
=0A=
Additionally, ntfs_validate_badclus() appears to require the=0A=
runlist to cover exactly vol->nr_clusters.=0A=
=0A=
In this case:=0A=
=0A=
vol->nr_clusters:          61047135=0A=
$Bad runlist length:       61047136=0A=
=0A=
Therefore, relaxing the stream size validation alone may not=0A=
be sufficient. The runlist validation may also need to account=0A=
for the final partial cluster.=0A=
=0A=
The final additional cluster is part of a hole, not an allocated=0A=
bad cluster run.=0A=
=0A=
This appears to be a compatibility issue with partially filled=0A=
final clusters rather than evidence of actual bad sectors.=0A=
=0A=
I have not performed a kernel bisect or instrumented the driver,=0A=
so the exact failing branch remains to be confirmed.=0A=
=0A=
8. NVMe SMART information=0A=
-------------------------=0A=
=0A=
The following information was obtained through UDisks2 from=0A=
the affected NVMe controller:=0A=
=0A=
Model:                     Samsung SSD 990 PRO 4TB=0A=
Firmware:                  8B2QJXD7=0A=
Available Spare:           100%=0A=
Available Spare Threshold: 10%=0A=
Percentage Used:           2%=0A=
Media and Data Integrity=0A=
Errors:                    0=0A=
Error Information Log=0A=
Entries:                   0=0A=
Warning Temperature Time:  0=0A=
Critical Temperature Time: 0=0A=
=0A=
The controller reports no media or data integrity errors and=0A=
no NVMe error log entries.=0A=
=0A=
9. Related issue in the separate ntfs3 driver=0A=
----------------------------------------------=0A=
=0A=
I also found a similar report concerning the handling of the=0A=
last partial cluster in the separate fs/ntfs3 implementation:=0A=
=0A=
[PATCH] fs/ntfs3: accept $Bad covering the last partial cluster=0A=
=0A=
https://lists.openwall.net/linux-kernel/2026/11/19/647=0A=
=0A=
My report concerns fs/ntfs, not fs/ntfs3, but the underlying=0A=
filesystem geometry may be relevant to both implementations.=0A=
=0A=
10. Questions=0A=
-------------=0A=
=0A=
Could you please investigate the following?=0A=
=0A=
- Is this $BadClus:$Bad layout valid for an NTFS volume whose=0A=
  sector count is not an exact multiple of the cluster size?=0A=
=0A=
- Should the driver accept a $Bad data size matching the exact=0A=
  NTFS volume size, with an allocated size rounded up to the=0A=
  next cluster boundary?=0A=
=0A=
- Should the runlist validation accept an additional trailing=0A=
  hole covering the final partial cluster, while preserving=0A=
  the existing safety checks for actual bad cluster mappings?=0A=
=0A=
- Could this also affect volumes using other cluster sizes?=0A=
=0A=
The volume is currently unusable for read-write access with=0A=
the in-kernel fs/ntfs driver, despite the previous $MFTMirr=0A=
issue having been addressed.=0A=
=0A=
If this is confirmed as a regression, please consider backporting=0A=
the fix to all affected stable kernel series.=0A=
=0A=
I would be happy to provide additional diagnostic information=0A=
and test a fixed kernel.=0A=
=0A=
Thank you for your time and for your continued work on the=0A=
NTFS driver.=0A=
=0A=
Best regards=
