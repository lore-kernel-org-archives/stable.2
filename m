Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798838534;
	b=YlwNXb6S47JJvaocCFCvJGeAhuVTAVQcVloxS3+Di+DFBMuslehIEh9aVxqv/Tz+4gMk
	 ZQUGxYOLz6bIlLJEGAR8ELV4sWyssQiYdfwkvRJ4ReQlEBoiNbDBWLqL1OHPO0zLT+tqF
	 cHUN9zEkemMw559AzGEBM6a5cFfB2A+XTIOp6eoTkCvEh7tdmID8dJKHUuC5Ep3PPfaf5
	 ciCgYNumQXHx2zk4LVck3teg/HOTUz6uw/L9wPsRLtzSayQxFwUiwvPw1H2UWAVUvfYzz
	 UDQX55tJ76OG9LmP0KKNvdAVhOX1s1Rgn8OP19aVS+qyBkx8rp5HamttaxKFGUSBR8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838534;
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
	bh=evQMUVjg+8gsePwHW8A+getrn0ew60URcEnYawueXeo=;
	b=PWvo+TBV3+ztwJbhEYHE/89Z4S0MW6SyWgjZ+AElE5yecW+YK259qu5NRTJHJYCtTwaK
	 Zj4DVs8/ClV5cLhTqMuuXbeDXo6SYxNnE/1ilZHTP/kTvM/z8RdnmL6SjJyu5isaV/VZJ
	 MuaXwxfh0J3VlaPCg/iKmlBKKTtqs0vk4ZXNyHKEGVD7dXKniG+cu3KM0wc+rsJWrTvoB
	 MwKWEUDRBDxkp1DPJ2Q7aztjKTTzj2A8Gg5FY3yqyHIbwOt7UNAPRLY97KFEUIRHFoLgv
	 f2/gcSJrjpWw9g0sffRvy9y4MgSdnL/SKaHr+ilcE7Qrnsm9m+1n3NEvYYMF4AWjDOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kniMGAiw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.27
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011027.outbound.protection.outlook.com [52.103.39.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23E0606A31F;
	Fri,  1 Jan 2027 21:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E23E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=kniMGAiw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RlPZneuSriG+fJYISmtKUA1d/ofkBzeEa6jH0yfaQ/g89U2zKZAEPPdnWAPeN5h6KAcKd/Cs1rOrmAxgE5G++8uB9onXEJcRyPuzN5YwTvyxcsCBcEgicIE8DvNwT8jlqj8u+3TYn0/rj3eSENH8ccJcnvk0wfQMF3GM5IvTfbIz/+zstxNqvH50rOZfljgb7p0LfE24miy9SV0d7D6Nog656mJc0KLzoAuDE0eYZJVLr0rQJh3CKj/BJ1qe2yDDWOhUX4XjW/0B0lCDkzwaWAC/Zq4WvWea9QXpGjP6xDia7dMxeeJzirT8hgzKmQi3vbgLf49695lSVqkV4TjGcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=evQMUVjg+8gsePwHW8A+getrn0ew60URcEnYawueXeo=;
 b=ZoKorB9R3hAHAebeNP1QYn914V+zU7wlvVTJFbf7gNHGPqkJNbfZcB3ipwco5pZ/QPdnJAmKwSaQ0FogR7+Lv6isWZmlj7BU1fY4K9Y2EROYLkYbNwN6QIMDEEPs5B8NMqO+dKnsg6j9haddsWZgXlGSZMMDgPdVohb+2WnGaR96Qoqpw9V8G8EFJeS+5EjlnmJUYt2pClqJDQB1G+KZtoAvr6Dj5ECZh+fSq9+QR4MsR2YMek7lHpjUoy/vihHcLeXyCYIVS8Du/Ct8aHzCCAKBxFihs1Ogf+0jG5aNxFzFvsVZqC/u7ed/AT3oBbwPkGpJxrqYCbMr7cCm7vdBEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=evQMUVjg+8gsePwHW8A+getrn0ew60URcEnYawueXeo=;
 b=kniMGAiwUg1hzBDrDFNtUrN/9DVBu8V2T5htllXXBt59HWJ1MzVRmiCq5rMXo4UoAq/wOzC4hLVQIVBzCu9ZAkKKGEAkxdrfEa75d9cRi53mQim+47X1lJxCGGRyEp+kFG+tzbxcHOqpVbjdWRw+OyJoSr3hOd7urV71B6F5Wu+aByMQvymWkcDgV0sGM3JgPrm59NnqIHSI83f5D/cvMqUE7K9VCj6KnZJNnXlAt0PBGzLZ80UApmv4oQVOCFcFJkqTo7C8qCR34ISGDVK1GBs7Lr8nQcJM02+9lAgp9gm6wQnSrFiPCa26CQTDaERr5Ie0NOCcDpgpV7l9f0vgZg==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM8P194MB1059.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 1 Jan 2027
 21:22:10 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 21:22:10 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Minjun Choi <sbfmt06@gmail.com>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, Paolo Abeni <pabeni@redhat.com>,
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, Willem de
 Bruijn <willemb@google.com>, Sabrina Dubroca <sd@queasysnail.net>, Ido
 Schimmel <idosch@nvidia.com>, Nikolay Aleksandrov <razor@blackwall.org>,
	Daniel Borkmann <daniel@iogearbox.net>, Xiang Mei <xmei5@asu.edu>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH net v3] net: limit the headroom that bridges take from
 their ports
