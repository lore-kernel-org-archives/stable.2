Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.76
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798882816;
	b=3ae7t+zFIdxjDl5Q155Qylu6A0AtWriUzFS8nnGuu9o7oWNv94AL84Q9v/TLU+1Vaq+f
	 dHDnqT0Xmrog+yd4fLxiHJcVClP4TCisWGjOtZmt4B9MsKCK7U5Frbj+cHg/TINx2A7ap
	 uBq/BGk/bE8rtOmMPBqQoEkZGJWKSKjYmy96k452/c6M+l2TsdfvOCCx3uFm+1LlwStne
	 rK1hLKewrrI5HHVfM4JuWsj6nXJeLRXUCcWnelPmKL1L1e3lPTiVcrISiMmTt3eEMX+dT
	 R8yvB3iwzVDSM0hp8ABzBq0TCsnGIkiqOGOFcQ8XPe2n4vk2lQ6lroq39xobwJi3WxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882816;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=lSRixtAN2/DqnOWVSfUsoMJMS4FH0jDE4tywB9yp868=;
	b=4lToZGw6n+KPj+CPGQhPcNlk6dTfUpNDHAVqZc6bsZbDL6nOW2M3NtWiI6nHW7qNuZ12
	 osBsn7I0u1+/cveEU9o6B9AJThztHXe00pP6OUy2s/JWSH6j/vIQyE6CVpPc3pWNT6uFa
	 fuUuL12F+NfPLwEY3b5k3opNjBuboxl7gUynKr1hTVYIepRRWz6ryzTYnE49NLyQV00Vm
	 kxumWjBgMcdPTaPfyrUGGTxZTy8h5xM6y5KzaRsukuEyCmxFhT0CPV/vnAieVX1bFmbhL
	 67m9zuRKDqp/ZkkbrDQCdWRKIySoFqbCcP/8mXeNIT4RHwqlds5fLJVXwRKx3s1+SoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Zhjfpknu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.76
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013076.outbound.protection.outlook.com [52.103.46.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2809F606A31F;
	Sat,  2 Jan 2027 09:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2809F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Zhjfpknu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uiriwilj41loU1RY8+FXOVtRpB0kHdDdWwngXiHV0vEhZgh9ygAl1sDg3Ym2NWXD+k5+9L6HgOnt4dvVn+CIhO9za7BTTyOXuxIWy+qNRdHGZCMs0Kq5VOEu1TnMLErVlydQ+6YXrlJezHBn7iPAoEQdi4cBL8oqHPK5s0u0j1R2m4CN/kWN0a7ch4yOrXVUGDzCo8V3XdYJhPQCoFjaQ4uzQTC88E0O7JYyj2jcOF8FTL8TIsoXHsgvJKmsw9oY144wGIhEeF2eovna3xwmEweMfdZz/ETv2OGbYk5PoN0Rnnk3AJx9Zz2K24FwSNLlzPF+t44KTZLkQwzOvfs3Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lSRixtAN2/DqnOWVSfUsoMJMS4FH0jDE4tywB9yp868=;
 b=IecH4CjS7EnRTmUEiY9IcrPQ1DoC4QdxPmuJpNmE7Wb0MSEKZwDf224eejrABg5RxmkqfXMtsOeFAOhiSOFhTzXXQEXLig51zJ5q5Y6FxT7QTVZjs//n/MbOJknirRGcrNmfnLzUc7EZoMIVkqJjDN7UHITXlf4Jm+PETzeNxluzKUEef1x/LOGzgA2kxFA8fN5/R2Cftqawu0H5lgwW2zfheLR2Op8t+1/fl5uKKZevF89PXmi/NeyxdWdV59k0HoUW9xK5vOAY6lO9mk2KrMC2NMjTgYeyjz1A8aYCkqGY1j4l+2A9BtbPKMnwhNiZ2MDw9BG8Mtjh+bNzDiUY4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lSRixtAN2/DqnOWVSfUsoMJMS4FH0jDE4tywB9yp868=;
 b=ZhjfpknunRGTnZeZf610nvOJAfI68BOpKTCFyTSMdJ0ewuABRjqNVmbVplHKFnZvJRgyTLR9SBbJSMrDziVVSiXedhKogSra5W0L7GzN/um8CQADtvc14R6nEm5qvAZNKsxkvI+7aFZQv2W4/zKSAwJFWEdhwnRyPT+hKM1fprcStJ3pF6mb33G8/ACOINN6Qbf5BIgA8AbO4GQ5NUEyjnC0sBJzs264d5ZBwE8VdDeYO/W30jZ+Y1NYTGlmb5rCDOqjNkcsb5K9asSGpQRyWRXun2v1wOAEO6YOTBbvqcws93CKwktwDxFGb2F18DtvMTm3c2wPq22rwRLvIKSjcA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by FRWP194MB2782.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 2 Jan 2027
 09:40:12 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 09:40:12 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Kyle Zeng <kylebot@openai.com>
CC: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li
	<dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>, Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>, Yue Sun <samsun1006219@gmail.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH net] net/smc: prevent TCP from retaining freed
 address-family ops
