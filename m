Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.111
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796002208;
	b=ydctsvGaipyJnG5UDFhRsosSS/XVv5tD+mW3zctSUrFS/xOyulwTx7djph+qK007TuYd
	 vUwgk6OsTQ8fvSlsxidhBH8CAP/LQ54n7yTCWGzEJl2BSXCSxDhiGZYcnzJrlkpHn0pKQ
	 sLdKeZUCSWbhq8cm+baGmscCV8KsBkhG7/rx36W+vluHqOOXcnuHQvKuQexU1plXzO+zG
	 by4jw8djksPPsIOvwf3dcII23CDuJwDU0SvefhwxRaSTc+vEfwQmnqPuNtoDI/pGcXBIB
	 PSPkTni7JpgNRJGnmcImjVAurtCUlRe8pOh8gUtHBa9z4UzokKDf47nHjZJk0pWIAvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002208;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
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
	bh=lrg85YHcX84BwPGrYY2fbw9RJ9TDyonZHk3k57uOWsM=;
	b=DOjh6fJkLjTaPC7tp5tGzkuAGt93abyxvzFDH4EInuDE0SjlkPJewx5gyNX6MuHLiBCI
	 CIZgmE5/hFgVqesjPWzOyh6CoN5A05ZAvkvp8e4hGHn7yWdAWUjJJz2ORZU2x0nTVZwIG
	 GMH+UmlhqVcvu6nkHJd6Y+78VZBBvtRQRihNOwogFSizM9CefYnNzJN8dxkDNHmbH7ax6
	 JzrGP2xlSVX9eZOKX+xAOVI9jJSpsL/6ccqCiAA8myWODKphBET7QaZeXmmmJacqnwgwO
	 11TME+0Sp/kmNtEDYwNbhwkkXJg/1fIWmEqU81aV/d7VPB8buy1tjBxM4h0ehtqMiJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=ZlncScBP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.111
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022111.outbound.protection.outlook.com [40.107.43.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A6A9606A32C;
	Mon, 30 Nov 2026 01:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A6A9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=ZlncScBP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aOMd9y+cfg6ufRdVpxujrYZn+fNPklyfzGC+P3ACRho3Ff+0LYQNjsebe3xGZc2BOZdzHG6ADg3410ANNlBWZnuKtoo9hEJe8oObtI4zHtvruHZTXo4i5iBczPSrx0PzjnFsvPw5hYTA4U19rXrJWH1/kjGcOhXUJwGvx3PntoBM8jz4iQR0EWm7qnBCm/kGMXfr5LTQl+ufEzH4vY7URv0otLEFaVO+/I0irTCzBg8TJhJIGJpArhDJ8HTtt1XOT0ZcPyB5MrRef17qLy4VAeOuBEwF7TSWiNms5MqCfrECG+vswLqLsfg+AdXYxtJyd7rLzBM3ayjMVy+6qFrFHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lrg85YHcX84BwPGrYY2fbw9RJ9TDyonZHk3k57uOWsM=;
 b=ICxgljkSJyg/QDE/Rol91Ss4PS0/DeW45/L8kN7NZ2LLYuYPXCt08teVa7v7DyLLbfyXKYno+vmoLiqI8p7NMJ1r+rl3up/wkBX/vKwTm5ZoR/hnTmwUBG28i1nfHg+udBIvXux+N3vUqLFVe+/p0JE2A9QDfsWe/jRZeP/jtK8nDOoFRP7szhclewHkK2GMowGnGKBkxmF0upMD/4FrLqC45DIx2aCR7qgi2IKDKBilRgWnEYa6T+ruPQmBFAetaYuGoJwrHuplDVV1+dwGkpEufyTMlSSd+Wz/tFclWWajuXoGXaSBQpno5QtsRUasWFqY3QRz7gLwCPEsrUOA4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lrg85YHcX84BwPGrYY2fbw9RJ9TDyonZHk3k57uOWsM=;
 b=ZlncScBPsAH4zWQ2siRNZJsrYbWNOyu0DM6MPfkG/74yM6z5CqcL+LrshMM5VZE40ViY8crZwOmnHR8ZYFU9THvOukHnUZIrw2vjIdyk/n8ntpLFHTpkBWE6hN+g1ekthwJP+8R/yUlIiVuY3euwcQpen/5vG/zvs9Y1P5hwmU33zwrIq7r20z9+Pefx2bZ0FALxiFFqrScYPnZx+0YKSdjU0rqMwnP8QtfQjY8KIKUOpbSYYuvTm2qs8yT0AiDkFevQNF8JzFYyOiFdAJK+mqeAiMdPb6uXvNVT/nosGMfCK7AD/gYWz/K3c3XICeDN+Y5dXVj5v3YEutT+QttX8Q==
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 SEWP216MB988813.KORP216.PROD.OUTLOOK.COM (2603:1096:101:309::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 01:30:03 +0000
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be]) by SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 01:30:03 +0000
From: "jackson.lee" <jackson.lee@chipsnmedia.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, "mchehab@kernel.org"
	<mchehab@kernel.org>, "hverkuil-cisco@xs4all.nl" <hverkuil-cisco@xs4all.nl>,
	"bob.beckett@collabora.com" <bob.beckett@collabora.com>