Thread-Topic: [PATCH net v3] net: limit the headroom that bridges take from
 their ports
Thread-Index: AQHdmjYpA5oAtpIV1EuSyZBQxfsNAg==
Date: Fri, 1 Jan 2027 21:22:10 +0000
Message-ID:
 <DU4P194MB29718C763E320951C2B48189A72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20270101012023.660-1-sbfmt06@gmail.com>
In-Reply-To: <20270101012023.660-1-sbfmt06@gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM8P194MB1059:EE_
x-ms-publictraffictype: Email
client-request-id: dd41414b-b7a8-4256-b67b-7d0a501f21b2
request-id: b067b8da-beba-460f-ac15-08df684d4ba3
x-ms-office365-filtering-correlation-id: b067b8da-beba-460f-ac15-08df684d4ba3
x-microsoft-antispam:
 BCL:0;ARA:14566002|4140399003|25010399006|38102599003|24021099003|55001999006|261223233016899003|41001999006|19110799012|31061999003|8060799015|8062599012|37011999003|25031999004|22091999003|24121999003|15080799012|440099028|3412199025|102099032|52005399003|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?VExkNEtLb1JQa2lDQ0R0VWkveG9maFZpRFlaVFozWHFQZEVWTlhTYlFrRENY?=
 =?utf-8?B?Z0I5R0RwYzdlYURvTWVRb21WRjZ4RDlvZFZTRFIyZjNOSFpMWG1qNnptcng4?=
 =?utf-8?B?Ung3YjJLbC9waVpkSEJBZCtoS3RQdGR2ZXFra1hsYmFsZVp3VzMxTTVBaFlu?=
 =?utf-8?B?QkJiVXRWSnZ0WGp1aTVwekFHejVBckdkMW1VYkZzL2NxNDFYVWZlNEFnOVNn?=
 =?utf-8?B?SG11V3ZDdldTaGpmY0FnSEM4MWhkbHN4a2RvVlhVNU8zSGs3cE1VSXMyMlhW?=
 =?utf-8?B?cFZGQ1VIYk1mNVQxblVKaERzaXlUMDI4Wlgwb0NqbDRpV3pId0kxbWQzRGlm?=
 =?utf-8?B?Tkc2US9PU2JSYUZwNmFhT0U2VldiSmhmN3ZMMjJhYm1FdE1iTzRGdk8wVGFV?=
 =?utf-8?B?cjhOYUtRY1FDbmpXcHZJRGZocDFyMzlDd2NRNEJlVnlMSTQ1UFBOQ2NteElh?=
 =?utf-8?B?TlcwYklWOXV4MVNseEI4eHU3R2h4OEU3ZzdRWCtZT3pRTE44Sk5xdkR0QzJV?=
 =?utf-8?B?SDZ6ZFRmWmxDb3c3bHZTSHIrbUZzKzBjVDB4Z0JXMWwzZmVSOUVoZEJzVEsr?=
 =?utf-8?B?aDlUZnNmMEZaZGpvU2FzeHpXblp5RFdKS05PV2s3RFFJL0VLcTNLd29lV2F3?=
 =?utf-8?B?dm9Ia0dMU3ZBZ2MyUU5EeTMwQlNNOHFKcXRLdEpoRDBrZ2hBTENSNE5Yamtt?=
 =?utf-8?B?TjRvdDN4a1pEM1N0dVZoYmJHRU5abzl6TzRic3pXSngxVFl5WkM2ZzRVZytL?=
 =?utf-8?B?Q0FPeDN1RWdzc3NFeHVNNkZzUnA1RmFJVFppbitCRzkxWk1NV3o2ZzlHWXl5?=
 =?utf-8?B?bit5bzBiQWJ5TVkwWUhDV2JiNjBVM3E0K1l5ZEI5ZzlxREJ2bWk2TUl2VXk0?=
 =?utf-8?B?SUJUS3Y3cVJFcWpvemdUS1BYVkdXOFZPaWpZSllzaVN6cGNOcVluZjdSY0pD?=
 =?utf-8?B?cElpYmdyOU1UaVBMdEtlRXJWMTJ4dEdvMkdDUzBNK1FaeHFTdjkzd3p0d0c3?=
 =?utf-8?B?eWJxSDJqSGdYcHlWaWFCbUk0Zm1hREluQzZyRThtNnhSOGVvcXVRYXZMOEd3?=
 =?utf-8?B?SWNlNVI3NjExVVZQV3lKcW5VZG9NNjgwQ3RzR0pXWWhsMk8wdHYwVTQ0bjVw?=
 =?utf-8?B?Yk9nRWRndVhWUmRFSXpPZE9xRkRZSkRkalI5ek1rYnQ1NmZnQzl2eFBmanhY?=
 =?utf-8?B?YWxsOGtPYjlRN3E2VG5sMFY1Z0pZaE1QaE1OU1c2MjJXc1puRkRmeDZUZmJl?=
 =?utf-8?B?VmNwRnYyOTMzNnBIQUFzQjNNbDhqQlFMeW1BcjB6R2FKQ0hpaTFjakNWL0RN?=
 =?utf-8?B?ZTJXeWtwTWUrMHZNUzFmUS9RWWhXbWFPNGFUd3J4dXlvclRYa3F6YWhIRlE4?=
 =?utf-8?B?TTVZWkoyTms2OFdTZUJrQ1hpaUhpMEZaZW55THIyWFRTQzY1NFdsMDU1ejNY?=
 =?utf-8?B?UHhQMEpxcCtRN1ZrUUV4TlRkSzlOcWlqMFdoWWhWT1FpK0NPTFhodVl5NjJU?=
 =?utf-8?B?NitLblg5Q2NWR1U2R2V5bVlQNzBPVlNydHBKa2xxeXVBMld0VVJtbUU0TVJm?=
 =?utf-8?Q?i0zI3OeaYIyvJ0PVJi9r8Ue+c=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VDhMVzBHMUtmQnBVNlI5UWhYa090NkhFdDI4TTF2bW1NZElTazUycGhmWnhY?=
 =?utf-8?B?bUdBY0hEQktsMnNKUFB5bHNsOFZxK2lNeURrRllEWlV4dDBFTWg5Y3ptN2x4?=
 =?utf-8?B?SlpxK0RZL1pPSks3eVJSL21nc0lPazZoT2pPN1ZvaEIwR1hIUjJWZU9SU1BE?=
 =?utf-8?B?b05GQklEL2lPWDhHSFZSc1NWSXladm1lTUJmanhZcmM5dzJFSmlyWWZ2a3Y0?=
 =?utf-8?B?aGkyQzNSRkhpY3BDYldXT2c0NlEyd0J1S1Q4bG5oSXl3RFBNOVFmTEJ3OVdJ?=
 =?utf-8?B?dk1FcU5OaC9ialNDWHRIQmNSdW9TSm1jdWxRR3B6d1gvSzBUbnpDODNzTVIr?=
 =?utf-8?B?Nm1USGlrRzltc2NkN0VBR0k3V01vYk8xOHE1VVBCOUJZUVhGcm9CNkhWdkZ0?=
 =?utf-8?B?TDR5RGZmVC9UZnZnVkt0eXRLUTFBK0VobXlqb296NmMxLzlzYUhMWEJUVXNN?=
 =?utf-8?B?UENRbjVHRVFoK3ozdmh6UWxGV3AwV3ZxMVRCR2luZllKaHR6bzgwVWJyT0Jy?=
 =?utf-8?B?UmtsN0lONzlzNmxsa0cvdnFzb2NCUHV1LysyL3lDNEUyRUxaa2JDblk3bWNH?=
 =?utf-8?B?Y0FobWs2N3FMcEVPbHVybUtDeGRMdTA5eEkxcXhXMWJJY3BWL3FCMWE4cW1E?=
 =?utf-8?B?L2N6UVAzSTdVc042ZG01RVErdnB6U2h3dHVRdUYyRnJ0SXBBM3FKd25VR2Ev?=
 =?utf-8?B?RkRra3RuSEp6SlVGQk5ZK2pzS2FhQ2lzbno1TnFkV3AvWDBIZUZKNlYvb0s3?=
 =?utf-8?B?RTN0RzE1VGMwbFMxNklHanBTUk5KZFR4US9MR0RSOHdrTyt2Slh1Rlp2YnFp?=
 =?utf-8?B?aU4xMlFtUnZWcDF1M0lSR3hmVHZqMEc3UUZpenc0dVVvM1VyUmRuMzhUQmNt?=
 =?utf-8?B?ZmlPRS9RYW1BM2RkSzE1RGx6N0RDQzRFZU9ENlFKbXBQcFd0WC95cGlzY3B4?=
 =?utf-8?B?NUN0OW5MMjUzWjU2L1AvV0Q2OXhKTE1RSEk1S2RxdTlhdmZmRy9Od3Jpd0w4?=
 =?utf-8?B?bEJMb3RhdnhwYmFQRTFwS2ZyQ20zNXBvUEhEUkxBSm1LY2tIemJJbTBaelYy?=
 =?utf-8?B?emRySnYzelF2SVA5cm5oRjJGQ0xhNGkrZHhFZGYyNmtuTnFXcllVUlRHcFdG?=
 =?utf-8?B?SE1rNGFOemVTSGd0dlV0cExXNm1rU1NkTWFYcHkrYVo0eDl5cFVFVkMwaGdt?=
 =?utf-8?B?ZFhnMFVIeTNXZ005aThvdkd2YVV4TW5UNGNBelpqbys0aGVmb3ZPeUhydzc5?=
 =?utf-8?B?SDZBbVdDdVc0bUtYWXI3aklPb1F0VTVBemlJL05SdW9ldjVvYUdhbC9MbGJV?=
 =?utf-8?B?UnpCNWZSWUFKUlZnaVBGQU4zWTk2c0dtaG94eit3TGhWcVg0aHZXU1A2RG1N?=
 =?utf-8?B?WWZnUTdxbmJyRmh2dmRJbTdZNzJtaitNSCsvN2laYVE5dFJHNzBuTHhhQlEz?=
 =?utf-8?B?RnY4dTFGQktyQVpLRDlmZXZiTE5jRW5XVG03S1NWaUhCZks5U2RxMnZjbFdo?=
 =?utf-8?B?QjdoeVlhYnpYRkxPLzJlWUFYYmVQM1A3bUR6NmVRUGVFMlhsU1RLZFRGSU02?=
 =?utf-8?B?djBtc0k2bUtpRnNtUGlJVnd6OGRHRHdqVkFpSlBYcWFrVjByczFLcGZJcXZC?=
 =?utf-8?B?RFd5R3lJd0xWVmNmNGhOdTZ1UmYxR0VIWURTZFBqYVEvdlJCSGpjMUNUaUF3?=
 =?utf-8?B?Y1F0MEt4UG11UkVOcGZuRXFyVVI1eW1xaXhoTG1HTkxRRnN0aEZwSHRidmEz?=
 =?utf-8?B?eEd1UHZVNWFRditPV1krUGNFeDFhNUF1RE1PRXhwTE1GdlFxMmRNbEdwVFhv?=
 =?utf-8?B?UGZHQXJ3TmVCWk5nUHptNmlzRU1NdllWQ0x1V0NIWUgwcmhMRGhZMmVGT2ts?=
 =?utf-8?Q?RQQ3tjR1VIT9r?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <56E1B57652FC4442A3B521DF890F708E@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b067b8da-beba-460f-ac15-08df684d4ba3
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 21:22:10.0503
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P194MB1059