Thread-Topic: [PATCH net] net/smc: prevent TCP from retaining freed
 address-family ops
Thread-Index: AQHdmp1DofvZDVzR70aEtDmkRp6WTw==
Date: Sat, 2 Jan 2027 09:40:12 +0000
Message-ID:
 <DU4P194MB297154611C4BC86B97AA06E7A72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20260928213153.36141-1-kylebot@openai.com>
In-Reply-To: <20260928213153.36141-1-kylebot@openai.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|FRWP194MB2782:EE_
x-ms-publictraffictype: Email
client-request-id: a1c213ef-6078-42bb-adbe-61b552fe4b88
request-id: 166332b9-f2db-4f99-10dc-08df68b465cf
x-ms-office365-filtering-correlation-id: 166332b9-f2db-4f99-10dc-08df68b465cf
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|22141099003|31061999003|8062599012|38102599003|8060799015|55001999006|16051099003|25010399006|4140399003|24021099003|37011999003|15080799012|24121999003|25031999004|39105399006|22091999003|2604032031799003|261223233016899003|12091999003|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?SHZ0YjlYdlhMbElzUWFaQitDa3VDU3FjdjJKSk9pL1RDQTV4NzQrOWxDWGp5?=
 =?utf-8?B?SGxiUmRuWjBQOUkwS20xaDRCMldlVmt5VFp2bE8ybXQyL1BrektCbTdDWWpa?=
 =?utf-8?B?VHo3aXZjeko2czVIYmxIY2JGRVphYjM1eWJWZXg5M29ta1A3MitrVDgwVGhj?=
 =?utf-8?B?Rm05aktBRVpBejlPZFZMRWFKOFh6ZnRTdHVLV2xwZFJRV3hNYUVvblREZ05C?=
 =?utf-8?B?aWNqWG5qUStRbGo5aXYzelZweVJmRDJ2VDBzY0ttV0owQ3RQaU8zbGdsbkFY?=
 =?utf-8?B?S0JxdU4xM1JRTnBxSlpCM1lhV0o3YkxYYzhaOFpleGdsY3daOW1CKzFaajAv?=
 =?utf-8?B?RHEvUC9wRUtzMzliUEYrUnNKQUhDczl0ZTc1SHI5MG9RcGFqbUJNZWlEUzky?=
 =?utf-8?B?bUFkZW1rZnRlVHRCbzJibjNFZmNTVWxtOU9OdTE5UHVxWjFaL01NRkkvL2V0?=
 =?utf-8?B?YXVXU1RENGNZZXdCQUJlbDhFOXJkckg3OWQzRngxeWR5VU1wMzN0a0xVWXhS?=
 =?utf-8?B?YlhaT01CL21DK0RxdCtzdmxUZzl5MzZ0c3c3eTYrU1ZuOVRqekQyd0U4WWZB?=
 =?utf-8?B?YUw5bTJBY3BMTGgra3pHZWp0UWltNkJvL0xCNURsTlJOQ014UXN5ZldNQ05l?=
 =?utf-8?B?cHltN2tSbGl6ZFBTTnNuZzBmclExa3ZjUXdWd1d0a3FUT2l4OERPQXYyektJ?=
 =?utf-8?B?bUZSQk9EeXcvSW9qc2dyNDRrUVJtRXUzbHY0TnhMcFRMb0dwZ2JaZ05UL1k3?=
 =?utf-8?B?N1JFcjEzUHNqVEYvUzdtZi9OWHRwclNKbGJXTENzUEhGczZVVk1tbTRObEVo?=
 =?utf-8?B?bnluNDBzVXZza3Z4R3lxNHFDTmNIeVlwelhPWkoyN1p1YzdFcTFkSWNTSldF?=
 =?utf-8?B?eEFIZmtGSjVNRmV1Qm9YcldncUVOYndza0dsak9jOHBhUWtuTTd0N2lXQ284?=
 =?utf-8?B?N1Y0SEpveDFwOW5tQm1BWElqUU1lc0ZJR2RueExIYmVMSkVMQkhtT1lHSVQx?=
 =?utf-8?B?a0ZPay9XRWgzUW5HUjhxdnhtcXJya2srZjZNOFVYMXI1eXh4Qk5HaTE4Wmxx?=
 =?utf-8?B?TWx4NS9MRHB4TlV3QTNiblBTRHBucEk4aDh3c1BkTUdTbzZpeWswdjJPWDNp?=
 =?utf-8?B?cEJsWmp1eDVRZ3RBalI4SlVoRUlNRDMxOFk4ZDNsSGJEL3dZMkpqUW02TXZq?=
 =?utf-8?B?Q2ZwRFVsTjMvVzJJNkUwRktSVHVWWDlsYVgvUHcwK2MwVEVlbGN5YmsrZ2My?=
 =?utf-8?B?V3JiZ0wxd3dvL0V5TFJOOWxpb2dpbENpWE1iMTQ1R1pzR3YvOFlsaHd3VTQ5?=
 =?utf-8?B?WnJHZFNDZVhHelNpY3FqY3ZOSDRWQm5ZTXdwaEIxVnBkTmMyT1Qzc0VYN1JS?=
 =?utf-8?B?a3F5OFhtZDJFT09LQTFwRlFCcEtmZU9scW14QTd0VUdXdE50NXdRZWNVdExi?=
 =?utf-8?B?c0NQMk9MYjVnd0tib1ZoaHFDZzRqSjkwYjVHSndhQ1ZPMm5ObXdSbnNjVHFY?=
 =?utf-8?B?R3J1QSs5MXc0QjhQL0NYeG9DRzBHOU52MDJOZlVWVzhpaHFJay9xOThTRUlz?=
 =?utf-8?B?S3hIdU9vbWw1TEtycnMvVVFwSFdxK2FjNjgvUWhnYU1tbFcrUmZnWEorTzFo?=
 =?utf-8?B?emFQV1BsSUd2UWFMRFJ5SVVZbE5xTHI3V0hBcUFyL3BaNzFLVzFmM0o2VDA2?=
 =?utf-8?B?V2JVUGh2NDhUYndKSnJ6VVk3d21TVnY3Z3JCWE14WGVaWUJVQU0xbXlBPT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UVhCUzZvRnYwVmthWTEvZ1dZeGhyZUpidVF4TzVMMEJJVXNPT0JwSGdCZ1dL?=
 =?utf-8?B?MHVoS21vcXcwZVpSc0sweGVMOHdPZEltL2pMazU4YTRSdFF1U1lRbjNWTmFS?=
 =?utf-8?B?aHRPMjVRRmV5d1ZKZlJDbHI5Yi8rNUtVampYTmF1WTNCL05ZWEZhb1F6aW15?=
 =?utf-8?B?N0JNV1pmWDNkNFRKWElLTTV2dVBUODdUTURaUlp1MFZaM3U2ZW1PQXE2UTFR?=
 =?utf-8?B?cE1oNU81RGh0MlQwYnpjdnB1SGhTeWJFM0xMSjB6N2dzNUZ4L3U5UWZTZk5t?=
 =?utf-8?B?aW1TYjNJNjZzTXBJNU9RSlBQbFdrUEljM1pHVlZVVXZZbTBhcGxsRVNYQ3V4?=
 =?utf-8?B?d21JeWsyaGM4RDl3VERHZUY5MzBOWnk2MzEzODhJZ3RSdEI0ck5uRCtmN1c4?=
 =?utf-8?B?WFhyZEdvWFZPL29tVjJNOWJOcFhLU0l4ODltVGIrNDl1NTRFNGl1dG5qWWlU?=
 =?utf-8?B?ejhvOFA5bDBtVnFyTmtaY3lGUDNES1RFK2lCZjRTdjJPVC9ZNklqalR1QWVs?=
 =?utf-8?B?VWs4bGVTNFZFRWRmek9DVkZSODhlUmFpZ0M0dGNNN0Nrdk1MdWpFdSt6SnR1?=
 =?utf-8?B?Z2hPaDZacTliN2ZCVmthNkZyMGF2aEZCQ3AwMy9QSS96Qk1wMXZqM0JOemRI?=
 =?utf-8?B?Y2l2TU5GaUNSY1V0TXhLTUhpRTc0SlhYYjVhUjVGbWpoaUZiNkx1VWozeWlQ?=
 =?utf-8?B?Y2w4Qm9uakR0T3ozT2pyRFoxeTJYRjA2ZjNZQm83eElGVStGTG8rQmNDZmxa?=
 =?utf-8?B?d241a1Z5N0s5K1VITW9KV2dVeXc4ZlhBZmhZeWdmSFZjNjZGWjA4bnZZSTV4?=
 =?utf-8?B?bkdJWXhaZlFmNzVrWUFQQUhybnlnQ0hITXJUdGZBMzRZb0VYUVkyUjJOOVZr?=
 =?utf-8?B?NUpoaUJzQ0h5eGYwdGdzVWwrKzZKYXYyVUV3YVNEd3Q4VTRkQ0I3dmhCNjlp?=
 =?utf-8?B?MmJXUTI4OW1RMDBEbmRxTTFNdmpRb2pxVGJ1ck1ESVJ2K0hqSW9vZW9YRnRi?=
 =?utf-8?B?SHprTjBIMlNvT1FUbEVwZUZJWTY4U2U4TmlIQ2Z3WTFOTjlvUk9yMTIzK2h6?=
 =?utf-8?B?bEpwWUdDNzc5eFdSbjB3aWVFNHZzL1YxQlJrY05NaUFuQUF2U2h3NnlWRDJo?=
 =?utf-8?B?c2JZRDJRYTRhU2l6aEg1YVRDdE56RE9FKzcvSkpoSEdTMGNUYzErNTRMcnky?=
 =?utf-8?B?aVNEc3Ryc2JjdE5pdlN6andaWXBTVStTanFtMUJOS3ZQeGtJcGJ2emJzbFB6?=
 =?utf-8?B?QnZ2V1FNdGlLWHQzRmhMZExLVTV2MTc3TmZmczYwcndtOC9zSUpqN053TEda?=
 =?utf-8?B?QkZYb0N5RitBRjVaOVlIbW5Ra1M2Sm9rTy9NZlhlcG94MGlkblRrMGxXdjB4?=
 =?utf-8?B?UE8xQUVqMldaSVVyc1EvWG1HNWFwWWlCTEdsbVIrcmYvbjZFTTJkQmpRazFJ?=
 =?utf-8?B?ejEvVDBQRWJkcUhaSFdRTzNSWjV2NHRsRWZmbnM2MjRubklrTE1aVTliSTUv?=
 =?utf-8?B?ZGU2Uk1rbHhUMXFpM1ltZlFoZ3VHYWY3N2E2bVU2QmdMbEM3R2RmZ1lzN05H?=
 =?utf-8?B?YWRraVQ5SlpGbTlYWW5UQncyS3FuSXNTVlVIckgrZzgxdk05QzVkWFhUVENr?=
 =?utf-8?B?eEplRHpYbjJ1NktmOGd5anVsSVpJT1BNRFlkMTJSamNnWFkvaEo3bk5LdzJU?=
 =?utf-8?B?ZWw3dHBrWm9EMUhJYzNpejA5MVdzT0w0Y3k2UzViUG42V29MMGM1MW5QWDBQ?=
 =?utf-8?B?OVY5Y1RHVHRHNTI1elNqY1FqZXVtL0FGYjIwekE0WWRqUlNsVHFpM2J1RU9P?=
 =?utf-8?B?alJkTGczcFQ0STN6cUJxVmVNYUhuZEFkOHZicC9tMnFKL1piT1ZVNGkraVoy?=
 =?utf-8?Q?UVsGIUzG0HqSM?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <19558E74A375604F8A19E6AF464E2E35@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 166332b9-f2db-4f99-10dc-08df68b465cf
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Jan 2027 09:40:12.0835
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP194MB2782

