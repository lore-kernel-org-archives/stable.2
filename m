Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798712308;
	b=UFhMypirP2/dPo2wo5tPVq5+sib+MCqmeB9YC55be/qw846TKz0sfi9oNhHE/WIJLx1Z
	 6VWXI8UC0SBTRpLtQ+ylQBx3AXceEbEu2O/B9K540pzVzqQrVUk12C8EZ2a5Km7vOsbN4
	 dOniB+lUsbfqLN71R3ZoXY/2ztB2+D004VI/blr9PVY9amTIUphcgNTsAq0LYlvvNzD5t
	 hYYe7Cuvm7cLWmIV8XITZZHjdPoHNQBYDe04qW22BKrQtC2xm4j4QdhLLb/hTINrwDP/k
	 i8Da4KdZjWPPvEHNGWPbj9hHkjGRIwloQg0p5xplchHksybm+xi0IeNGxgPo+b2OyPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712308;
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
	bh=I1RHoymepFwEX3qww9tV4smT2QInmQaCBw4V4GJZGrs=;
	b=S5o2pZEQX6nCFbj6a0I0qh6IwleDOVGEXmqOt6jqXc2WF9s06IELIzokd1fDJWUkRiwa
	 H9RWfInWNGRuZSYNkKapEj8vN93UVS0LIcqcdgMC1MBWYs/Gt4f3jhfMO31Rdt7OiSKpN
	 bFSqnNSSgqD+hlehnCMU3ZI3E7L6EoHiVlxZfxpgTyP+ifyjASiQDqu0cLYyk27HR1lgu
	 DxlnjLKXApxffYuysZK+WnWyHl3gnEuPqGLyQK0KveT5lz1sfpuItBbkMOu81W993d+/Z
	 ky9tdAd1vjR25qrV3HzzZfijJqsCMm7Dmw1OnGiBC6S4kwTQCQ43ImF3cfO9KHY5SaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QCwGESl0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.26
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011026.outbound.protection.outlook.com [52.103.33.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F23606A31F;
	Thu, 31 Dec 2026 10:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F23606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=QCwGESl0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TnKgZv4jM2Kyvv4kPtxm8XGk/+eko/Cyv/xuSwqMBW3jayisL3AvmmDvZVl7SjcdwEZd0HZHhMxE7qpzz+9Pzpq9On3HVnIBoZut2Rh9pBMFUZnsRoPDvdCiNfk6TuvB2e90/7GJcA6ethkpa238TiDcPxRSK7TSlK/H9kHeTJ7wzFoxQurrZOpzmOblz0LW0cU7Q82R+8LIT/KHQe83oz0VmOOKecAfjmwclwyh+gSSgmOP50BNA517NAljRx79trsCw85xo3eFoPSASolBgTo4v9+4Z/X7IuwWfauLKxhj8BWkbKCn6IBiRLVygX9ieg88PZgNOG9Bbju9H5ZdAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I1RHoymepFwEX3qww9tV4smT2QInmQaCBw4V4GJZGrs=;
 b=e7R1LV64ztijHHaHxifPMmi9opVAed+rHTk0UAplfSDEeaUAeMwJ6d8rSY182m700aIT3GgJhXwkCBOCMaphnZWfqze6FZNQKMxlnNDmISeGUZgWnO/EGluKNUK+4I1ONahZLWScZwUI0E1ZhX3rmRCTGXr3wmIcRL5hdnxCYJsQltxUi9sLPA62mRFi1w+FaHpkJyr1una03ue7/YPV1/dZdbe2y+ToHwf0/a1nIjKtZiuRcBAnbbPpMkS0BNGl6BOr+6qyAPiuVEyxgu1fFCIPoXjPM1Ti2Io4LCDKVXbnDks3WjGCweUlhw2sytHSA3dKItX9/L3jOXiDJAZ3jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I1RHoymepFwEX3qww9tV4smT2QInmQaCBw4V4GJZGrs=;
 b=QCwGESl0ymmKL0qR3PkG/z0eFgBfAXzgP9UPE6rZzOcx58Fx+QAymntUf9l7wOc00C3GbXgoeErdMiKvvf830fkkH+4qLKZP+GxBPB6ao45EVg5UVdVGhuMC/TGC3SE7nOvtOFEb1hFH/IGIasgFDmqb4veAn+1rBzXRiZaWRphjyj9B0phw8iq2LPMajLjbJSU/Ers559ccS2G0Cy+i4s0xZvVNiYuAQNHe3xnIQkVJ5KKupdznEuzoSBZYcx0TWmK+Esjp0XF9V1L9TYI9v+GlgijS1F6EHheeRW0lsrrstVUDra6TkOx0npIvqlyiYcQmntltThuS03VVgIWqOg==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by GV1P194MB1906.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 10:18:23 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 10:18:23 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Vineet Thakran <vineet789thakran@gmail.com>
CC: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Stephen Hemminger
	<stephen@networkplumber.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH net 2/2] net/sched: cls_flow: fix reading of the VLAN tag