T24gRnJpLCAxIEphbiAyMDI3IDEwOjIwOjIzICswOTAwLCBNaW5qdW4gQ2hvaSB3cm90ZToNCj4g
Rm9yIHRoZSBvdGhlciBkZXZpY2VzLCBsaW1pdCBpdCBpbiBuZXRkZXZfZ2V0X2Z3ZF9oZWFkcm9v
bSgpLCB3aGVyZSBicmlkZ2VzDQo+IGFuZCBPcGVuIHZTd2l0Y2ggcmVhZCB0aGUgaGVhZHJvb20g
b2YgdGhlaXIgcG9ydHMuDQoNCldpdGggdjMgYXBwbGllZCB0byA0MjgyY2E4OTMxYmIsIG5lZWRl
ZF9oZWFkcm9vbSBjYW4gc3RpbGwgZ3JvdyB0byA2NTUyMA0KdGhyb3VnaCBhIGJvbmQsIHdpdGhv
dXQgYSBicmlkZ2Ugb3IgdmV0aC4gQm9uZCBhbmQgdGVhbSBkbyBub3QgdXNlDQpuZXRkZXZfZ2V0
X2Z3ZF9oZWFkcm9vbSgpOiBuZXRkZXZfY29tcHV0ZV9tYXN0ZXJfdXBwZXJfZmVhdHVyZXMoKSBj
b3BpZXMNCmxvd2VyX2Rldi0+bmVlZGVkX2hlYWRyb29tIHRvIHRoZSBtYXN0ZXIgZGlyZWN0bHku
DQoNClRoZSBib25kIGRyb3BzIGJhY2sgdG8gMCB3aGVuIGl0cyBwb3J0IGxlYXZlcywgYnV0IGEg
bWFjc2VjIGRldmljZSBvbiB0b3Agb2YNCml0IGtlZXBzIHRoZSBvbGQgdmFsdWUsIGJlY2F1c2Ug
bWFjc2VjIG9ubHkgc2V0cyBuZWVkZWRfaGVhZHJvb20gd2hlbiBpdCBpcw0KY3JlYXRlZCBvciB3
aGVuIGl0cyBvZmZsb2FkIG1vZGUgY2hhbmdlcy4gVGhhdCBkZXZpY2UgY2FuIHRoZW4gYmVjb21l
IGEgcG9ydA0Kb2YgYW5vdGhlciBib25kLg0KDQpBcyB1aWQgMTAwMCBpbiBhIG5ldyB1c2VyIGFu
ZCBuZXR3b3JrIG5hbWVzcGFjZSwgb25lIHBpbmcgdGhlbiBnaXZlcyB0aGUgY3Jhc2gNCmZyb20g
eW91ciBjaGFuZ2Vsb2csIGluIDIgb2YgMiBydW5zIHdpdGggdjM6DQoNCiAgQlVHOiB1bmFibGUg
dG8gaGFuZGxlIHBhZ2UgZmF1bHQgZm9yIGFkZHJlc3M6IGZmZmY4ZTQwNDNjZGZmZmUNCiAgI1BG
OiBzdXBlcnZpc29yIHdyaXRlIGFjY2VzcyBpbiBrZXJuZWwgbW9kZQ0KICBSSVA6IDAwMTA6ZXRo
X2hlYWRlcisweDNhLzB4YjANCiAgIG5laWdoX3Jlc29sdmVfb3V0cHV0DQogICBpcF9maW5pc2hf
b3V0cHV0Mg0KDQpBIHBpbmcgYXQgNjU1MDQgZG9lcyBub3QgY3Jhc2guIFdpdGggbG93ZXJfZGV2
LT5uZWVkZWRfaGVhZHJvb20gYWxzbyBsaW1pdGVkDQp0byBORVRERVZfTUFYX0ZXRF9IRUFEUk9P
TSBpbiBuZXRkZXZfY29tcHV0ZV9tYXN0ZXJfdXBwZXJfZmVhdHVyZXMoKSwgdGhlDQpjcmFzaCBp
cyBnb25lICgyIHJ1bnMpLiBUZWFtIGdyb3dzIGluIHRoZSBzYW1lIHdheSAobWVhc3VyZWQgb24g
VWJ1bnR1DQo3LjAuMC01NiwgZ3Jvd3RoIG9ubHkpLg0KDQpUaGUgYm9uZCByb3V0ZSBhbHNvIHdv
cmtzIGZyb20gYSBjb250YWluZXIuIE9uIGEgc3RvY2sgVWJ1bnR1IDcuMC4wLTU2IG5vZGUNCndp
dGggazNzIHYxLjM3LjQsIGEgcG9kIHdpdGggQ0FQX05FVF9BRE1JTiBhbmQgdGhlIFJ1bnRpbWVE
ZWZhdWx0IHNlY2NvbXANCnByb2ZpbGUsIHdpdGhvdXQgaG9zdE5ldHdvcmssIHJlYm9vdGVkIHRo
ZSBub2RlIGluIDIgb2YgMiBydW5zLiBUaGUga3ViZWxldA0Kc2V0cyBwYW5pY19vbl9vb3BzPTEu
IFBvZHMgd2l0aG91dCBDQVBfTkVUX0FETUlOIGNvdWxkIG5vdCBkbyBpdCB0aGVyZTogdGhlDQpB
cHBBcm1vciB1c2VyIG5hbWVzcGFjZSByZXN0cmljdGlvbiBvciBzZWNjb21wIHN0b3BwZWQgdGhl
bS4NCg0KSSBjYW4gc2VuZCB0aGUgcmVwcm9kdWNlciB0byB5b3UgYW5kIHRoZSBtYWludGFpbmVy
cyBvZmYtbGlzdC4gQW4gQUkgYXNzaXN0YW50DQooQ2xhdWRlKSBoZWxwZWQgdG8gZmluZCBhbmQg
dGVzdCB0aGlzLg0KDQpKYW1lcyBTYXd5ZXINCg==
