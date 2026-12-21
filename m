Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797847924;
	b=CayYt0nXiQ4Q40OjI7ehEnE275N1HgUcqk5bAXrusbwwz6b3ld1DtMsNiBuS5V012bCe
	 1u4a3qvA/WxaV1PJKo0MWt8kYmb6jA9VV9X2SzVP0yGgdmXp88J2ystI5kAnTOxIQuxVY
	 bE7c74CaOreT2NMW9GV5/4R4MetIsBdJVcbTHYN5XulGW/WPWky5QWDxYZ0sL8Pyig9lQ
	 X7cFNFQX2GDtw8PyFfOetFs/tqZrMJv5366UMMa0GcVKwrM/zyQ08sfjE4aXWxtzt5HiO
	 DSHKMRLO8fO1hs6IT2murTWUIepmB7tDY3DG43jFds7qJPrPFVGmQk+vFV7WuivdNWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847924;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cnfEWxJZHBXWZdy3CneUI/2T0LfNXRHVnCz8hNbCEOI=;
	b=kAhsEnmB5kmPeJ/HgOR7VmuYROq+WKopUyzFiEWSIq+mfPWX+wVeqx2N5sgb76I+8qdi
	 SlwcujJjw0W9eBCjWBAx3wVbnzMkRpa0YNKnx51LxPyNzmxDGlMdpVeTxoO6BGVfjdMFM
	 8CGn7pJWme15O82ojul20jUCMNEAB78GB/5gICnjQzWrptD1IB50GjLCBMyrpwYrRGDOw
	 yVurtMZiXk2It/AIghQGmrRpDOxMuYZFeQyVx45JhwYqLmCIueBoNu7LLeljnI6+jzfV2
	 cAq+53h614fkZdOpXXIf1gCDZOmKPEdPwKKKG6765IWYw9z5wizanR8aT6EnEVO6oNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=TrZACg00;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.77
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazolkn19013077.outbound.protection.outlook.com [52.103.51.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4713A606A31A;
	Mon, 21 Dec 2026 10:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4713A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=TrZACg00
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AsUAdJdMnbMz65I0E4DE/t/d7etXFu3buol+RvdZFhSYtAUFr12SPvuVfJS4IuyQYPPqcCVulK0atB7Q8kVig55JQ2usZu9fFxkZSHCVs8ZN8nuMV0D3QiDgUS+Q+61JAN9Elt29cKz2KkpL+/554v5x/fTXOApL2O9rU9mCTUgTHSN3QQgydkxsq+T/kPVu41dJVwTn8q57hB2P40m6+8wBj7ZK1eUPcePYolzHQEAp4dM5M8t+ws5eMz7+5juHoUgPXrH8CzPmF5jQc/MslJTZ7x18ryCwjU23TGicmQoSjWV7KofW8OVYasz/3q4XLo9wcSKTd/6rkZjzYSc1GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cnfEWxJZHBXWZdy3CneUI/2T0LfNXRHVnCz8hNbCEOI=;
 b=xx1d66oWwF7HMDy3qLrmAEAyGLgQc3eusJqrSpWoGH2INaSyoVVdijpd+l+8KgoPZzoJBYdNR89PQqPG3IV6ysjiWPAz77uxAF4NAMxa/gJFhfPKSJuCUWFM7d/FJV+0xUbJyIR4DCMU1EYzyMkRh2kq/Z/GGI2bzMpvLjfpmXX4eBJPbyzaw+4OHFcFO3b4YG6hhZALexqYG0quSlXGCiwhHXF9ev1pBRQJPq4zPwgHBZkn8U5BQlvN5B3xuf+gwqHItJ2Vp4eTYVi0g0xr9uWq7wICnINn2WqkYd5KX2KFgR4DT9GLFw9FgGfR5PKZF6Q5L5WTL4gmNK9Sjmpp7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cnfEWxJZHBXWZdy3CneUI/2T0LfNXRHVnCz8hNbCEOI=;
 b=TrZACg00HARfQ1sDu7LJ2ENgBCR5Q3g5IgZ7FxjAKKlTGlXLLx2gOiM9MbpCWmQJzXi+tSKetXXO60A6Z+XXxlzAZp1nLybxYRUO63MXn//fg9yxLjmNSz1XJvUC1RoPITX37wRobTMSotqIH5Pi+hVM/WRuRoTd7znczi5neamxKVX2X0dPZg4VGyjxUkDXPjQ9n4xAoul+UnpRC5b98NQv91zmo0Lq6A3pd0stJA5RUC3vYMSb/OE58FJoQ2KJqkLPgsbl2zG/fMNupz3EBYKgAg816mTZdpYfG2G+pmNJE0XArmthWRjlTlwPARGknPTK7hK3F8RjIZrJZcRwRA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by MRWP194MB2929.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 21 Dec 2026
 10:12:01 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:12:01 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Sasha Levin <sashal@kernel.org>
CC: Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn
	<willemb@google.com>, Eric Dumazet <edumazet@kernel.org>, Neal Cardwell
	<ncardwell@google.com>, "David S. Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Thread-Topic: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Thread-Index: AQHdjynqMUQb7Tg880W3oHjB3DqKKQ==
Date: Mon, 21 Dec 2026 10:12:01 +0000
Message-ID:
 <DU4P194MB29710A8A79BF1334E5C887FFA7592@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <DU4P194MB29711C194F8159B8FFC39508A75C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <2026-12-19-1-daily-reply-0006@kernel.org>
In-Reply-To: <2026-12-19-1-daily-reply-0006@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|MRWP194MB2929:EE_
x-ms-publictraffictype: Email
client-request-id: b3b33f1e-3d2f-4657-b1d5-1d7cf02764d6
request-id: 4ace5b89-d78f-4eec-ec27-08df5f4adac6
x-ms-office365-filtering-correlation-id: 4ace5b89-d78f-4eec-ec27-08df5f4adac6
x-ms-exchange-slblob-mailprops:
 ScCmN3RHayHq8QFbWW6Ra03gxaeZK6u4XwmsSA4KTkhELFtrQX+9rnkEVclTCMF7DbArljG1vF5/yz9/7s+pOR7aEuyxLClp+AyrX63/zJAjEoPGUwCbXIuLe4rdT8PLY/cTE4ASGnKF9bh1WF9xjmi6zH3k34C3qHF3w/U0Xa6GIJmdn6RQCPEn8ORe5wHvYIKUcuAKFI6oIWMF0KkQvUlcsWJoV6EyuxOQEJwLchL0ioYFBAJDs81ozTApC5Ha7latGlg4avQZuOwrXV4R3TleExfM3r2HZNhJGiR+CzTS0MRnn/UvDr/6xH9i6Efw1POMmYSVWucpFWGt8OnTIxfD+KWnntGTSlNMPIMhbtNlsTKphRqh8YXpnSb4lObUc4lKN5v6Ku+VMigY/dW1e2vqvjOokXqsG8TpuUrrUJuwti1dRO2obOBeAWCt1uMHhg+zGBOYpi3zyeXqdNYt9HlcMhU/fK7R67gpupc7dYTIIjbWd8KmdR/9kmfm38VxLIty1sRzWsSMx69sDXnMGGhzUdKDxtzM/wqZJA/9/wCkpuVt1dfh6BppN7UlKWb0XM8kOcfFMIdnuFpMlH/GzVGpWtWKFM3svuh9RS2L218S3j323/2Ac+zG+gT62dzJn1UTYMcjMbPzn2gynPJd4rzPcRp7Uy/WnE+XKnCVaJumXw06TsoWcR2CekV5kHe0iCa2yXWc1NxqoTcSYrxUKsw1txfi6KMV+quoIcy1G1E=
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|55001999006|24021099003|22091999003|25031999004|24121999003|37011999003|4140399003|25010399006|51005399006|38102599003|31061999003|19110799012|8060799015|8062599012|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?ZkE1SHNnN2RuV05WcG8yK3BDaUFTcXhnNHQ2YlpndXprcGFuTFBXUFlVTzJq?=
 =?utf-8?B?UldEZzRrc3R5YnZVWE1SUUFleE94TTdGOThyQU5PdnNxRkxIY3IvTVgyS1M4?=
 =?utf-8?B?Nlc5VXZLQlFyeVJHa1oyNmx3YW9YSHB6ZzFxZEZoZThqcVY4bDhETnlTYkNR?=
 =?utf-8?B?OXZjN3hmd3RWVkFyMXJDc0pQYnlYaERVYkQ1dDFKaWx0ZjFlNWNXbUdFdHN6?=
 =?utf-8?B?KzRpcTZ2YjEyQ09TaFkzb1dHRFBUVldtaHBuS29Rd0w4bitDMkltS215emt1?=
 =?utf-8?B?SXZ2OGZBUVhIUjBmbnUvWlNyMWZMS3RocGszTG5ldlJSSlpHaFhyakdiQjZ1?=
 =?utf-8?B?c2F3SlBwN0VsYnpESDMzNk4zWHh2M3M3N213WVpKblRTVUpWOW9zKytONVdR?=
 =?utf-8?B?TXNGVkF5b2NEand1K0NMa2hVNWpMQkNMalowV0lIQkRQaVhQWGtJVHJ5ZUlC?=
 =?utf-8?B?MEtaN0JPRmZ2cEUrbGg4b29jclh1YjlJRDNHSVZyN3BCOGVKV0tZOUZnTko1?=
 =?utf-8?B?NFdvZGtyc3AyK1hOSnBtVVZ5eGFZeXNEVE4zTFppck9Rd2x2K0c1aFNqMWFt?=
 =?utf-8?B?QXFWN2RVdzh3VkFYSU1oanBiWDV0eVRhMFlBYXE0UkthdVRaN3hxWVlmVjgv?=
 =?utf-8?B?ZXN0MkxzbThDZnNLTjd3VW15UVZYQ3VRKzBGZHRKS1lTY0tCZGp5WHFEYmdq?=
 =?utf-8?B?VXJXK3RFek52SEFKZllxWnRrSVdMU2c0eFFFaHYzZXBrb0RrSzlUeDBiUDE1?=
 =?utf-8?B?OFByaFZWa2NSUDJvREtEM0JtdDAraHk1dXB0SVBuUUMvcjlyS3NwelFmVGIw?=
 =?utf-8?B?WFJkSXY3ZXU1QWptMjgvTjNBMTkyRlhzdDVxSkNMUUw3QVQ4S2VpTmZJOWdZ?=
 =?utf-8?B?VFU2U2FMUlY4L29UQ0tBVDlndytyRFBiN29lVHJBa2l0Sm1xeXc2cVVzYlZz?=
 =?utf-8?B?M1I0Nko4QUxZWHpKM29rWEtwaFhXYUhuTFNEWmZzMGoyRjRIVjFac2RaK0Mz?=
 =?utf-8?B?UUFXYmV0QURLWENtcmRaUjNJWnZ6RzhLbE0zMGdWUWhsZTdGTndGcTNXZXMz?=
 =?utf-8?B?MFJ2THNUOTZreCszV0dXYzVBQlRvaFU5VDFxeVl6UnZycXZtbFNZeWQwSnhQ?=
 =?utf-8?B?Kzd5U2VrS0NtVEJrY0cydTNvNGJ5SVg2T2h4TnJocWVBM0UreVcxbDJTN2tP?=
 =?utf-8?B?U0dqbmhCM3NrTDB1Z3B1eFRVRk5ZNGZSVDl1T0VWTTd3cFFjT1FSUEZTTWcr?=
 =?utf-8?B?VHB4b0grY2orMmduV21UdzM2TEhIY1diQU9LZU9QTm10Y2tzVkhmNVJJZWRW?=
 =?utf-8?B?eGh0MHNTcysrSkZCOTNpNTRXc3FCbUhYN2wvcU14bUhzZUlTS2Z6QTJheDNL?=
 =?utf-8?B?dVRtVUd3UVhrVkdBV0ZOdGJGL1FudnlHZmRLdjJiQWNMNmNzUmNnOVBTY2FT?=
 =?utf-8?B?VUNsNGxERGIvdm9RQjVvcnpvemNwTytub3RoMWVsd2E3SUJiRytpY1F3cGNt?=
 =?utf-8?Q?eiawy9m/Tj7keCg14DDeaSM66sU?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?blF0SDBiQXBtTjM2UHR4Q2U1SHk2T21NKzlyek5rM1dXd1V1cjNoVmF5andH?=
 =?utf-8?B?QlNvdXhnNzU2VzZKTW5ORnhGR00zSkR1Um83ak1VNXpRVy9yZGJtYTFXSnI3?=
 =?utf-8?B?UWFLTVhBcUdIRTFXWFBaRno2SmM1Z0ltYmNEcFh6V3hhb29jQXR2aE1OSVFM?=
 =?utf-8?B?dzlhamZMMGpsYjZTblFpQUVuSWU3S2VMMDUwaitEc2Vtekw1UmM3dnU0Q3VF?=
 =?utf-8?B?aGVtdjNWbnhkZmNpS0pGTlovYkVwZjRZM0p4aGROOThGSHozeVl2M3RMc1pK?=
 =?utf-8?B?Ny9YK1crRGVWdzJEblBWdjlnaWUzeTNtS2JRaG9xNUJkS0FhRmNPNFZhazU2?=
 =?utf-8?B?TkRTUWQ1UTlJZFVzOWxPdExhZnFIeTJiNnREMU43dXJHcW1UN3JLd3Ivb3pX?=
 =?utf-8?B?ZEpvNVVDdzBJckJlWEpWWU1ldnpvTTV0NUZ0cVpYNlVKVGR4SittQStwNmZC?=
 =?utf-8?B?RUZYYWw0amtIK21CZW5iY1Qwdms2NUhGTkZHaDlxL2w3N2VlRERlTGtBMzBr?=
 =?utf-8?B?ZHRsKy8xS1JoRFB3V0VnMng5NWVoc0U0ZC9YMWdXSzM5WDZaclRldWtQMkZF?=
 =?utf-8?B?cUI0R0huekVNcW5xdCtublkvb2k2ZWcvdTZxMXJleGJ4a1ZYQis3eFhFSHgy?=
 =?utf-8?B?VDJXb2MyYkdvWTU3YTkvR3ByS0M1VjFZOXI0SitGVmpLZHgyaGZMaXhrTDZp?=
 =?utf-8?B?L1VOeEQxQUFBWlVMdnJoNElmZURmT2NVRitvTEwvaHpkZXU1N1FmdnVWSlBs?=
 =?utf-8?B?dGxqcFhDcDJDYUJPYW93UHJsajdCMzZRTGh4cW5LNDhNSG5rMVF5eGRzVjZT?=
 =?utf-8?B?TW9LR3lVYStKL3Ira1BrKzdHcUNFYUlwY0FmZ1F4UURJVC9EakF2QU95UG44?=
 =?utf-8?B?aHBLVENGbU9abzJzVE5WaWlneW1KUDlCS3RtOXhEa3FtQ2U1K3ZKR0J2azBs?=
 =?utf-8?B?VVkxaHhPUVF1RkNVY2haUEZEN1R4R3d4Mk9yNU5JZHJYWnA0TFpOQjRQdmFa?=
 =?utf-8?B?LzE2SGc2b1k4a2RZT25VUW5tejJ0aXFaZHIvck9EV28rcGpMdElnVjFkbjZh?=
 =?utf-8?B?V0VQYUU0VTRDcWxqNmNRbkZDdTBtOFovZmd6ci9jWFM0MVZnWlJyZzhMdGht?=
 =?utf-8?B?SFJzaE0rY0VFZHRBdTVLK0RNdWI3clE0NnBMKzRuVGZaQU11U1ZFTUhUQ2dh?=
 =?utf-8?B?b012dHJacjNpVVM0OHVGcWMwK3dCQTMxK25QckZDS291RzVKVytJbk9kKzhW?=
 =?utf-8?B?Um5xeGFnT1lrZ24vMnlWaVYydmRFSnZEeXpwdVRCWEx5VkMzbm9GS01Na043?=
 =?utf-8?B?WmozSDFaQzl0d3Y4aDFyRHMwZDhmUXc3cVFKa2VvcXRvS0RIZ3lhbTZHVzBZ?=
 =?utf-8?B?Sm8vY2dLWk9PZjV6blNBMHJxeEwzREpKM1hEWVcxbmEyV21qQkhiSUZlUTUz?=
 =?utf-8?B?UmtjNFJaMkZ0SURlQjNGZkhjZVNWNFo5T1U1dEgxVnlWMFZSUHFzaXFod29Z?=
 =?utf-8?B?ZlVNdG9DZHhpQkVWbkVaZFRNRWc4MW81VGkyaE5OM2wxMmplbHJuMVpyOWVj?=
 =?utf-8?B?dG0rMXpVYzFBRXlVN01QMEpRMDJQQ2JWM1hZRytSc28yUkY1T3VYcEJ3Ui9j?=
 =?utf-8?B?SXYzcnF6K0dXaTdiMlZocHdLaU1FRnIwWnltbVB5MEZ0RlpXQ0JEVDQrR1VT?=
 =?utf-8?B?Z1ZlOWpJSUdQNWZmRTRqNE11Vy9FckVrU2NxTFFxcWNReExRZVJwenVIUDNa?=
 =?utf-8?B?YmJQMkJUYlhLKzFrd0NqVTRlLzlNVjM0YkoxbWdablpqanR1aDJrelVoNUMw?=
 =?utf-8?B?R1pMcG1yWmh6ZTZja2d3UFk4WDYxOTlNcFQ5VlpYbXlRd2wrZFAvYmo5RG5v?=
 =?utf-8?Q?ULEny2xrmme9N?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B68F68BDF2BE204C90169FBE3FFEBE27@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ace5b89-d78f-4eec-ec27-08df5f4adac6
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 10:12:01.2338
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWP194MB2929

T24gU2F0LCBEZWMgMTksIDIwMjYgYXQgMDk6MTg6MTlQTSAtMDUwMCwgU2FzaGEgTGV2aW4gd3Jv
dGU6DQo+IFF1ZXVlZCBmb3IgNi4xOCwgNi4xMiwgNi42IGFuZCA2LjEsIHRoYW5rcy4gNy4zIGFs
cmVhZHkgaGFkIGl0IHF1ZXVlZC4NCg0KVGhhbmtzLiBDb3VsZCA1LjE1IGFuZCA1LjEwIHRha2Ug
aXQgdG9vPyBCb3RoIGhhdmUgdGhlIGJvb2wNCnRjcF9hZGRfYmFja2xvZygpIHdpdGggdGhlIHNh
bWUgc2tiX2RzdF9kcm9wKCksIHNvIHRoZSBzYW1lIGFkanVzdGVkDQpiYWNrcG9ydCBzaG91bGQg
YXBwbHkuDQoNCjUuMTUgaXMgdGhlIG9uZSBJIHJlcHJvZHVjZWQ6IFVidW50dSAyMi4wNCdzIDUu
MTUuMC0yMDgtZ2VuZXJpYw0KKDUuMTUuMjI1IGJhc2UpIHBhbmljcyBvbiBib3RoIHRoZSBJUHY0
IGFuZCBJUHY2IHBhdGhzLiBGb3IgNS4xMCBJDQpoYXZlIG9ubHkgcmVhZCB0aGUgc291cmNlLiBJ
IGNhbiB0ZXN0IGEgNS4xNSBiYWNrcG9ydCBpZiB0aGF0IGhlbHBzLg0KDQpUaGFua3MsDQpKYW1l
cw0K