Thread-Topic: [PATCH net 2/2] net/sched: cls_flow: fix reading of the VLAN tag
Thread-Index: AQHdmRBEDqJ4+cVCLEGMxMKfvIWxsA==
Date: Thu, 31 Dec 2026 10:18:23 +0000
Message-ID:
 <DU4P194MB2971C22ADF9A1129FF2D12D1A72FA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk>
 <20261230-tc-vlan-ingress-v1-2-80bb9c34e2b4@jamessawyer.co.uk>
 <20261231093503.198131-1-vineet789thakran@gmail.com>
In-Reply-To: <20261231093503.198131-1-vineet789thakran@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|GV1P194MB1906:EE_
x-ms-publictraffictype: Email
client-request-id: 755ea270-d40b-4d0e-972e-9e6aee09f591
request-id: 531f51d1-8416-4cfb-1535-08df672766ba
x-ms-office365-filtering-correlation-id: 531f51d1-8416-4cfb-1535-08df672766ba
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|8062599012|31061999003|19110799012|8060799015|38102599003|25010399006|4140399003|55001999006|24021099003|22091999003|24121999003|37011999003|25031999004|261223233016899003|40105399003|52005399003|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?ZXRkcHcxRVlTQzFqT28yQlNqdEVLM3ZGbERMVCsvbXJENitSQVR5SXRCODhF?=
 =?utf-8?B?L1NzSjBmRTVlYmhWeXViQjFhMU94YUxTOS9jY1MxZ3Nrbzc1UHM5cnVNTVhK?=
 =?utf-8?B?Rkg5QXlWM2pmdERpWjVHR2pMUmxnaUlDUlRGcldwNFA0QytGU0M3UFEwMUpD?=
 =?utf-8?B?RFMvR21xKzFRL0F1YnNSTGtBUElzclFvd3FvaTdKVUlpTEZ4clBWUFcxeE1y?=
 =?utf-8?B?UUhNaGM0WG5OaDd1NUlQb1F5QWxuUHdrK0xQUjQ1b1Y3dlgrTmwvYTYrdEFn?=
 =?utf-8?B?aTZWZTU4eXZHVnorelhKZFFaaUxWRmFmREVRbmpZL09rSHVJbkdFWkpkWHEz?=
 =?utf-8?B?R1RRUFR6RDNVYzhmSkJZNTZOVUhEdHhXS1lhSFpmdlRvbDBONzZLWWM3eW5U?=
 =?utf-8?B?R3IrNUtrZ3Y3SzFnd2czZ3hZa2FEdmx0V1h3SVFTeW52UERoUWx1cGdGWmFC?=
 =?utf-8?B?Z0VxbmErcTh4TTN6TkpVRmRuTTJLa3N1N1BlR0lnL3RPdDR3UUwxWHA5THFP?=
 =?utf-8?B?VUhNL1ZOMnk4aW9QR3hkOXQrVjhHa1Z2MitqYTZYMzZZZDd0NzU2SkxTRWxk?=
 =?utf-8?B?ZzBMc0dOUHJCKzRXSDh3M1BYS1lsRU9WcTdySG5oYXk4T2prUHM2YTBPWENE?=
 =?utf-8?B?UGlSc2VpMk84Wnc0cXNQeTBzd0FsWndRWm9iRlN0QmNOSGdJajhtaklBaEZV?=
 =?utf-8?B?Y2tNSEVVZ1JYUkZtdE1Qb3QvTm5SRG8xQkxTUzF1MzBhak1sSE9MYlQ1bDBo?=
 =?utf-8?B?RklKbjU1eFI1TU9pblhKMmxqZXZUN3I5WUV0SXNHUlpvT3NHUDF2MEtMa0Va?=
 =?utf-8?B?N1NvbnpXeGRvTnZ3MEthaVY4M2xWK1k2bk1FdGVGQm5mc3BMbVdZMS9JWS9j?=
 =?utf-8?B?bTNNaGNZSGkrdFNuSlBlTEh1cHJtb1V0Sjdjb2lyR1VEUzFHdENDdis3M1dS?=
 =?utf-8?B?V2hWN3I2Ym95dmRTbGxIaEVEdWNLaEdrQXcrcUpHTkFmRVVVZllDeEdyWWkv?=
 =?utf-8?B?Rnhvdlo2cytOWEY0dVhST2VxT1Fkdk1qellSdzZzc3R4Mk03NW1WY244M0lM?=
 =?utf-8?B?NFlvOGNYMTExYXlCeHVRWkttK1Y1YjBhTlE3WXhLaEVlTUVwdzEzdmxvTXhE?=
 =?utf-8?B?UDNiNTZoQnpQZ1BtTU93dTltT1FVbGFvS3IvaWoyQmlPVU90MFp5azhHUDd6?=
 =?utf-8?B?azZhY3ZlWVZ2RkZQcElaY0l5S1Jxb0p0Y0RveVVkYmVVZ2hMSitQellkRnhk?=
 =?utf-8?B?Rngwcnp3aDNMOHNpRndIT3V5bEdHRC9EanJzQU9hVzA5L3VvM0s5TnB4WE1P?=
 =?utf-8?B?OE9kbU5POFZrZm4zUXRIUmFPUXdDM09qMXVmcmJCeHlJWmNLUHh1QWxPTE9p?=
 =?utf-8?B?MUx4dFVZMURuSDVOZVNLUkUyTkZJekZjd25GekFJcXZnMVIxMFJiL0F3azlC?=
 =?utf-8?B?QjdJTzE4TFErM3lBRUE0aEJBakkvRUNsWjF2NzNpQTExNW5BQkVCSkE1T2FT?=
 =?utf-8?Q?Er87ONYQzbXR0YITKX+QZR/yVz8?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WmRLakllSDFmd1hYTjNxM1gvUGJ6NmlWc0VqVHNDTGRCL2FzOWdBekxUZ1o4?=
 =?utf-8?B?K3J2OVcrZUFMQTd0ZDlzdlhMWlZzN09obXI0d3pqaVErUklKUnBldnFaNmNK?=
 =?utf-8?B?TWlRdHdoSzdDT01VQzJnaWVtMFZjSmw2a0hieE05MXR5K1FLZmlOK2hHb25I?=
 =?utf-8?B?RzhmMWUyclN0eVRuQW5SOUZpaC9ydm43NllKbGVMNEczWG93cTNHSmZYWWhw?=
 =?utf-8?B?b01mVCtReVhxYnd0N2x6YjVVNnp5UUw2bFQ5bmt0NGhKemRINHR6ei9vamVy?=
 =?utf-8?B?VnhENGRpV2RacUd3SlRGeE5ORlk0Ym9Ob3VPVXc0d3NVeWZWV0NLa205K1Vl?=
 =?utf-8?B?RThxMktER3VWMEhSdnhpNk8vSXF5MFdSZkxzWTlkNm5MKzNYUmE2dEFxLzdE?=
 =?utf-8?B?M2s0UDB6TWwxb29WUVRUL3pJQ3ZMaEVVak9tdHlQdCtGRWd2WVBWMHJWb3ZX?=
 =?utf-8?B?ekNINjFQTDhWTStrOVN2ODFMeDRRYXI2bFJUSG9yL2k3c3BmS1lYQkMxdHdQ?=
 =?utf-8?B?T1d5S0Nic0VYeTB5VmdLSUwwVDJ6a29XK0xPMXVHL1ZQMXpWZGorcHFZcTEr?=
 =?utf-8?B?S1hrSHJEd0lWUlQ1Y2hSMDhuWFlMTlVFTmdEWDFnMkJFL0VjbDRUN2k0YmR6?=
 =?utf-8?B?ejJSM0pwRm1GdzFCYzNJTjZIMnZFbTFKMjZ4a2NWNTdqcW5peWdFdFJvYUpV?=
 =?utf-8?B?eDl3cmU0UWIvRXF1bEVERGJrekZ1MjB5RnZGNHhaMFpWQkZ0SEZGYXQ5dHRt?=
 =?utf-8?B?V3Z6ZkFLM0tPdUFwNEZJMDlUM3dFNXgyb0FWUDFNazR4YmhFVy9rVkxzYjJa?=
 =?utf-8?B?L01NdDVZY2M1aTkvOHZyanlBZ1hwQXVQSGw0TlZIbHRUUlN5dERUWUJxd0pn?=
 =?utf-8?B?S2tjajNhZllKdFNrRWZ5bmJFbHRkR043SUpyUnlvSThoLzlhU2hSV2M1TXAx?=
 =?utf-8?B?WkdXRENPckRFdDkxeVVYNUwyb0VzdUh3MTVWZWd5Q0R4WU44aVYyOW9pMDZj?=
 =?utf-8?B?YWh0aGlWSTdHL3lSS0VGbE85WTdXQURUSFFWWXRxdzE4VkFmdk5BWDU5Wm5k?=
 =?utf-8?B?SENsNGhQSTFDZ1BCTjFES3lIZ2ZjZlJtZHpqVmpXeUFSV2h3azE5TmpDVVVE?=
 =?utf-8?B?S25aQkorQUxkankwbDN1Nk1YQk01MmZxR2s0d054cFpMcXoxWjVUMWJ5ZHlx?=
 =?utf-8?B?UnRTRDRtNStFTWErby94U3lKek9XSTRsYlhaMnJPeXlyOFBqK3ZrWkRZQk15?=
 =?utf-8?B?VEdPZXlId250d1lObUt0N013U20rMVVpblZuMjZpWEN0NHVJTlpzTDJ3THUx?=
 =?utf-8?B?Qk9SNFlXTzl4Uy95elVyM0ZFRWdiQXBhQmdxZHlPenpvQXR3TDJNN082UHdO?=
 =?utf-8?B?eVl5cFZOK0t4WVVFTTE0M2FheUtLTVdXM3VldGtFZ0lkRkVjTjloRCtkVHFk?=
 =?utf-8?B?SHFQcjlrVDFpV2NWVGtOMGtoWGtDQWVyS3J2ejVSUnV1Y3ExYlJkcmRhb1R2?=
 =?utf-8?B?ZXQxTkRldjJKYkZZUGNMc3pMT05KczFCSGdVR2dqRk83MHlNcHB5UndrbklN?=
 =?utf-8?B?TEJpdCtPU29YSzVuVzhXT0MrdmcwcHA4TFBCd0NZcFJCMGJMWjMrTGs3a3Y2?=
 =?utf-8?B?dElhczhva1pDVWtjZnkrVDhSRm1Ra0w4UzRDVW1BbW1NWG1md0VmaFpwQmZI?=
 =?utf-8?B?ZHVWaUpWTGVRVEdUbnFFcDR4YXZYVm9KTitrSnB3bWM5bTAraDlmeFFsUU5Q?=
 =?utf-8?B?Slg0RldSNTZUUDRWR3ZHajNLbG5waWVCSGUxQmhEdGJNMmxFaTI4VVJFdnY2?=
 =?utf-8?B?V0Jwc2lYWG1zK0UzaDlTQks4K25FekxtUWhkUVdSbVBEdEtBVUFQdWJqRlcy?=
 =?utf-8?Q?VSppvEWiXYgaY?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <01E095AF5EC07941843BF0768C0B5076@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 531f51d1-8416-4cfb-1535-08df672766ba
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 10:18:23.4410
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1P194MB1906

