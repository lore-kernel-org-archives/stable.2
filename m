Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796217015;
	b=SOGKCR1PuKmiF793e8d4ib0nNgmOGjpZkf/I15HqxQCJ9nsMWZ8wUrJiH42Ff7HqQHY9
	 yNXnf1j4LqeU46lT4zhqu0gKKIrUNP+DotlYA0y2ZQ/iB/js5868eKi6xLtGLveUgP4vG
	 Zzw0xU6aKo0rGLTEsC8CK2761DIYeLIc62fmBjyknNQCg3JAZrvZu3kO7RoMDOZKG6qV0
	 lEQjGwYXFebtv0nTk9jOkcGbX67VHQBLDQ4zUIOLT2sxm8eMwQ5t+zVNiGOrC4PbEvgzP
	 GEDd1XN3/2q4rPbeTPkbH7kVnXvl1y1lBheP3BQ98Kfm0u45G0KjpbA2aCSIk0y6qVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217015;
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
	bh=ZBl79zzD6X0ivFvx1GFHepV2+OzA6Ra3xbgoLWJ1nsg=;
	b=Qa6+fTfZo98AmZrqRgZysyHfxE36wvJ6/OAi42zaXkaDkDxJhz1TfyJ8+/oeSRDBLNXD
	 MjczKrUfRB+kRPAuaAVrnB/zNLxStcVbPVn5s13+Byt62yhHz4uMLLyaQuJZsCLNTpXkN
	 lMXdnSKB2Gi6cSFx9L++4deEIpvFia8HCusApxx8zJB/cQZ1EmdF66uz5mn6f4f1VNSiy
	 PutDMAjfRaYFb/ILiod7WrgfoyCs/D7xypX+gZutRlCXmtPiVfXOlbuCit+ejhSEA2h8O
	 mLLhbnTRCqn1+j8Gd14xaj+WWJG0O+O8BfmZO+iXUrjAlcYGVbV5VgVbrsvPDQcbqXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=prP1Epwj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.41
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011041.outbound.protection.outlook.com [52.101.70.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDD1606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 13:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDD1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=prP1Epwj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QedoZyVV82Ii4ngsUmpgow3kv0uhLGVhAPCoTQQpjEIpaCz9kQvE71f60moswyLjYJxD+u5Nty0c5zBMfgyIfPP1n0lU/4d2xQrCvn9MiECXSPnODx32hoBNNpLX1LysH8371jUY2s7Qu/Odj0gxa3WtCHef0cMHilBTsOmoNdsHvbS0G3gFtISaIYqxLlMYr3r0NDHOFtp9OpYuVIq6nZ50EfF2qd12F2MImyZm7HPJFU1SYsRBx2HBRegrzvW3onKtRb+UPuZLTgh5uHRJCRvJz1o2epSTl/jJsYfSwVmwMw0B23WD1YyVs4gKI5jH3AfVz9sCBUTqJmnp2jMG9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZBl79zzD6X0ivFvx1GFHepV2+OzA6Ra3xbgoLWJ1nsg=;
 b=JCx/fj7l4uPKT7ytEY1oIksOrjSpJONKqfNJc9e+TR0i4B/1DtHyWO0w1g6+EYk06DvLzYzGuaRYAuj8WkYH4+dOd6FcOk1L1mvf8goQy5PI5OBPqKS6e0eiLaLXkPSnYDCy4mfJBQLOhJfJWWXUbrYMjXnF/RrXfaN+h9BAhVyXnf6JNRx0el8NijyGUR2QkidINkTgyUsOQGb08+Y6bTdAhMpv4J+MNZtr4uJ4wWDodNZs2Lf+wjBAJJP5j5K+f9AhrAHeOriBbI+lRuxpkwMwUxtrJ824EojykgJG1rj8EvtwoaepE/YA2SY54vd///Dn7H1qObCAevsegPPbDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZBl79zzD6X0ivFvx1GFHepV2+OzA6Ra3xbgoLWJ1nsg=;
 b=prP1EpwjnT+SbUluIAr2bzU61e7KvoUAHnpRwl4AlFgUS5OlPa0JFfJoy352o8zXpZ9BNtIVsxvbphXzjq1/FPsQN4Fzjp3IUANh3POBIO6ptpKFIuQclOYfx4FeRCH7FSpmlSHzab9fF6rIsXkQGHamqDqkVPb6g7PLm+WEYId1riEKFDdfKzK8x6hckjAQHqEdZv8FkdtJJM1jR2Iqnf91y5T2bJ713sr7iwxGGk+o96BzzMgIJHZ/PX9kizAspu6T+xkghvbdMh8WR+XgQ6xbd8KuwgbWYQ6Lo4AyMfBKjCbI7mCC4wkUHyXQzXBCshUybJi5YgeVbUEl+gDLKQ==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AS2PR10MB7762.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:64b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.5; Wed, 2 Dec 2026
 13:10:11 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0709.004; Wed, 2 Dec 2026
 13:10:10 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "linux-mm@kvack.org" <linux-mm@kvack.org>, "david@kernel.org"
	<david@kernel.org>
CC: "vbabka@kernel.org" <vbabka@kernel.org>, "liam@infradead.org"
	<liam@infradead.org>, "mhocko@suse.com" <mhocko@suse.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, "rppt@kernel.org"
	<rppt@kernel.org>
Subject: Re: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
Thread-Topic: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
Thread-Index: AQHdglbsLK3MCQ9egEq6THa/pdRjz7dJsLWAgAAHiAA=
Date: Wed, 2 Dec 2026 13:10:10 +0000
Message-ID: <cf73ae1059446e9e5f605ed9f3688adcbf56f630.camel@siemens.com>
References: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
	 <0e2371df-698f-4086-8f02-ffaaa339899e@kernel.org>
In-Reply-To: <0e2371df-698f-4086-8f02-ffaaa339899e@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AS2PR10MB7762:EE_
x-ms-office365-filtering-correlation-id: 691dae5a-d5db-4c32-462c-08df50759873
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|38070700021|4143699003|22082099003|6133799003|18002099003|55112099003|10067099003|56012099006|11063799006|261022105027099003|261028144727099003|261102123227099003|261022075727099003|261021121427099003|261009223027099003|261026121527099003|261026140227099003|261102130727099003;
x-microsoft-antispam-message-info:
 WjxiKst5C5vEBKheS12fm0F2lIuJGor7ju46gUo4tAmD7355lxWU/oK7dkUDm6bBZ6U8lUadvTYpYAbJe8831hEJ7q3o4KYAaoxk1lTKMeWB1+ztj+9A6WE0ZT3xYYynwwA16kzbQYq3X9Je6cKtMAfHujT7OlXzTrIUse7mdAVwZtBtN2zMZOh3NKhht121mmfFWwOr00fKlkSiIAQlaruN1wDVbQc22VuFaFV9xU92KPCPkPXOxBYSZWhFYFennHkLpTBcpNebouLKQNPqotrya2HoM28Mag2MAnB4hrEaf8dhCfgUS/nVjJ0Ea0tGfouT1Zuu62rfsG/a4G9qden1BvqZet0fccBC9tlbyyXl0br/YkQ4U/UTh5aICiX+bWXltf1LfmOnn4Q7zMBbnP34WHtLZGJM0Ked+EvkaUE+LQANzS/9Rgcmj6R5ZEwq3sAodNip0zm4Qmki0RWSB4t9fYkJ2acwPwkR7UvulpPdDm33ROef611umiWuUHoqht9FETLkY+xRwAb33Rf7yps9p5nqPY+A3nVPmIRXeqlUiadqVmrUf84nz95NNxUZWXrYujNDmn7qx07ko4/Ml3/JTdoiy1cdApaTMflu9+hnVtl+Oj/244j5BYiZTGAbN7Gh99oNIqvVlujZQxv7hFEjrGJiWx8DbX+acl+4eQA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(38070700021)(4143699003)(22082099003)(6133799003)(18002099003)(55112099003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(261021121427099003)(261009223027099003)(261026121527099003)(261026140227099003)(261102130727099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aVlvcWNUeitTVHlSQWdSeUJuU3gyNVlzQzd4ZTJwVFNZTzlJWlJSNHJ2eU9r?=
 =?utf-8?B?OG84TzRuODlyWVdQYzB5dnBweVBMaHZqUDltS0JjRk9mWGVvRzZxNU1BaGJr?=
 =?utf-8?B?ZzR0amZuVG53MmVSeVhMM1p5b0VVSkRpbEpaMVZFRzhqN3RsVVNhbjB1azFM?=
 =?utf-8?B?OFVsc2FaTGw1SEdGcFVCN24wSCtJSHNpOUdubXN0Z2F4SnlpVXkwZ1ppNm9O?=
 =?utf-8?B?SXlLOFF5QTgzZk50QUN1RC9WSDMvMWZQTk5aODFaRFNVZHFjdXpYQy9SNlQw?=
 =?utf-8?B?S0lJdXBlcUMwNWNUL084Q054L2Q2Qk8vWkZFV2FmUzhPVDAxZ2ljNmlxQ2Jx?=
 =?utf-8?B?SitpK3BIRmQzYTFUY1RJeHJQSEJ4S3pHRC83NXA2OENHbi8remZaNHU2cTR1?=
 =?utf-8?B?Y3o5cnlLQkxWUGE4TGxSK0hYSmgxekFtbFhVMmI3RUZtWHYvTUxnQWdvSW5o?=
 =?utf-8?B?L0djNzlpdW1wRXJGOEsvZDM2K3dTczBWVndwaDZSVmxhYlpSZnhUa2wyczU1?=
 =?utf-8?B?dWd1eHJaUis1NHp2SVhhU3R6LzM5N3FmQ1lmWDduc01VY3o4OFB2d2phQVFP?=
 =?utf-8?B?V01HbkRremZIengzS2xReTEybDhzR25OUUpJYk16WTJnUVRGMEVuWG1xVHVs?=
 =?utf-8?B?ZE1JSi93RW12c1JQNFlVenZ1d2x5NkMxQWF4K2E2ZXdhV2V0MStKcFFwbERp?=
 =?utf-8?B?dDVjK0F4ZEkrUkZ2anZDTlFEUUxUQmRFZFNoTm1oU3FRQTRVcmdTNlNsYzUz?=
 =?utf-8?B?ZEwwSi9NNm5WSWxhRm1Ccy95N3dHcEhXdDJFZUJhNnRPNkpuVEFHQzlidmpo?=
 =?utf-8?B?THhuRlU1cjZlSnVGQTI4R1oydHJCbnYycTlEU1JkRU1nTHJoVTZOMVU1QkFt?=
 =?utf-8?B?bWJ3K1JsWkhVcXBoM1ZGVUlJdnR5Y3RXQThURjRmc0xNTU82SGFmWlJmeFlI?=
 =?utf-8?B?WjFpaDNGMXNuUDBTQThTaU91UEoxTTlIQTQ1Zm9pdlpqdUEwUXFJV05LZW9k?=
 =?utf-8?B?NUY0dmlWUnpVNGlOcElOc3h6YXllZDV4SmNod0ZST21FbkZkcEg1QUU4T3Y0?=
 =?utf-8?B?eHlxdk5pSzRhK3lyOXdLTGd0TGhFRXA1WkhwZVBmOHYrVitKaUtQbFVSVDcz?=
 =?utf-8?B?eVI0eEdpbW9wYkV4T0l1bmRraDQvS0xycWh0VWl2eHFEbDJncUlGSTlDaGlh?=
 =?utf-8?B?ckw3clV4SDFLc0JRL2t5bTcvNGZCREppRXVydUxLSmllWjB3S2dCOGxDbUJv?=
 =?utf-8?B?U1Qxd1BUenkrRXltd3RpWWVtc01Wb1F5ZVh6V1UvQlBzcWRoNmVHaXdEMTND?=
 =?utf-8?B?R0tQQ01qb0hwcURpWG5GcXRxM0g0TkxsZTE5Ymt6NlpLVmw3K2dldndVdWsr?=
 =?utf-8?B?S00wUEdwQnprVDdJTjR2ZVhYeE1YOThPWC9jMUZqNFdMSkYvYkdtQkNLRXVa?=
 =?utf-8?B?K3p5bjcvajlsWjkzRFEyWTJRS0ZXdzVqYU9ubmU2RXJnZFlObWFRSWVZbEl6?=
 =?utf-8?B?bityWVl4ZWY4R3czZExLZ1VRd0ZadjdWQ2duNGduS1hJODdPYkc3b1ZRTVJY?=
 =?utf-8?B?RjcxK1ZhUnRvRS8ra1RWNit3dmNsSkEyQkJSN3d4L2V2ZUJhZEZNWEgwUDlJ?=
 =?utf-8?B?REhZU2l4T05tMUVaVytPMmUxVUgzWFlKZ3RWbk5oUFZ3YVVCckpoQ0c0enFJ?=
 =?utf-8?B?RmZ5NHNKYjdXTGVSemVOTkg5UVlXamdPQTFhU0lPcXhZMGp5aEpDMk5rK0g2?=
 =?utf-8?B?Wldpano0QWY5M3kyaUpMSWFvUHFZcGtvMEhTRnpYQ0pXY2tEYlJmMHVDMVBw?=
 =?utf-8?B?OGxhaTJjOHNwUDVLd29Rak01NXllR2trbDc5UG9tVm1FbGptUng3MC9sRk9V?=
 =?utf-8?B?b1hBQWh0d0ZVRjh0a1lvcm10czgrYlhiZjd0YjZpMzZjRWF5ZGdMdDRROHR5?=
 =?utf-8?B?WTRnSkVhQTVoMHc4dmNZU3JRS1lpc0RFK09sWWtUNkRJUG9WZ0wyTXFxWXR6?=
 =?utf-8?B?Y3M0eTdOdmlSTGM0Vjg4aENVRUZVYzZ0SlR2eUF5alRYMnBvZUNzSTNFQzhm?=
 =?utf-8?B?b2o5RVh3UWFIbVhVa0JuWDFVaXNVcUpVZHBVZThjVlNVc2FsdDdnNDh6cnhE?=
 =?utf-8?B?bjVxMTJaTnNmckZ1ZUVFc1A4MzV5dkFTRmJOMGViNGFYK1dXQThySHBmUnUv?=
 =?utf-8?B?cjNsREJ3SUtKa3lUU2QwMU1SRTRORWdidDZMVUIrMXlOSUF1cElQZG02emx4?=
 =?utf-8?B?Q2Z0YlN5NmNPQXhrMi9rbWg0b2JQR3ZkVjk4VHRrenYyZGhBbVFrS3dHUkFk?=
 =?utf-8?B?SlZRZXluTS9TNVFxSEZkaWJ1cjN3a3RONDAxOTRHSDVLd1FTdHZjTnhPb3Zv?=
 =?utf-8?Q?e4WQe8OXpwOuoMfg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B9BA1C12D602F248941B01A0A29849F0@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 691dae5a-d5db-4c32-462c-08df50759873
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 13:10:10.8722
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vW71p39wBy1wA0BrHu0ctq3QrUuoAF6tyXcTUThPPLu4qKqI047lUsyHJKxZSVTfg0ASv95AuP5ynofKz4+3RuV29dPTUVEkIodF/Zqre4k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR10MB7762

SGkgRGF2aWQsDQoNCk9uIFdlZCwgMjAyNi0xMi0wMiBhdCAxMzo0MyArMDEwMCwgRGF2aWQgSGls
ZGVuYnJhbmQgKEFybSkgd3JvdGU6DQo+IE9uIDEyLzIvMjYgMTM6MTUsIEEuIFN2ZXJkbGluIHdy
b3RlOg0KPiA+IEZyb206IEFsZXhhbmRlciBTdmVyZGxpbiA8YWxleGFuZGVyLnN2ZXJkbGluQHNp
ZW1lbnMuY29tPg0KPiA+IA0KPiA+IFdpdGhvdXQgQ09ORklHX01NVV9OT1RJRklFUiwgbW11X25v
dGlmaWVyX3JhbmdlX2luaXQoKSBhbmQNCj4gPiBtbXVfbm90aWZpZXJfcmFuZ2VfaW5pdF9vd25l
cigpIGFyZSBtYWNyb3Mgd2hpY2ggZGlzY2FyZCBhbGwgYXJndW1lbnRzDQo+ID4gZXhjZXB0IHJh
bmdlLCBzdGFydCBhbmQgZW5kLiBBIGxvY2FsIHZhcmlhYmxlIHdoaWNoIGlzIG9ubHkgcGFzc2Vk
IHRvDQo+ID4gdGhlbSBpcyB0aGVyZWZvcmUgcmVwb3J0ZWQgYXMgdW51c2VkLCBidXQgb25seSBp
biAhQ09ORklHX01NVV9OT1RJRklFUg0KPiA+IGJ1aWxkcy4NCj4gPiANCj4gPiBDYWxsZXJzIG11
c3Qgbm90IGNhcmUgd2hldGhlciB0aGVzZSBhcmUgbWFjcm9zLiBUdXJuIHRoZW0gaW50byBzdGF0
aWMNCj4gPiBpbmxpbmUgZnVuY3Rpb25zIHdpdGggdGhlIHNhbWUgcHJvdG90eXBlcyBhcyBpbiB0
aGUgQ09ORklHX01NVV9OT1RJRklFUj15DQo+ID4gY2FzZSwgc28gdGhhdCBhbGwgYXJndW1lbnRz
IGFyZSBjb25zdW1lZCBhbmQgdHlwZS1jaGVja2VkLiBObyBjaGFuZ2UgaW4NCj4gPiBnZW5lcmF0
ZWQgY29kZS4NCj4gPiANCj4gPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZyAjIDYuMS54DQo+
IA0KPiBTdGFibGUgd2l0aG91dCBGaXhlcz8gSXMgdGhpcyBhIDYuMS54LW9ubHkgZml4Pw0KPiAN
Cj4gV2UgdXN1YWxseSBpbmRpY2F0ZSB0aGF0IGluIHRoZSBbUEFUQ0hdIHRhZyBhbmQgZGVzY3Jp
YmUgaXQgcHJvcGVybHkgaW4gdGhlDQo+IHBhdGNoIGRlc2NyaXB0aW9uLg0KDQp5ZXMsIHRoaXMg
aXMgYSBiaXQgdHJpY2t5IHNpdHVhdGlvbiBhbmQgSSB3ZW50IGEgbG9uZ2VyIHdheSB0bw0KZGVz
Y3JpYmUgaXQsIGJ1dCB5b3UndmUgdHJpbW1lZCBpdCBpbiB5b3VyIHJlcGx5IDstKQ0KDQo+IE9u
IDYuMS55LCB0aGUgYmFja3BvcnQgb2YgY29tbWl0IDkyZGFhODY1MmY4OCAoIm1tL2h1Z2V0bGI6
IGZpeCBtcmVtYXANCj4gZGVhZGxvY2sgd2hlbiBQTUQgc2hhcmluZyBpcyBwb3NzaWJsZSIpIGxl
ZnQgc3VjaCBhIHZhcmlhYmxlIGluDQo+IF9fdW5tYXBfaHVnZXBhZ2VfcmFuZ2UoKSwgYnJlYWtp
bmcgLVdlcnJvciBidWlsZHMuIE1haW5saW5lIGFuZCBuZXdlcg0KPiBzdGFibGUgdHJlZXMgYXJl
IG5vdCBhZmZlY3RlZC4NCj4gDQo+IEJ1aWxkIGZhaWx1cmUgb24gdjYuMS4xOTMgd2l0aCBDT05G
SUdfTU1VX05PVElGSUVSPW46DQo+IA0KPiAgIG1tL2h1Z2V0bGIuYzogSW4gZnVuY3Rpb24gJ19f
dW5tYXBfaHVnZXBhZ2VfcmFuZ2UnOg0KPiAgIG1tL2h1Z2V0bGIuYzo1NTA5OjI3OiBlcnJvcjog
dW51c2VkIHZhcmlhYmxlICdtbScgWy1XZXJyb3I9dW51c2VkLXZhcmlhYmxlXQ0KPiAgICAgICAg
ICBzdHJ1Y3QgbW1fc3RydWN0ICptbSA9IHZtYS0+dm1fbW07DQo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIF5+DQo+IA0KPiA2LjEueSBzdGlsbCBoYXMgdGhlIHZtYSBhcmd1bWVudCByZW1v
dmVkIGJ5IGNvbW1pdCA3ZDRhOGJlMGM0YjINCj4gKCJtbS9tbXVfbm90aWZpZXI6IHJlbW92ZSB1
bnVzZWQgbW11X25vdGlmaWVyX3JhbmdlX3VwZGF0ZV90b19yZWFkX29ubHkNCj4gZXhwb3J0Iiks
IHNvIHRoaXMgd2lsbCBuZWVkIGFuIGFkYXB0ZWQgYmFja3BvcnQuDQoNClNvIHdpdGggbmV4dC0y
MDI2MTIwMSBJIGNhbm5vdCByZXByb2R1Y2UgYW55IGJ1aWxkIHByb2JsZW1zIGJlY2F1c2UNCnVw
c3RyZWFtIDkyZGFhODY1MmY4OCBpcyBkaWZmZXJlbnQgZnJvbSB2Ni4xLnggMDJlOTMyOTgxMzU5
Lg0KDQpOb3cgaXQgcHJvYmFibHkgZG9lc24ndCBtYWtlIHNlbnNlIHRvIGFkZHJlc3MgdGhpcyBp
c3N1ZSBhcyAtc3RhYmxlDQpwYXRjaCBvbmx5LCBiZWNhdXNlIHRoZXNlIG1hY3JvcyB3b3VsZCBw
cm9iYWJseSBjYXVzZSBpc3N1ZXMgYWdhaW4NCmFuZCBhZ2FpbiB1bnRpbCBjb252ZXJ0ZWQsIHRo
YXQncyB3aHkgIm1hc3RlciIgY29tbWl0LiBBbmQgLXN0YWJsZQ0KbWFpbnRhaW5lcnMgcHJvYmFi
bHkgd2FudCBpdCwgdW5sZXNzIHRoZXkgZG8gbm90IGNhcmUgYWJvdXQgIi1XZXJyb3IiDQpyZWdy
ZXNzaW9uLg0KDQpCdXQgSSB3YXMgaGVzaXRhbnQgb24gYWRkaW5nIEZpeGVzOiB0byAibWFzdGVy
IiBjb21taXQgYmVjYXVzZToNCi0gOTJkYWE4NjUyZjg4IGRvZXNuJ3QgY2F1c2UgYW55IHByb2Js
ZW1zDQotIDAyZTkzMjk4MTM1OSBpcyBub3QgYSByb290IGNhdXNlLCBidXQgb25seSBhIHRyaWdn
ZXIgYW5kIGl0J3Mgbm90IHBhcnQgb2YNCiAgIm1hc3RlciINCg0KSWYgdGhlcmUgYXJlIHN0aWxs
IGJldHRlciB3YXlzIHRvIHN1Ym1pdCB0aGUgcGF0Y2gsIEkndmUgbm8gcHJvYmxlbXMNCnRvIHJl
LXNwaW4uDQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3d3cuc2llbWVu
cy5jb20NCg==
