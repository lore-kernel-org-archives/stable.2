Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797626712;
	b=SoegnZbt042tGht0JqNtpT19oHqlZjMe/UMvz/C60R1czhECGRTuLV5iHudQs6JgZpZe
	 tyhdsc/lBKDa12DSI2PONtFG0IMzOQoojgZxB5LbUgc6+J1ne7JYCvF4xJzc/vZqD4Xg6
	 JkVZQBO9QdIqYwI1VREeRcxe+Rk01Y8Xj0WxCWnPPO4KXYidc0LpcrdP8gGP68FRzGNQQ
	 YEhx4dkECQxlYV9I+xRknmFF02HwYin+EHkPVb7kemA9eWRlzVhbhlFyh84m3/QXULocc
	 TU6UPC3Z8H2STp766CvVdOSEFGado839WSwIxXEm8GilybrIHx42HdIbA8SKeyf/41w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626712;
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
	bh=F3P5i0B1U6Gg6XAM5wBROqzPUYbPi04FCHAApszXSIk=;
	b=qotnCI64l4hszeso1+NVZOgp+uzhyP3PiUSvAWvSDaV7BJhmxOs5LKNhJZ9DCsxgvvDw
	 Jhb9e0kbarJ8n2uJnzrUSbK6JVuuIaBm61yTIwuMr9233XFPKeCmlOCZ9P8BLstoViOqx
	 XXipaa6cQf5U5Il9dFvD3aJqC3dfE59IMDqc3jsCeaBr8afekeoQwInF/TqBNqL5GK5z9
	 KZ9FwRKi9WuR8VMLinUnIz5gTHS+WvCwmR0/gVY6wtp6OmjmTGE2aS7ST89WFGdonBReA
	 sXqz3B2wT5xU8P5ePiUpisEt3xjfipLw7nLMEmy4aSFKFWCWtl75UkwquMY/MjY8wfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qyhUh5h6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.80
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013080.outbound.protection.outlook.com [52.103.35.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CE2606A688;
	Fri, 18 Dec 2026 20:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CE2606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qyhUh5h6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qiYaLB6h/yl9w0Uv6GTYL0YotQFgEpmGB2zhyKeQAHXel+kZRySV3r/0z0RitqrypGvwk5saKP2Q1X5/B9yRb5XC6SdS4HTQq9DLAmJ4E6osQqxyJap+C9ItwYRDnSJJ+buG1ih6PaAyTvl4yqYgpGL2D6pXgOZ7Rlmq8b6oksr1DvjaI6Ey+gvkMaPP6UsMF6YNeQe7fAdbZLXM4Jl9VOIDg5CDwopmQZOrkf/pTF+2C9Ei2cbGn5EoOmFM4P7f99Jrgx9bZ7REyKvrBEvHwcU0St6bS7VCVSMxyCwZGBjMh1p+L7TfOTPFpZCiL5j1sUBECydCH7jjKZtIqUS68w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F3P5i0B1U6Gg6XAM5wBROqzPUYbPi04FCHAApszXSIk=;
 b=TkglgE50OyckiE2P12KlSWCTjVJqfGI9trOc/fhVV4o8J3DsdO2w3+IjR0A58RJ3AUomFGSevQ8cL+JaWWADRy0P78RJexxpgpyBi5bTTC25TBuZavOAqDIJ1p8PDmYNrX5I2urVwWy6D0iP15OK2nidBuq4c/pRnDo+Ql8YDetP10HiYPE3auOh1RBj5QZ1jJWu/jcFrtTaZFKyAhGK5GXxOgV2+QMwt+5nBGMNL+9gzaDX7G7j3+whiyg7Cf23quFGTpyFXHtGDtbzwDLH//cmg+TyBIpBdhpICLHLaO7WfDRqzsrD7X7Or1RwCcJB6AlzdfylBHRnsw3VDaLxQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F3P5i0B1U6Gg6XAM5wBROqzPUYbPi04FCHAApszXSIk=;
 b=qyhUh5h6cykocJulUxBkv9Y0MOWQyI6kPwWIl19LA3gmz3irPvvyxavuhT2O06AQcHxSW8jsUtxKPX6xEH0XUsV8aSZiUJj827oEc6G4WZejlrV4VlB40ruRuNmedzuzZ9yUWbWgB/071VpGWgml2f5NaR0T3ukCPX1AOZUMGOBiiZTAfVjbJMPQVt9U6YqcIMQ4Gauqlc1gzlXLYXq0qj26ASpMzB5qg2dojd5kFXZk8IGS349F3EM/izi/FRbQlPRHoKu4rIgpj7XxZXpRA9gkOh/yVwxvN8dEWwMcIzi6pDraY+WfHTQ0/y1QI/znWpf3Z1+jlvc9owGvrnIzwA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by FRWP194MB2866.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 20:45:09 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 20:45:09 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
CC: Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>, "David S. Miller"
	<davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Thread-Topic: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Thread-Index: AQHdjzCrMUQb7Tg880W3oHjB3DqKKQ==
Date: Fri, 18 Dec 2026 20:45:09 +0000
Message-ID:
 <DU4P194MB2971A0F38353B98728CD4BACA75C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261205112906.1410872-1-kuniyu@google.com>
In-Reply-To: <20261205112906.1410872-1-kuniyu@google.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|FRWP194MB2866:EE_
x-ms-publictraffictype: Email
client-request-id: b66829eb-beb2-4290-a37b-0697db055288
request-id: bf2b212a-1ff9-4dc9-1b21-08df5d47ce6d
x-ms-office365-filtering-correlation-id: bf2b212a-1ff9-4dc9-1b21-08df5d47ce6d
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25010399006|19110799012|8060799015|8062599012|31061999003|38102599003|2604032031799003|37011999003|24021099003|22091999003|24121999003|15080799012|55001999006|25031999004|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?cFJOQlVtSS85bklXM3ZmTW5tMlhJTHFSK0N5TU5mVUtPVUlyUkZralFqeUFz?=
 =?utf-8?B?NWZ5ZFRDODFoZUJrbThZeEhGMEltWnFiZEVabTBTN1JsM0dmNWNZQ05jeEU1?=
 =?utf-8?B?cEpTNFp0bmNKK1RReFBRRGdZZk5JZ1cwZ25YZkZ4UGdtQTZmS21aV0FUVG9V?=
 =?utf-8?B?YWlodkZpcnQwS05lSUc3b1NEeUxjZURzODVQd2U2OHJlbUxPbldzSmF1d2NI?=
 =?utf-8?B?bDl5cXNWbDc2MVByYWVVWmREZDIxZUgzWXhFSFJFVFNEVjQzSFVyYVZyREZo?=
 =?utf-8?B?UU9Ocmt2dTRnQ05oSnhZaTJ5N3QwcENsSW1PcHcrK1UrUWhGakpYbGRseFhC?=
 =?utf-8?B?VkdmeWtwWW9EUVlzWmlnNVZIRktjNTB5bm41cTlzM1JvUHJIQk1LMHMxYmI0?=
 =?utf-8?B?ZWs3L3djZ2RDTEN2RnJ1YWJaOG9CRWpWMWZTMHV3Wm4rVThCeVd0SzFWWjZt?=
 =?utf-8?B?NzVlSHN1ZVRPYUNvbi9vZEw1WGZrMys4RHF3V3pCb2pGblRITW9hVWFGVHZT?=
 =?utf-8?B?aVovQVZyb3NCdUdCaFF2R1VHK1UwWVNZVW1iMFE1Z3pvd0tic2ZrZTVUOGlG?=
 =?utf-8?B?bTVydXgxNm9acVJtRWplYTVaUkwvOUhMU25lclA0YnpuOWV0QWUzVXBXR3Nq?=
 =?utf-8?B?UklSQnBRNkVscGdGZ2Q4b3dDZ1VIVEdsb3RzYXErUnFNajNiU0UwSjFaNURY?=
 =?utf-8?B?ZjJDZ2RmSGNoaUZVVUxyblM2c3NlK3ppaEljTTYyUkppbE1yV2hxZCttUHE0?=
 =?utf-8?B?YnBrTEJCWHdQeUdWRjRwbmFPRkhGMzlzeUFhem9FOUROMEU0d3BiNUVvSUlq?=
 =?utf-8?B?K3JDZjZaS3A3VEwzckNPTWZPazcySmJWQlFXeFVPbmpxNzIzcnJiV2NlZjV6?=
 =?utf-8?B?WlU4NHFNV2pCRDVvRU15M3VlZW9QU2N5eFJCcG1xdDVCSHZ0OWpXTVFKbXpk?=
 =?utf-8?B?S1ROYUxvaElRb0FQZU9HbHRsOERZUnVHc29iRGlrY0xhVnVsZUVHTjhNL0E4?=
 =?utf-8?B?cSs4NU9seC9jMVVMb2tOMjl0SWxUWEpMTHpnaFZFMXoyci9yZURtbmRNRnow?=
 =?utf-8?B?S0FOMDJCVGQrai9WZEM5c1Z0WlRUc2xHWG42NUdiWFNFcnZtdGF4SjdGSFMw?=
 =?utf-8?B?VmJ6WVpzVXJoalN5S2sxNGlkMnNYUXVEcGJ5ODBPTlNXVVJ1UGtHSWV4MGll?=
 =?utf-8?B?ZjQ5NXhzeldZeXBXeWI5b1R5ZEIrdzFUYkVPbVloSjhTWVJsSW9hNWlSL3hB?=
 =?utf-8?B?T2ZhMXJXcE9FbEpUZ3NKWllRaVhJWklYbzVhRE1yby9SZ2l5cnJ5Ums4ZFA3?=
 =?utf-8?B?Rk01Z0pNZFJUZUpvRS9EZE02S0lpcmwwc3Z4VFBVcHl3ajBBWS9RcXN2Vmty?=
 =?utf-8?B?WkpwMVlOcS9FSzJlZksxK0lndzhjVHRVanRsVkk4eDdQbGRHcjFzS1JpZndq?=
 =?utf-8?B?UUZwY05UZDJRem9LRFBjNmxlenl5MmNsVHYwV1psMHhlWW80TjBuNnBOMitZ?=
 =?utf-8?B?NW43TzBBTml5eUx6aEVZQ2ltSndFVENic2E4cFNHSUZORVp6aGNlenpkQ251?=
 =?utf-8?Q?lVHRKy/WPGT8bRkqTMWNUuKhg=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?emNyZXpQd0NCMER4QVpheTlESGp1aEZ5WjFVYnR2MHlMZ0ptaCtPUW5jQ2tW?=
 =?utf-8?B?ZFc0RFdiTis1Z051eW5PRnNVY2xTNDFLT3RhWmYyZ3BmZkVQNVpEWjhjRjdV?=
 =?utf-8?B?TXVuK21uWFprUDRSSDdOWHQ5UWZ3NjlGMmZqemFNQm54N3Z6ODYrbU1pYkkz?=
 =?utf-8?B?S1RkUmZuYTcvRVRiS3dNcnMwSU5uVnlGNmMvZmExeENqYTJaVzR2eVZJLytM?=
 =?utf-8?B?NXdCZENnNzdvYUt1N1ZpNmhTS00vWVAvTFVRRTZTcnMxUHo2REptWDNzb2x0?=
 =?utf-8?B?YjU5OS9MMk1QNGtZVjF1SmpaaUsyL3FOOTR0cnZydEx4dHFLYVlqTGN3SkV6?=
 =?utf-8?B?VlFyT3JOd1cyd253UWg3UFBIcmhNSllLWklWWjgxZ1JXeUMzeHc2Y0l5Y3pp?=
 =?utf-8?B?bmVNZENickdDQ095WTM5OGtTVkg1ckEyRmJwQVNGMm5lZGRCNFB5N3BkdWRz?=
 =?utf-8?B?Nm1wSi9aUFQ0aFhMdWN2SGpzZ3V6alpNN0NlbWZrT0lSc0ZFcDVhMi9JUzdq?=
 =?utf-8?B?MmloNE9QSEMvK0IrMFhlckQrWE1SaHIzRURsYzFVVWdIckdGQ01ya0VSbWFX?=
 =?utf-8?B?YkRIK25kZGh4WWRmSjRpWWFtSS9kbTNLWVVicVA5YjJjMUVwWERCMlNRVUZI?=
 =?utf-8?B?WHB3eEViVk56dzZvV21ERk4rRVNHL3ZNMzQ3djFqZm53V0NqWmNSTTdjN1FM?=
 =?utf-8?B?bWZuQzYyeks3NGRLakRzRGovU1NpYlhFc29rVGtIdGxUVTdiOUhoZllHOHBn?=
 =?utf-8?B?Uy9aZlRPdUZDd1RyYnE2Mk5tWHpvTHh2QTcwbWFjYUVjQXZqOXdua2hNT05U?=
 =?utf-8?B?RjRvRk9EZzhqQlZVM2lrTUZ6Q2VsUEk5cFdkcUZvWFdKSXhJanZxYTNWRFBE?=
 =?utf-8?B?R2hqWEdyUG9EWkZDdWh6Vyt6WC9hcFVoeDNoMk1lYjJ5SXNJRnJSSmliQUxB?=
 =?utf-8?B?Sm4rbkNuM0orbmZ0OFBlRjNSWkx2VFJpQWNzWVZKR2MvUHVCWG11OE1Veitz?=
 =?utf-8?B?MHBmdFAyT3lRRUNrTzJzOEMxTjRCUTdhbmphTUdOK0dBRktSQzNldW94OWgx?=
 =?utf-8?B?RlM4TTBnTkExM1NKalkzL2NZaWR0TlZoOEI5MldnZXpJMFFpbU5WMG8vYkNZ?=
 =?utf-8?B?THg2ek1kcmh5MWtyUGVySy8wM0srUkM4WkdRN0FlSnEyM0NxM294aVpESnNl?=
 =?utf-8?B?elk0NFJMcWhQREtObFRBbC9CNjdaVnU5Q0pKNkQ1SnN1U0VDQUNrQ3pycUxY?=
 =?utf-8?B?NzNHSjlCTUpqRVQrcEs1bXFrdHl6SFdGYkRsUVh1V1UwRWFJR2UvZXM4cFRo?=
 =?utf-8?B?c3VwM3hyOWcyMkI1bEc1SVpBL1NCOUFNcnVIV3YrTjRrTncrK3c1UzhlUWxC?=
 =?utf-8?B?Ly9yemduQ0pNbXhHeVZaU08yeWpuU1J5ZTVlMi9IR01sRWFWbVNGVTE4dzlG?=
 =?utf-8?B?QytvRm00R28vWXlpdS85NlhOUFFSNm1YejJJQ3dDVVpnME80cFJaMjlsb2pN?=
 =?utf-8?B?SmVteCs1cEhML1FhaWV0dSttUEFCdWNSMG5ua21yMW1UNVpDRU1OT0RUeWJJ?=
 =?utf-8?B?MGQyUFl3Nkt0ZC81cG5SWHNBd2pDZjE0U0gwaS9YQzgxc2dMSTBORStYMER5?=
 =?utf-8?B?UDFXbElFUE1Mem80OGxxaCtQMFdlZU1abE8yZEdGcVdxMEV6bWVIS0lwSjZj?=
 =?utf-8?B?OGM5amt5dWpiRW9pWXlHcVBqWTl2TlZUQnNwSW5lNW5rc2ZtTVMvQ0o0dVV1?=
 =?utf-8?B?WkhuTXE3SmUyVmtMYmV3NVhZVEdRVjVOOHBiUUR2WlhQOFlSZkVOTXZLQU1P?=
 =?utf-8?B?YVI5VUdyb2h3ajRiazFEL2IyY1V3WmZ1WTExSlFFYjVKQ3B5bzZFR3M0L1I2?=
 =?utf-8?Q?CWTQhiDM7MdJ8?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <57C8AB9CC8D4FD44B337C150EB929FEB@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bf2b212a-1ff9-4dc9-1b21-08df5d47ce6d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 20:45:09.6934
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP194MB2866

SGksDQoNCkZvbGxvdy11cCB0byBteSBlYXJsaWVyIG1haWwgb24gdGhpcyB0aHJlYWQ6IG9sZGVy
IHRyZWVzIGFyZSBhZmZlY3RlZA0KdG9vLiBUaGUgc2FtZSB1bnByaXZpbGVnZWQgcmVwcm9kdWNl
ciAodWlkIDEwMDAsIGxvb3BiYWNrIG9ubHksDQpwYW5pY19vbl9vb3BzPTApIHBhbmljcyBib3Ro
IG9mIFVidW50dSdzIGN1cnJlbnQgTFRTIGtlcm5lbHM6DQoNCiAgNS4xNS4wLTIwOC1nZW5lcmlj
ICg1LjE1LjIyNSBiYXNlKQ0KICAgIFJJUDogMDAxMDp0Y3BfdjRfY29ubl9yZXF1ZXN0KzB4MTAv
MHg2MCAgQ1IyOiAwMDAwMDAwMDAwMDAwMDc0DQogICAgUklQOiAwMDEwOnRjcF92Nl9jb25uX3Jl
cXVlc3QrMHgyMi8weGIwICBDUjI6IDAwMDAwMDAwMDAwMDAwYzANCiAgNi44LjAtMTU1LWdlbmVy
aWMgKDYuOC4xMiBiYXNlKQ0KICAgIFJJUDogMDAxMDp0Y3BfdjRfY29ubl9yZXF1ZXN0KzB4ZC8w
eDcwICAgQ1IyOiAwMDAwMDAwMDAwMDAwMDhjDQogICAgUklQOiAwMDEwOnRjcF92Nl9jb25uX3Jl
cXVlc3QrMHgyMi8weGMwICBDUjI6IDAwMDAwMDAwMDAwMDAwZDgNCiAgS2VybmVsIHBhbmljIC0g
bm90IHN5bmNpbmc6IEZhdGFsIGV4Y2VwdGlvbiBpbiBpbnRlcnJ1cHQNCg0KU28gNS4xNS55IGlz
IGNvbmZpcm1lZC4gSSBoYXZlIG5vdCBib290ZWQgNS40LCA1LjEwLCA2LjEsIDYuNiBvciA2LjEy
LA0KYnV0IGdvaW5nIGJ5IHRoZSBzb3VyY2UgZXZlcnkgY29tcG9uZW50IG9mIHRoZSBwYXRoIGlz
IHByZXNlbnQgaW4gZWFjaA0Kb2YgdGhlbTogdGhlIGRzdCBkcm9wIGluIHRjcF9hZGRfYmFja2xv
ZygpLCBCSC1kaXNhYmxlZA0KLT5jb25uX3JlcXVlc3QoKSBmb3IgYSBiYWNrbG9nZ2VkIFNZTiwg
YW5kIHNodXRkb3duKCkgZGlzY29ubmVjdGluZyBhDQpsaXN0ZW5lci4gU3RhYmxlIHRlYW06IG9u
Y2UgNWZhMWQ3YjRmNTI5IHJlYWNoZXMgTGludXMnDQp0cmVlLCBwbGVhc2UgY29uc2lkZXIgaXQg
Zm9yIGV2ZXJ5IHRyZWUgdGhhdCBoYXMgYWRlOTYyOGVkMDQ5Lg0KDQpPbmUgbW9yZSBkYXRhIHBv
aW50OiBIQVByb3h5J3MgImRpc2FibGUgZnJvbnRlbmQiIC8gImVuYWJsZSBmcm9udGVuZCINCmRv
ZXMgY29ubmVjdChmZCwgQUZfVU5TUEVDKSB0aGVuIGxpc3RlbigpIG9uIHRoZSBsaXZlIGxpc3Rl
bmVyIGZkDQooY29uZmlybWVkIHdpdGggc3RyYWNlIG9uIDMuMi4yNSkuIEFib3V0IDFNIGN5Y2xl
cyB1bmRlciByZW1vdGUNCmNvbm5lY3Rpb24gbG9hZCBvbiA3LjAuMC00OCBkaWQgbm90IGZhdWx0
LCBiZWNhdXNlIHRoZSB0d28gY2FsbHMgYXJlIGENCkNMSSByb3VuZCB0cmlwIGFwYXJ0LCBzbyBJ
IHdvdWxkIG5vdCBjYWxsIGl0IGEgcHJhY3RpY2FsIHJlbW90ZQ0KdHJpZ2dlci4gSXQgZG9lcyBz
aG93IHRoYXQgcmVhbCBzZXJ2ZXIgc29mdHdhcmUgY2FuIGRyaXZlIGEgbGlzdGVuZXINCnRocm91
Z2ggdGhpcyB0cmFuc2l0aW9uLg0KDQpSZWdhcmRzLA0KSmFtZXMNCg==