SGkgVmluZWV0LA0KDQpPbiBUaHUsIERlYyAzMSwgMjAyNiBhdCAwOTozNTowM0FNICswMDAwLCBW
aW5lZXQgVGhha3JhbiB3cm90ZToNCj4gTm9uLWJsb2NraW5nOiAyLzIgbmVlZHMgMS8yJ3MgdGNm
X3ZsYW5fZ2V0X3RhZygpIHRvIGNvbXBpbGUsIGFuZCB0aGUgdHdvDQo+IGNhcnJ5IGRpZmZlcmVu
dCBGaXhlczogdGFncywgc28gaXQgbWF5IGJlIHdvcnRoIHRlbGxpbmcgc3RhYmxlIHRoYXQgMi8y
DQo+IGRlcGVuZHMgb24gMS8yLg0KDQpUaGFua3MgZm9yIHRlc3RpbmcgYW5kIHJldmlld2luZyBi
b3RoIHBhdGNoZXMsIGFuZCBmb3IgdGhlIHR4dmxhbiBjYXNlcy4NCkkgaGFkbid0IGRlc2NyaWJl
ZCB0aGUgbWlzc2VkIHRhZyB3aXRoIHR4dmxhbiBvbi4NCg0KWW91J3JlIHJpZ2h0IGFib3V0IHRo
ZSBkZXBlbmRlbmN5LiBCb3RoIEZpeGVzIGNvbW1pdHMgd2VudCBpbiBvbiB0aGUgc2FtZQ0KZGF5
IGluIDIwMDgsIHNvIGV2ZXJ5IHN0YWJsZSB0cmVlIHRoYXQgbmVlZHMgMi8yIG5lZWRzIDEvMiBh
cyB3ZWxsLiBJZg0KdGhlcmUgaXMgYSB2MiwgSSdsbCBhZGQgYSBub3RlIHRvIHRoZSBzdGFibGUg
dGFnIG9mIDIvMi4gT3RoZXJ3aXNlIHRoaXMNCm1haWwgY2FuIHNlcnZlIGFzIHRoZSBub3RlOiBw
bGVhc2UgdGFrZSAxLzIgYmVmb3JlIDIvMi4NCg0KVGhhbmtzLA0KSmFtZXMNCg==