T24gTW9uLCAyOCBTZXAgMjAyNiwgS3lsZSBaZW5nIHdyb3RlOg0KPiBSZXRyeWluZyBsaXN0ZW4g
YWxzbyBzYXZlcyB0aGUNCj4gU01DIHdyYXBwZXIgYXMgdGhlIG9yaWdpbmFsIG9wZXJhdGlvbnMg
YW5kIGNhbiByZWN1cnNlIGluZGVmaW5pdGVseS4NCg0KSXMgYSB2MiBwbGFubmVkPyBNYWlubGlu
ZSAoNDI4MmNhODkzMWJiKSBzdGlsbCBoYXMgdGhlIGJ1ZywgYW5kIHRoZQ0KcmVjdXJzaW9uIGlz
IGVhc3kgdG8gcmVhY2ggYXMgYW4gb3JkaW5hcnkgdXNlci4NCg0KT24gc3RvY2sgVWJ1bnR1IDI2
LjA0ICg3LjAuMC01Ni1nZW5lcmljKSwgdWlkIDEwMDAgd2l0aCBubyBjYXBhYmlsaXRpZXMNCmFu
ZCBubyB1c2VyIG5hbWVzcGFjZSBwYW5pY3MgdGhlIG1hY2hpbmUuIFRoZSBzbWMgbW9kdWxlIGlz
IGxvYWRlZA0KYXV0b21hdGljYWxseSBieSBzb2NrZXQoQUZfU01DKS4NCg0KICBCVUc6IElSUSBz
dGFjayBndWFyZCBwYWdlIHdhcyBoaXQgYXQgZmZmZmQ1YTE4MDBlY2ZmOA0KICBPb3BzOiBzdGFj
ayBndWFyZCBwYWdlOiAwMDAwIFsjMV0gU01QIFBUSQ0KICBSSVA6IDAwMTA6c21jX3RjcF9zeW5f
cmVjdl9zb2NrKzB4MmIvMHgyODAgW3NtY10NCiAgIHNtY190Y3Bfc3luX3JlY3Zfc29jaysweGQx
LzB4MjgwIFtzbWNdDQogICBzbWNfdGNwX3N5bl9yZWN2X3NvY2srMHhkMS8weDI4MCBbc21jXQ0K
ICAgLi4uDQoNCkNvbnRhaW5lcnMgcmVhY2ggaXQgdG9vLiBPbiB0aGUgc2FtZSBrZXJuZWwgdGhl
IGhvc3QgcmVib290ZWQgd2hlbiB0aGUNCnRlc3QgcmFuIGluOg0KDQogIC0gYSBEb2NrZXIgMjku
MS4zIGNvbnRhaW5lciB3aXRoIC0tdXNlciAxMDAwIC0tY2FwLWRyb3AgQUxMIGFuZA0KICAgIG5v
LW5ldy1wcml2aWxlZ2VzICgyIG9mIDIgcnVucykNCiAgLSBhIGszcyB2MS4zNy40IHBvZCBpbiBh
IG5hbWVzcGFjZSB0aGF0IGVuZm9yY2VzIHRoZSAicmVzdHJpY3RlZCIgUG9kDQogICAgU2VjdXJp
dHkgU3RhbmRhcmQgKDEgcnVuKQ0KDQpUaGUgZGVmYXVsdCBzZWNjb21wIHByb2ZpbGVzIG9mIGJv
dGggYWxsb3cgQUZfU01DLiBUaGUgc2FtZSBwcm9ncmFtIGRpZA0Kbm8gaGFybSB3aGVuIHRoZSBm
aXJzdCBsaXN0ZW4oKSBzdWNjZWVkZWQuDQoNCkkgcmViYXNlZCB0aGUgU01DIHBhcnQgb2YgeW91
ciBwYXRjaCBvbnRvIDQyODJjYTg5MzFiYi4gSXQgbmVlZHMgYSBzbWFsbA0KY2hhbmdlIGluIHNt
Y19jbGNzb2NrX3JlbGVhc2UoKSwgYmVjYXVzZSBhZDNlY2IzNTY3YzggcmVtb3ZlZA0KY2xjc29j
a19yZWxlYXNlX2xvY2suIFdpdGggS0FTQU4sIDIgcnVucyBlYWNoOg0KDQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgdW5wYXRjaGVkICAgICAgICBwYXRjaGVkDQogIHJldHJpZWQgbGlzdGVu
KCkgICAgICAgICAgcGFuaWMgICAgICAgICAgICBubyByZXBvcnQNCiAgY2xvc2UgYWZ0ZXIgZmFp
bGVkIGxpc3RlbiB1c2UtYWZ0ZXItZnJlZSAgIG5vIHJlcG9ydA0KDQpJIGRpZCBub3QgdGVzdCB0
aGUgTVBUQ1AgcGFydCBvciB0aGUgcmFjZXMgcmFpc2VkIGluIHRoZSBib3QgcmV2aWV3Lg0KDQpV
bnRpbCBhIGZpeCBsYW5kcywgImluc3RhbGwgc21jIC9iaW4vZmFsc2UiIGluIG1vZHByb2JlLmQg
c3RvcHMgaXQgd2hlcmUNClNNQyBpcyBub3QgdXNlZCBhbmQgbm90IGFscmVhZHkgbG9hZGVkLg0K
DQpJIHVzZWQgYW4gQUkgYXNzaXN0YW50IHRvIGZpbmQgYW5kIHRlc3QgdGhpcywgYW5kIHRvIGRy
YWZ0IHRoaXMgbWFpbC4NCg0KSmFtZXMgU2F3eWVyDQo=
