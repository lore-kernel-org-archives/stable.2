Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796126923;
	b=rZ6EDvmnEOTlt+APfXa6pwLU9uMIRxC9LgWw8FBmwkHt63z0v0SHS6XftlZhmSShC44K
	 OmvFGZirR1KLohsGnqPqgKZ8mglrWaREBTNNHqYfjT3h9UJW+xJGO7c3vtSCfsjrjsIBm
	 oR3o8vEbINU4hrH/UfPxELz74+QX1gGOofKVTf/CExCtKwjpglT6hAZ300NHnhtICZHYq
	 IHhJ2nyaFh/sHK1oPbsIbbSTJLdwLrBpib1hj0tuRsWToaCBaaYFoeP4oxocqMoMe44f4
	 RXDzxPKohSu8DLjUO+Fjc74/JUk9bAzeosNZtuE0ot1U5CTwsUupXdbOHShrQpdE/wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126923;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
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
	bh=8Brfm1hC2I7a1Pw6OLmzmjpObIRAIfO5ZaGKqQ+SqJ4=;
	b=0fZXQ23raKpVVgdldZ8A+Ni5/LNdIEuRpMlXMTp98/HKzYIcK4sgoLNfp/LBX8SJJba/
	 7hRKqF1YQqV2EUVLD1Wj0hz57H5jIv+m3N9CWAixNbWcjk9jRO/w7V7SFyuSBitbvyD4N
	 xIJxCsinwDIdigun+nRyyK9TRHPLW6HHiY9HllBTcfx1ZCfm5mIhfHpqlwEfIYqrBJJWV
	 t7nfSEudrHnOl232mGkyrXkmDxZyrMHLrriSxeRG2q0JXz1+usMMQh+saXCaTevvDUVpS
	 rGFNRm9u1skCi1FPrTV+9HjsgGpEUH2674ouKlJsT14z485pqyiMfGuO7TDZLeKAgiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=jl9lsli6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.40
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013040.outbound.protection.outlook.com [52.101.83.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB373606A31A;
	Tue,  1 Dec 2026 12:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB373606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=jl9lsli6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ObsMFM4B42vsA51s7BBJFMgTvESjNsHFPh9GoYOCgI3KAi2IibNhmtAlJssQxvtbbc1TDCzEL1fkpSjBMHwFPMxjt17r/rRzZZc+gEjchxlyYl7KaTUXvudska4PcY/uPMk1NKyl1d+AfMwy033YKS+9CbmvR76CNuPwDvwF21pd1EMxMvDGTHqmkHpRchrd2BOwpYDHmCJJptUEJqCgGbYu7NPCNsY9kac9KNshXVNeSnJaRtmbksaYiS4gpH0UZD3xG77xts/MJz+TV10jqYbk+/3MQzlU53v6bEWKXU5CQcWFQa67wxSwhs3fVmb744ezryLZpPjpivDR1Iv7+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Brfm1hC2I7a1Pw6OLmzmjpObIRAIfO5ZaGKqQ+SqJ4=;
 b=P/JFJqqgjW6chtqY5RcdaRV12//UFdjsjBmCkXPT6DJ1xbfrmoZoWgHwKQx/NQpU45kQxs9VbP8CBhrz+tld4IB4ZceFDVaL/xsaA9u0bDlhCtd5g2IH9iezmgefm2jyIyxH4c72M03WSaRZeH9Tqby5Y3J+3TujA2XsRpst8tC8i0LJgDpuwEwNUoDltJK2e+eG/CqhanEQSoY6mFHSaQ6fQzQ4OZdLL+XiLlhtoQ3qMV1YjgR52ydrHrNhulL0ThzBZxYkVMSzmF+26J+KcDArskSP6vV9z2AZVxIZXRzmc2fWqk4zIGLkpxJ0iYuw89PYfMkE9Bq/7UIv3UodAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8Brfm1hC2I7a1Pw6OLmzmjpObIRAIfO5ZaGKqQ+SqJ4=;
 b=jl9lsli6te++Wxodl7PmFe6f303+jm/+YiDeDqIZlA9Ckq9BtywZ2S7HGyj4GMyeZ36ZLsXWJxnQXnpZRj2IUURmiOpxbk4b9QpEu3/JOT9eOHXAd813AvykEfK3EoYwk88qMaMIQLfxeEGgcB+AHfejkTNUCXHzsBozUmurUh2QwfVsJoqTP6oYYt7syUqbaw3VpfTWqFF6fVziltPTPhY8nc2gvW4IIzPwUsugcE8bTpGw2P/6/UoJ2fjOBZAUBGDKnW1mEEV5vGaJRnlQvlG9FiXIxMn1crwhkryIcLRQy7NPUDh+pw5gfHZN48jVIsPq8/zUMN42JwAkPPvlfA==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by PAVPR10MB7233.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:102:311::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 12:08:36 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 12:08:36 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "mhun512@gmail.com" <mhun512@gmail.com>, "myungjoo.ham@samsung.com"
	<myungjoo.ham@samsung.com>, "cw00.choi@samsung.com" <cw00.choi@samsung.com>,
	"krzk@kernel.org" <krzk@kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"ae878000@gmail.com" <ae878000@gmail.com>
Subject: Re: [PATCH] extcon: ptn5150: request the IRQ after the resources its
 work uses
Thread-Topic: [PATCH] extcon: ptn5150: request the IRQ after the resources its
 work uses
Thread-Index: AQHdgYyx6nG91n4pVkWxYoSMwF9tCA==
Date: Tue, 1 Dec 2026 12:08:36 +0000
Message-ID: <2dff279126fdbab8b5299aad87f5ab7223be4342.camel@siemens.com>
References: <20261112070355.38837-1-mhun512@gmail.com>
In-Reply-To: <20261112070355.38837-1-mhun512@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|PAVPR10MB7233:EE_
x-ms-office365-filtering-correlation-id: 021610db-bef2-4d99-9065-08df4fa3d424
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261009223027099003|55112099003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 hQuom8bZoS0ewaKu16eW+f9OkwG7k4mzaMpzB/gR45QPUx6GN1UfiZ06fLB8eHQlNxQeBuYeM1yT05FXI9U9XpQB9lWjsvtWAnyS00PtRNEazOfS790xlbSXPSKADWAij6ekSk9bz3L9wB0yDXaS1gAPfKOzLRKenEU9dWLUCgiTEoL4Twj/w2QsX96hnLivk2ytgRyoOspNpd//VspjnlopUkwq4fY82vEJOp8TizmsN08CHIUaNODQx4hA7wbPaPLAb1mnGtww4PthXpHJ0TksDfY+VQlxG958ZlCUfG/ryqKU8LsETVApDINwS2oE4rsnEWXIdJLrt20oFoabKdHy0SSquciWRU02dsH9XN7Ah5fNARzOXLNDfUrTxJt4CQDNW0/yAEPpjh0TiraAWMzUPq0lkw+h+ryCbM7qhOovq/7qJ8G/XEUHiDMWm29FlMUp9ItQn58xMfHNTUNA229NpTzPgUGGcuKNGWLmlviE9H70iuP7ESbg2JuZ4DLNPiaMPPp0ueESaN32nDUGqifdePhbCHJBkhSzdabDglPA2rcQsbRgjvO3T9KX67yWHwLysAUDNGuL/+BdYVAHvk+aE9GgnigmpvpxXgDwGO4uX7NyAEX+urX9NUQa7FDPkcNGhs1jDyrHex5r07xgFl0dWG294GCzKvLQX1+ZEZ4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(55112099003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cFlTekN2OHRqT1NDRVNiZmxRd3RIVmhGMHFNekhLOHozQkNuU3R6L1RFTmlJ?=
 =?utf-8?B?aEIvSkxXaXArM1N3bnBmbjFqSGRQSll0d1JzN1pGRy85QmUxM0kxRjV2OU52?=
 =?utf-8?B?ZmJXY1FrbXJJVzVIdUJ5Q1Frc0RIWENabGo2ZzB1TVBTVVlaSVJCeWxvbHN5?=
 =?utf-8?B?bVE0SExtZ0ZQbzMwWnNOUEU1blhBb0lCU1drRU9GU1N2QnkvR1RtbmNxOVVw?=
 =?utf-8?B?TFBGbWtSRjVuWFo5QU5URElPTFdtNXdlWUN3TUJwRFNrUy93R2tjSWViMmhM?=
 =?utf-8?B?aXhrREJYbTR1SmFmWk45SVJFRVN0bGpzQjVaVVJvMDd2dTcyZ2NUMitTb0Y2?=
 =?utf-8?B?blZuSmJjbTd1ZUhpNTdqU2pBR1ZhZTBGcit0bFdnL3MraEZKRlNOblhMSnkz?=
 =?utf-8?B?VTZBb056OUJNMktaZHI2eWc4RERuT29FdEZMYWJaanRkT21aSHIzcE44VVVq?=
 =?utf-8?B?d0pmVUgwUkdhZnQ1V3g4bTcxNXV1NUJZQXJOWlJTb2Z4TjIyVGFTbUIxYXAv?=
 =?utf-8?B?bHBZT2RiMllOZHVBWmJwOTFsTDlja2dWTzBHNloxMUJwVFhvckNQUXRwYXBi?=
 =?utf-8?B?bEdSMVBka1dObEFPbDdjNk9OZDNCRXBGT05rNWN3QkdLWE1GcVd6Z3ZOZDRJ?=
 =?utf-8?B?TEVkVWdMdUJzemJPVDZ1N0xGSjZiT2p3Yko1YTFXTUxUbnVXTnNKTE5ZYml1?=
 =?utf-8?B?Z2p1bGl3Y1FZRzRjVjRBRXJ6ZDdRUndLUUlvZTRpQktycFhYU0xMQ25seVFl?=
 =?utf-8?B?cHZSb3hnaE9WTDh1bUJPQ2FCK3hBMFJUNnc0LytCbll6QW5XcHhHZkNKVldx?=
 =?utf-8?B?cGs3bUFSY2tBUWRvYUQ0OGJVTElVYnZKS3M0UWo0SVNrYWpUQWJPTWNTQjBH?=
 =?utf-8?B?Wld2bXpOTEUrM2szTzJwQlAvbWVVNUFqUzRNcDdlSTk1bnR4Sm9GWjJET3po?=
 =?utf-8?B?a1ZNTkxER3Z4dU5mbFU1TE9VSGtEMlRENjYrajA3Z3J1NVEvU2grWGQyaEt6?=
 =?utf-8?B?YnoxVGtScnhEMWNnTVYwWTZhUm5KQU1hYXlRWTVtMlZRUFJPaW5SV3FLYU9O?=
 =?utf-8?B?VGlxb2tvOEpSNVZwMVhpZmZLYXNDY3dqY0ZVdWF2RXFxYjJ2TEY0TlYvYy81?=
 =?utf-8?B?MFFsVEpoRGtrcXNtdHpiK0dSQVBNdHVOSG9EMzZ4MnNDVWNnZUZYQ0ZxaXVJ?=
 =?utf-8?B?LzRCSEEvQk9BQktucU5Eb2JvNlc1ZElPWGVvVzBxaFJTT2wweVhoREo3Q0Jy?=
 =?utf-8?B?aTdWZE5wL3ZOekR3Qmh4L3lsZzk4UmU0MVhncmZyYy94c3pRVEdCZ2lwaiti?=
 =?utf-8?B?RWNSZVN6ZzhRMkM2OEtRdWROcWR4QzBaMDFxVk9pZlF5MEt4K1I1SGhxbjc0?=
 =?utf-8?B?WmJPNVZSLys4Zm1lS1Y4WE5RUmpZR0VUTjJXOUJZRGV0akM1WFQ1dFlRZFAy?=
 =?utf-8?B?d29mckdSSkxLUlJFbkorY0lqaXV2cDBZSVRvV2Z2S0hJS3FoeXdSZGMxbXRR?=
 =?utf-8?B?MmJoZmRQaktwSHVPK1NXWkNhUEEvZWpLWUswbmdPdFU4bVdXa2ZxWEVkNkZK?=
 =?utf-8?B?ZWs3UTBpTkJlaGJFUDQyTG5aZkIrUXVCODhKLzErdUc4WktxSG9kVzZGc3Rx?=
 =?utf-8?B?MitIeDlsbHhwUGRrSENPK2JIOFhtZGVXYXhOa1QxdVp4VkhBZCtta3VOWGs2?=
 =?utf-8?B?UHZSSEJkRTRPTmxWTmk5dStKeFZaUHArSTNrZmo0alJ4ZE9MbzI5WVloR2g0?=
 =?utf-8?B?WWVDMVFWVDVqSVZnS0NlVWhkbDFCMHJRM2o4NnoyelEyVm9PQTgwektUaEV4?=
 =?utf-8?B?ODNLUC9IUGJiQjJYRXlNZGtxYXpWOTZ1VkJ5V1dWRzdsQzRCVXFKNFhsUUJh?=
 =?utf-8?B?L3pKVUNFWFhPZHk1UzdRS0FYVUh6NU55TlRRSWlBdnI2Q3NwTDArNFo1RHBG?=
 =?utf-8?B?aUluSWZvSkwxVXFjbzg5a2FrVWFYU2d5dmdRd25SbGFnRCs3UXJ6d21tQzlh?=
 =?utf-8?B?cmNheEw0UnhsdzhJcG9WeU16MUNVVGUrMHU4QlEvVTcrdnhOSHF1Q2U3czRY?=
 =?utf-8?B?Tm4xWk1GbFo2Yk10ZG5xWk1qOXhWTUhKNGNiK0licmNDdjBnVmFHdWNhNGgr?=
 =?utf-8?B?akNOVmdLSVFMWThCdmJyMXRiN0pPQW5NbG54Y3IrajRCdnFIdm5jRDRvTEpt?=
 =?utf-8?B?UUsvWEdnaGlsclJMV1lXb3ExM3VKMXE4WUpqK3BidTh4VllMdEdxdjZlSVgz?=
 =?utf-8?B?YS9XQWJBWUFMNVduejh1eU5Hc2FOT3d1ekc4b0EzeTRWWWxwRXFoTkc1U2tw?=
 =?utf-8?B?bDhHL3kwQldJZCtVSjhGNW1IQzJCN29TcGpmRXR1eStOOVRJY2RQc1NpTCtE?=
 =?utf-8?Q?kpCUIXnBIA3Xt3Vo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6EAC5490CDAEB142AAC9356AB1BC3B02@EURPRD10.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: siemens.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 021610db-bef2-4d99-9065-08df4fa3d424
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 12:08:36.6936
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TqWg55CPa2vuVloX0OvnGR2ki5r+LM2BbtI7YOK7W1pgO6m2biGewZ6cstgbgRQ486OeBXUlMRojlkO53oDHDt/8PiAtMb1SPrsA5Be4WyM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7233

SGkhDQoNCk9uIFRodSwgMjAyNi0xMS0xMiBhdCAwMjowMyAtMDUwMCwgTXllb25naHVuIFBhayB3
cm90ZToNCj4gVGhlIElSUSBpcyByZXF1ZXN0ZWQgYmVmb3JlIHRoZSB3b3JrIGNsZWFudXAgYWN0
aW9uIGlzIHJlZ2lzdGVyZWQuDQo+IE9uIHVuYmluZCwgZGV2cmVzIGNhbmNlbHMgaXJxX3dvcmsg
YW5kIHJlbGVhc2VzIGl0cyBzd2l0Y2hlcyBiZWZvcmUNCj4gZnJlZWluZyB0aGUgSVJRLCBhbGxv
d2luZyBhbiBpbnRlcnJ1cHQgdG8gcXVldWUgd29yayBhZ2FpbnN0IHJlbGVhc2VkDQo+IHJlc291
cmNlcy4gRWFybGllciBwcm9iZSBmYWlsdXJlcyBjYW4gbGVhdmUgdGhlIHdvcmsgdW5jYW5jZWxs
ZWQuDQo+IA0KPiBSZXF1ZXN0IHRoZSBJUlEgYWZ0ZXIgcmVnaXN0ZXJpbmcgdGhlIGNsZWFudXAg
YWN0aW9uIHNvIGRldnJlcyBmcmVlcw0KPiBpdCBiZWZvcmUgY2FuY2VsbGluZyB0aGUgd29yayBh
bmQgcmVsZWFzaW5nIGl0cyByZXNvdXJjZXMuIEtlZXANCj4gcHRuNTE1MF9pbml0X2Rldl90eXBl
KCkgYWZ0ZXIgdGhlIElSUSByZXF1ZXN0OiBjbGVhcmluZyBwZW5kaW5nIHN0YXR1cw0KPiBiZWZv
cmUgaW5zdGFsbGluZyB0aGUgZmFsbGluZy1lZGdlIGhhbmRsZXIgY2FuIGxvc2UgYW4gaW50ZXJy
dXB0Lg0KPiANCj4gRm91bmQgYnkgYSBzdGF0aWMgYW5hbHlzaXMgdG9vbCB1bmRlciBkZXZlbG9w
bWVudC4NCj4gDQo+IENvbXBpbGUtdGVzdGVkIHdpdGggVz0xIGZvciBhcm02NCBhbmQgeDg2XzY0
Lg0KPiBOb3QgdGVzdGVkIG9uIGhhcmR3YXJlLg0KPiANCj4gRml4ZXM6IDc4MmNkOTM5Y2JlMCAo
ImV4dGNvbjogcHRuNTE1MDogQWRkIHF1ZXVlIHdvcmsgc3luYyBiZWZvcmUgZHJpdmVyIHJlbGVh
c2UiKQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBDby1kZXZlbG9wZWQtYnk6IElq
YWUgS2ltIDxhZTg3ODAwMEBnbWFpbC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IElqYWUgS2ltIDxh
ZTg3ODAwMEBnbWFpbC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IE15ZW9uZ2h1biBQYWsgPG1odW41
MTJAZ21haWwuY29tPg0KDQpSZW1pbmRzIG1lIG9mIG15IHBhdGNoIGZyb20gSmFuIDI2IFsxXS4N
CkknbSBndWlsdHkgb2YgbWl4aW5nIHR3byBpc3N1ZXMgaW50byBvbmUgcGF0Y2ggdGhvdWdoLg0K
DQpJIGFjdHVhbGx5IGV4cGVjdGVkIHRoZSBwYXRjaCB0byBsYW5kIHNvbWV3aGVyZSBhZnRlciBh
bG1vc3QgYSB5ZWFyIGluDQpleHRjb24tdGVzdGluZywgYnV0IGl0IHNlZW1zIHRvIGpzdXQgZGlz
YXBwZWFyPw0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwMTI3MTYwNTEy
LjU3NzczNS0xLWFsZXhhbmRlci5zdmVyZGxpbkBzaWVtZW5zLmNvbS8NCg0KPiAtLS0NCj4gDQo+
ICBkcml2ZXJzL2V4dGNvbi9leHRjb24tcHRuNTE1MC5jIHwgMzAgKysrKysrKysrKysrKysrLS0t
LS0tLS0tLS0tLS0tDQo+ICAxIGZpbGUgY2hhbmdlZCwgMTUgaW5zZXJ0aW9ucygrKSwgMTUgZGVs
ZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9leHRjb24vZXh0Y29uLXB0bjUx
NTAuYyBiL2RyaXZlcnMvZXh0Y29uL2V4dGNvbi1wdG41MTUwLmMNCj4gaW5kZXggMGI5NmI1OGI0
MjEyLi42ZWU0ZWRkN2FkYmQgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZXh0Y29uL2V4dGNvbi1w
dG41MTUwLmMNCj4gKysrIGIvZHJpdmVycy9leHRjb24vZXh0Y29uLXB0bjUxNTAuYw0KPiBAQCAt
MzA3LDE2ICszMDcsNiBAQCBzdGF0aWMgaW50IHB0bjUxNTBfaTJjX3Byb2JlKHN0cnVjdCBpMmNf
Y2xpZW50ICppMmMpDQo+ICAJCX0NCj4gIAl9DQo+ICANCj4gLQlyZXQgPSBkZXZtX3JlcXVlc3Rf
dGhyZWFkZWRfaXJxKGRldiwgaW5mby0+aXJxLCBOVUxMLA0KPiAtCQkJCQlwdG41MTUwX2lycV9o
YW5kbGVyLA0KPiAtCQkJCQlJUlFGX1RSSUdHRVJfRkFMTElORyB8DQo+IC0JCQkJCUlSUUZfT05F
U0hPVCwNCj4gLQkJCQkJaTJjLT5uYW1lLCBpbmZvKTsNCj4gLQlpZiAocmV0IDwgMCkgew0KPiAt
CQlkZXZfZXJyKGRldiwgImZhaWxlZCB0byByZXF1ZXN0IGhhbmRsZXIgZm9yIElOVEIgSVJRXG4i
KTsNCj4gLQkJcmV0dXJuIHJldDsNCj4gLQl9DQo+IC0NCj4gIAkvKiBBbGxvY2F0ZSBleHRjb24g
ZGV2aWNlICovDQo+ICAJaW5mby0+ZWRldiA9IGRldm1fZXh0Y29uX2Rldl9hbGxvY2F0ZShpbmZv
LT5kZXYsIHB0bjUxNTBfZXh0Y29uX2NhYmxlKTsNCj4gIAlpZiAoSVNfRVJSKGluZm8tPmVkZXYp
KSB7DQo+IEBAIC0zMzgsMTEgKzMyOCw2IEBAIHN0YXRpYyBpbnQgcHRuNTE1MF9pMmNfcHJvYmUo
c3RydWN0IGkyY19jbGllbnQgKmkyYykNCj4gIAlleHRjb25fc2V0X3Byb3BlcnR5X2NhcGFiaWxp
dHkoaW5mby0+ZWRldiwgRVhUQ09OX1VTQl9IT1NULA0KPiAgCQkJCQlFWFRDT05fUFJPUF9VU0Jf
VFlQRUNfUE9MQVJJVFkpOw0KPiAgDQo+IC0JLyogSW5pdGlhbGl6ZSBQVE41MTUwIGRldmljZSBh
bmQgcHJpbnQgdmVuZG9yIGlkIGFuZCB2ZXJzaW9uIGlkICovDQo+IC0JcmV0ID0gcHRuNTE1MF9p
bml0X2Rldl90eXBlKGluZm8pOw0KPiAtCWlmIChyZXQpDQo+IC0JCXJldHVybiAtRUlOVkFMOw0K
PiAtDQo+ICAJY29ubmVjdG9yID0gZGV2aWNlX2dldF9uYW1lZF9jaGlsZF9ub2RlKGRldiwgImNv
bm5lY3RvciIpOw0KPiAgCWlmIChjb25uZWN0b3IpIHsNCj4gIAkJaW5mby0+b3JpZW50X3N3ID0g
Zndub2RlX3R5cGVjX3N3aXRjaF9nZXQoY29ubmVjdG9yKTsNCj4gQEAgLTM2Miw2ICszNDcsMjEg
QEAgc3RhdGljIGludCBwdG41MTUwX2kyY19wcm9iZShzdHJ1Y3QgaTJjX2NsaWVudCAqaTJjKQ0K
PiAgCWlmIChyZXQpDQo+ICAJCXJldHVybiByZXQ7DQo+ICANCj4gKwlyZXQgPSBkZXZtX3JlcXVl
c3RfdGhyZWFkZWRfaXJxKGRldiwgaW5mby0+aXJxLCBOVUxMLA0KPiArCQkJCQlwdG41MTUwX2ly
cV9oYW5kbGVyLA0KPiArCQkJCQlJUlFGX1RSSUdHRVJfRkFMTElORyB8DQo+ICsJCQkJCUlSUUZf
T05FU0hPVCwNCj4gKwkJCQkJaTJjLT5uYW1lLCBpbmZvKTsNCj4gKwlpZiAocmV0IDwgMCkgew0K
PiArCQlkZXZfZXJyKGRldiwgImZhaWxlZCB0byByZXF1ZXN0IGhhbmRsZXIgZm9yIElOVEIgSVJR
XG4iKTsNCj4gKwkJcmV0dXJuIHJldDsNCj4gKwl9DQo+ICsNCj4gKwkvKiBJbml0aWFsaXplIFBU
TjUxNTAgZGV2aWNlIGFuZCBwcmludCB2ZW5kb3IgaWQgYW5kIHZlcnNpb24gaWQgKi8NCj4gKwly
ZXQgPSBwdG41MTUwX2luaXRfZGV2X3R5cGUoaW5mbyk7DQo+ICsJaWYgKHJldCkNCj4gKwkJcmV0
dXJuIC1FSU5WQUw7DQo+ICsNCj4gIAkvKg0KPiAgCSAqIFVwZGF0ZSBjdXJyZW50IGV4dGNvbiBz
dGF0ZSBpZiBmb3IgZXhhbXBsZSBPVEcgY29ubmVjdGlvbiB3YXMgdGhlcmUNCj4gIAkgKiBiZWZv
cmUgdGhlIHByb2JlDQo+IA0KPiBiYXNlLWNvbW1pdDogNjMwMDU5YTVhNjMyMzc3YjliN2I0ODdi
YWNjZGU5MmI3YWUxZGQ0Nw0KDQotLSANCkFsZXhhbmRlciBTdmVyZGxpbg0KU2llbWVucyBBRw0K
d3d3LnNpZW1lbnMuY29tDQo=