CC: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "lafley.kim"
	<lafley.kim@chipsnmedia.com>, "b-brnich@ti.com" <b-brnich@ti.com>,
	"hverkuil@xs4all.nl" <hverkuil@xs4all.nl>, Nas Chung
	<nas.chung@chipsnmedia.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH v2 8/9] media: chips-media: wave5: restore the display
 flags after a flush
Thread-Topic: [PATCH v2 8/9] media: chips-media: wave5: restore the display
 flags after a flush
Thread-Index: AQHdcAs9rjB2xkUX30q8/VQJ8JlRYLdBPNcAgAS3lXA=
Date: Mon, 30 Nov 2026 01:30:03 +0000
Message-ID:
 <SLXP216MB11485745D3154429AC1E4E95ED4E2@SLXP216MB1148.KORP216.PROD.OUTLOOK.COM>
References: <20261109052853.110-1-jackson.lee@chipsnmedia.com>
	 <20261109052853.110-9-jackson.lee@chipsnmedia.com>
 <af92d9c302242d8470ee86ed5ede787b8a45f092.camel@collabora.com>
In-Reply-To: <af92d9c302242d8470ee86ed5ede787b8a45f092.camel@collabora.com>
Accept-Language: ko-KR, en-US
Content-Language: ko-KR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SLXP216MB1148:EE_|SEWP216MB988813:EE_
x-ms-office365-filtering-correlation-id: 19546d6a-309e-4a01-845b-08df4e817529
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|4143699003|18002099003|22082099003|10067099003|56012099006|261026140227099003|261021135927099003|261022105027099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info:
 lKtww5pMMPzwLDAGUSCQ+1fLoN2NOQcfBlV55Ar2JKr/dsvgjGmQb98PTbt+i+i39aIoxh0JIts/5LA0UjqK+6m55RR5d7wx0TD98dfr+fG5+fnG89NPIeiYCF/YAJOFjK3gMmC0kj9cHjJ8ZViOUpdOKcgJo2+5BFfoeZigNgzl3cdj1nee+oLgV8DUddzSXeViBtqYHodR2/KpI4w1hO0mI4etlL30mq9db2w3M55xbyGsK3IlCAJksylltGE47Hv5ckFqKmkj93r5CzN26bkuREW4gibVBAF/tk70rblNm0ej1hkK+VvS3+mG7gw23/9gAdUtKfebxYPIge4ROBU3uDNQSK8LJv4cP6Wsz5kDSpqvD992lDLwN0bPuVnoeZ3KZhZvRlP9rcthb4h/DdztTuArIf8dcIDq6xAacNDwDNGDdl1qivjWI9lV+ks9T6p755QT3+c85oDy5xAhQnI7R0RzUZ4lRNzGoKFtSFTGOjvoaoRO8dVlMeJr6BUIEkDGlYNdLQ3fhPgiPDtLLBWyVkvtHepGO8JGOHEmVLfiHsDKQihJpBS4tQj3UX7vOGpOThGa/cZyaEt9YQ7DLHCJZ9RxhAknOQpI8DBbWf8/oyfEqX+NPOLtz+aCDZ5fJnA/ftcxcDw/a5Uoqu2rBfINx/JagyDGmoOkhscLf9DfTOG+EsKfNiJCAQiOilQi/8bi8r00Z3Phuy8RMFPaOB2mzaUY0D5xk79XqjSXwvc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ko;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261021135927099003)(261022105027099003)(261028144727099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Rko2MDhoWXhHMnJ5cDNJN2ljTzhkZHZRSFgrc0FGMVZGZVAzOU5JcjdRazY1?=
 =?utf-8?B?OVpKekpoWTAreDlkdk5zWExvd01yZTY5K3czdzd4MFNjaDhXOGsvbHp0TEtl?=
 =?utf-8?B?RU9ncUpSa1FsYWZKcHM1NGNYRkpweGtWbExMZjg5K083aHVxa0R0UXc4OTZu?=
 =?utf-8?B?WmNFQ2cvZlVRQThpVUdXZTNRYmhmc1hBSWFCT3diQ2NCa3dLVUprUW4vR1Bm?=
 =?utf-8?B?bjZVVEFEUnRNV0NQT3FiT0pFV1A4Y091VUFKNkxONDd0dTBhakgwenlZZVZF?=
 =?utf-8?B?Y05lQnAvaCtDbTBha1EzYU5rQ2VvMjNHc2Q0OFZ0MHRNeFI5d3R0RDF4V09B?=
 =?utf-8?B?NlFPVkw5eVg3citPVmtYejFyOUd5N0lmaERFb0ZJV0pNaXZsNjNRZkxVbWVN?=
 =?utf-8?B?MmJFNFQ4dm9NaHFkRTJQdUVzaDZQQmY2eS8zWmVNWmJRMm0ydUVYSDhjbnNh?=
 =?utf-8?B?QTliblNlQ0xUYzNjNHVpWE5lVWI5aFl3emFXNVpBUnlkUkNxRDRjR291a1hl?=
 =?utf-8?B?S1ZOSFBnRmdHenNObXo0R2JReExRMmlqRnE1S3pwNVhoMVFrTjhRQWxKNUor?=
 =?utf-8?B?TkVGRFM0WEpwR3NVVHZBS0xGVktUQzVINzBOK0RWR2VnVVVmWk8wTDNJcFdt?=
 =?utf-8?B?T05NQU1Yb3Bzd0h0RXVtbVlZYS9BWjcxQm43SWQ2aGtLZ0dpdmxuMjR1dnBH?=
 =?utf-8?B?akl1dEF4QXpUWDJQT1BHNGJiQTRmVDBGM2p0TVRtL3dRVTVTNFI1c3ptUFp1?=
 =?utf-8?B?akNQS1lNOTBuUlpsNE9MRUFmVEQ0bTh6SktydFZsRytkVk1BRGlFak9ZejNE?=
 =?utf-8?B?WjE4SE9EdVpHQkcyTlBQb00wc1dxMzZtSkx6VVdQbzIyanJCUDRxYnVnbkhS?=
 =?utf-8?B?Z3dVYWpCbXpQUlNFQU83L3lneVpxenpqWWFHVG1GOFFXSm42K1J0T3BKd0V3?=
 =?utf-8?B?OTcvVldEeHFGQUtacnowZnd0Q2I0cEtTbFVsVGZRTlRjY1p4d3FwL2kwdXRU?=
 =?utf-8?B?L3Byd2kxbVFQZzFTMUpURWdoYlh2ZWdOZm5VM0hGclJFWjBKcTZIaEpaUFpx?=
 =?utf-8?B?L2xVSmpPTE1ZM24xUHhsRW9ZUEp2YUx3blo5NFI5RW1sZmV4bTFUWDNMSUp4?=
 =?utf-8?B?UzVycHI3UzRhclhCOFZ3cHNKOFFPaVhYV0JaOXpHNllYOE4vSGk1OWQvQnFQ?=
 =?utf-8?B?TGNsZ1B6aDV5ek9RcEZQaHgrVEVhamo5TW1EQm04RkpDWnV4OS9xTUVPaHBq?=
 =?utf-8?B?OGNXTUNyOE4xaHdUVldMKzdua1VoMGFFM3NrdlRpQzB5VGNyckRWNVJTbVRB?=
 =?utf-8?B?ZTZnaUhyR05FbTRaYmhmQUtaZmU4RGtFakFEL0ZTVmhCTGxORlVuTjViUkdl?=
 =?utf-8?B?Sm1VcEZDYkdGaXFjaHFKcXVxczgyeVcrZC9ZeExoYnRyN1RrWFVQd2J1ZG5v?=
 =?utf-8?B?bXpGVlU1YVE5RjNuejNkOVROTmUzbGF2LzFIajVLNURENmszWWRuNm5pSW05?=
 =?utf-8?B?N1MzN3lZU0V4Rklwc0gvNENOL3U5NVkxanJrUmxtdGV3MnpQY3BqT01mUzdD?=
 =?utf-8?B?bWN6NnBRKzNvSnFDaGIwMDc4cXZBRjN5QlZtdzlvdjlWeFlGdUMzNmQrUVlG?=
 =?utf-8?B?Ni9BL3ZPUStNQURRMmprK1BaaXBUN1FQM0swZ0EvTERrQVA3Zm5xZ013VXF6?=
 =?utf-8?B?djNFQm1XSm14amZJR2xNdXplNnBNSVFTQzR2aSthbWkwUmp2UHBkMnJzZmsw?=
 =?utf-8?B?Y2hxSEJDck5YV09OWDBTZlMwUE56aStRMEpqNFl1TGJIT1JwSkZFeGFhTks4?=
 =?utf-8?B?R2hjdEVPaEhJL281RGx0a00vMmFYSzBLenVoNC9IMUoxY3JnMkxGNlN4OG9X?=
 =?utf-8?B?TDkrMklMcWdVK0tRNnZIYVZOcEhhMTlKRzI4UFlMMXl0KzNSZ2pQOUNoODVv?=
 =?utf-8?B?YitKbDFocXZZUEJ2dzV0UHEza05oWS91RlorcmRpWjVDT1dyVVpsMTdYNEdj?=
 =?utf-8?B?QjRMRG51VTRQNEV0dUxSL3N4RTF3NDJyQnM2OUZlZFYvMFM1ZjZzN3dTYm1Y?=
 =?utf-8?B?VitydllVQnZ1Yk1UWFN6OEp6ODRjcUN0SHlJZGU2RWJKbEVOcmtyTzFYVDZH?=
 =?utf-8?B?Y3VxOURIUzZVa2QrYjhDSHI5TDcxdEZYQW53Zll1WDUxaVQvV0w2TEFpMFh0?=
 =?utf-8?B?bUU1eWpzT21VbUEydVZSNy9NQUhHalp2dTUxZVlwS0cxMEc2bUhRNE5qOVk4?=
 =?utf-8?B?Y1NYL1BSbEU3VExBc0lNVWJlNG1vQ2hFcnkrWmpPVUJ0djN6dThUWXA1RCtC?=
 =?utf-8?B?R2Z1MTNFRCtPY2ordCtkK3FUYUdBTHprT2Z4MnU2dnNyUnpSY0duZz09?=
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
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 19546d6a-309e-4a01-845b-08df4e817529
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 01:30:03.3116
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WEqrNBOdKKlFpaOouXisz4nzWZXjnC4ye763qpiutpRmJz1Tcfgxw12vEPyx4vob47T9STEOvepujjTqWxm5aFrrTHk6EZfTrI+XRntj75o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEWP216MB988813

SGkgTmljb2xhcywNCg0KDQoNCj4gKwkJZHJpdmVyX293bnMgPSAhbWFya19hbGwgJiYNCj4gKwkJ
CSAgICAgICh2Yi0+c3RhdGUgPT0gVkIyX0JVRl9TVEFURV9RVUVVRUQgfHwNCj4gKwkJCSAgICAg
ICB2Yi0+c3RhdGUgPT0gVkIyX0JVRl9TVEFURV9BQ1RJVkUpOw0KPg0KPiBJdHMgdW5jbGVhciwg
aW5zaWRlIHRoZSBmcmFtZXdvcmsgdGhlIGRyaXZlciBvbmx5IG93bnMgdGhlIEFDVElWRQ0KPiBi
dWZmZXIsIGFyZSB5b3Ugc3VyZSB5b3Ugd2FudGVkIHRvIGNhbGwgdGhpcyBvd25lZD8NCg0KWW91
IGFyZSByaWdodC4gQSBRVUVVRUQgYnVmZmVyIGlzIHN0aWxsIGhlbGQgYnkgdmIyIGFuZCBoYXMg
bm90IGJlZW4NCnBhc3NlZCB0byBidWZfcXVldWUoKSB5ZXQsIHNvIGNhbGxpbmcgaXQgZHJpdmVy
LW93bmVkIGlzIHdyb25nLg0KDQpJbiB0aGUgbmV4dCB2ZXJzaW9uIHRoZSBjaGVjayBpcyBvbiBW
QjJfQlVGX1NUQVRFX0FDVElWRSBvbmx5LCBhbmQgdGhlDQp2YXJpYWJsZSBhbmQgdGhlIGNvbW1l
bnRzIHNheSAicXVldWVkIGluIHRoZSBkcml2ZXIiIGluc3RlYWQgb2YNCiJvd25lZCIuDQoNCj4g
KwkvKg0KPiArCSAqIFRoZSBmbHVzaCBjbGVhcnMgdGhlIGRpc3BsYXkgZmxhZ3MsIHNvIGV2ZXJ5
IGZyYW1lIGJ1ZmZlciBub3cgbG9va3MNCj4gKwkgKiBmcmVlIC0tIGluY2x1ZGluZyB0aGUgb25l
cyB1c2Vyc3BhY2UgaXMgc3RpbGwgaG9sZGluZy4gT25seSB0aGUNCj4gKwkgKiBidWZmZXJzIHRo
YXQgaGFwcGVuZWQgdG8gYmUgcXVldWVkIHdoZW4gdGhlIGZsdXNoIHJhbiB3ZXJlIG1hcmtlZA0K
PiArCSAqIGFnYWluLCBhbmQgdXNlcnNwYWNlIGNsZWFycyB0aG9zZSBhcyBpdCByZS1xdWV1ZXMg
dGhlbSwgd2hpY2ggbGVhdmVzDQo+ICsJICogdGhlIG9uZXMgaXQga2VwdCB1bm1hcmtlZDogdGhl
IG5leHQgcGljdHVyZXMgYXJlIGRlY29kZWQgc3RyYWlnaHQNCj4gKwkgKiBpbnRvIGJ1ZmZlcnMg
dGhlIGFwcGxpY2F0aW9uIG93bnMgYW5kIGZpbmlzaF9kZWNvZGUoKSBjYW5ub3QgZmluZA0KPiAr
CSAqIHRoZW0gaW4gdGhlIHF1ZXVlIGFueSBtb3JlLg0KPiArCSAqDQo+ICsJICogTWFyayBldmVy
eXRoaW5nLCB0aGVuIGhhbmQgYmFjayBqdXN0IHdoYXQgaXMgcXVldWVkLCB0aGUgc2FtZSB3YXkN
Cj4gKwkgKiB3YXZlNV9wcmVwYXJlX2ZiKCkgZXN0YWJsaXNoZXMgdGhlIGZsYWdzIGluIHRoZSBm
aXJzdCBwbGFjZS4NCj4gKwkgKi8NCj4NCj4gVGhpcyBpcyB2ZXJ5IGxvbmcgYW5kIHVuc3VhbCwg
Y2FuIHlvdSBmaW5kIGEgd2F5IHRvIHNpbXBseSBzYXkgd2hhdA0KPiB5b3Ugd2FudCB0byBhY2hp
ZXZlPyBTb21lb25lIHdpbGwgcmFmYWN0b3IgdGhlIGNvZGUgc29tZWRheQ0KPiAoaG9wZWZ1bGx5
KSBhbmQgdGhpcyB3aWxsIGV2ZW50dWFsbHkgYmUgb3V0ZGF0ZWQuDQoNCkFncmVlZCwgdGhlIGhp
c3RvcnkgYmVsb25ncyBpbiB0aGUgY29tbWl0IG1lc3NhZ2UuIEluIHRoZSBuZXh0IHZlcnNpb24N
Cml0IGlzIGp1c3Q6DQoNCgkvKiBUaGUgZmx1c2ggY2xlYXJzIHRoZSBkaXNwbGF5IGZsYWdzLCBz
byBzZXQgdGhlbSBhZ2Fpbi4gKi8NCg0KVGhhbmtzLA0KSmFja3Nvbg0K
