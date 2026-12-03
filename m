Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286657;
	b=bD6bwGbfewvONTJjOt9k1QEOBVBLSXJFOK0mLPiMh67cKTwLr2lDHFRg00H7P5kBWtlH
	 9x8pUuz+fPc13R1pdOh0B9fG9weAF/o3010Sb89swhbPoAZ+8U1u4couhXYGY2fOPrm/O
	 qQ2zaRjplwZpCcGibVKjP1sIq7mkDL/XXiWquHGaZUxAjIl7974TOXPuFqA4oEGtn0hrv
	 YyKiNsHpTVC5VXkEDs69qnF/DQZYyU3mGF91TFKCxr46whkxiggL4qlziTT+PU4YSv3D/
	 bOrOMjvvNBJ5PIK8Ylwqa05cpgMjjm1U5AcBA3nfA9w1O91m4sR5oE0CHOjF8wAVWFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286657;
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
	bh=ulXsxIRfXLO76XvHxKiMX5QWSW3hlG89cPBs++WBTcA=;
	b=gPF03WoI1yu0rXnoEjoIb8tca5fmfLs0VJtjvEVV/Dw7MwquFydi1dyweLg0aR43768c
	 Xz+oR5ETXl3dZEdpxphwN4Llgr7Mbh1ccOC68H+GCRZ9m9guSSBtkj8YG/M/HINAJRbqi
	 stMFHYZ4WxC3XC3nNSQS+FvF5ZEnTc5ZlBMqLOEMxEgqHNPAfFYQf5IKP8l5kmtaHpLVk
	 tMXjZoNdMKwQYmdKp2ED2RbFvB+vN8hAIC9Ph0mPO77Br2FuoiiMbaQ3QvoHFmeDYIBmI
	 XFDeOdh2xtJVNwp4zmcvX7gb+GURs4myLflOn+6ROn5eVW04/wOADTiyLkxCDaB6Hvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Xi3lHNtb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.21
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012021.outbound.protection.outlook.com [52.101.66.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49A0606A322;
	Thu,  3 Dec 2026 08:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49A0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Xi3lHNtb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QoxoJWr+j+BsXUiSZzEQHnQ4p9jdWC5KBh6Wz6vG3puXwnE0MASv7zAccbGwVZ16GnLEwGTY5GVJ/67ENL1kuGHm2zV8BmNwNie+y4e577qs2IwxMNqb0ShhAarIkGWZ9ihlTk1iDV1927MdYq3RX2CW4K941cEv9NYimvYDvkNIRsu7Qnso/rMjwJFOsuGBI4Nh3VrHl7ncWBsbcIa+g1S4BpIF4Yyymf3roKUnW4AcApTN8JWYLR48tXN2+fbF4FH+fdO2IFQSvqtP5ByuyLPx5XuXl9wNtpjesZ3Qz58t9wakJX3giETxjd+rPFF/3dL4uMNBOXwWR4nC2nZRsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ulXsxIRfXLO76XvHxKiMX5QWSW3hlG89cPBs++WBTcA=;
 b=PCH/CahiZbCvNvaePTROutr5t45hzG8LdBdkzBoIFATAww6ILkZO/65JizQT7uHkjV6y8BQhQ79Ra0cpE4osTklHuDt3xsNaMK8olt7WKdqrgkYiAyxUJMK7eDbKD3ehvYXtAam+RFA+Xko+KmX4G+x3WeT2j1nZ948jA81/A7RqYOs9K1ttzzbS14hxuqxxoTI4P4W/9Lp4feDYUSWjd/4vDOzB0KFF5YB+Y/s+BJfpNp6dj5NWzcP+G8cyz3lbiPnn2bLiTTybGkLPvVQRbi92CcJ92EcqUYjXx9aK8nmnKqjs9lzOf/UEwh7Ro/lD4OLPOODXHtbpu8vsneVmSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ulXsxIRfXLO76XvHxKiMX5QWSW3hlG89cPBs++WBTcA=;
 b=Xi3lHNtbBFuysW1ENMEVLwQ/O9J64FBOk5HAdnlAc15iCv89t621kfyZ9crdZolMUDoSXfCxvF9syzGrSmi3g2uBl50CwSVZXPZRXBFlLq5LrQa0Vg8Yu1NBoCYbuax+K2FrTtOtWbpIYogI36mkEuJ0cJVvzZhI8TEDx868nCuq/d7S0m9XFzaiNNAuOGEf9C81x0XtpC5ADudtQuc6Q8dC31hRPOl79Ql5hSyAL/5sSoJVSZS6m/C+rX9FJRcFIK4vuXQ1ASY2NKxc2YlYIT8pVwGmU524RoPPQDkfgVPxFLX6M3I2J0vu3FEuA8DNAMMp7mGSLPZdRpD7V9wIvw==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by AS1PR10MB5697.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:479::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.5; Thu, 3 Dec 2026
 08:30:52 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0709.004; Thu, 3 Dec 2026
 08:30:52 +0000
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
Thread-Index: AQHdgYyx6nG91n4pVkWxYoSMwF9tCLdK/hyA
Date: Thu, 3 Dec 2026 08:30:52 +0000
Message-ID: <7cb73fa6d0615a969fc0dd6d9e38969bc328727f.camel@siemens.com>
References: <20261112070355.38837-1-mhun512@gmail.com>
	 <2dff279126fdbab8b5299aad87f5ab7223be4342.camel@siemens.com>
In-Reply-To: <2dff279126fdbab8b5299aad87f5ab7223be4342.camel@siemens.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|AS1PR10MB5697:EE_
x-ms-office365-filtering-correlation-id: a97d8610-c948-46c7-c277-08df5117bdfd
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|55112099003|38070700021|56012099006|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|10067099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 VCEVexsWcVLc/B6xG/LEZNjOp+RvXrhg+JyQM3T6SGs7r/XaI2GZ6USD8QXYzFyCumGYWIpSddeubJ11aJ2Tnx2RhfnXyFzMug5yHS7Jw46yySbYctEwWR5RSif9jsVjTFdj0NG/5q/2iOSDzE3PATl9xqSHhR7XDKnBBQErjLIc5zI/gFDcNwXt/Mc+PDM+FQNn5AcaPz4O75zbGhKxCIUlYsOk6v1Yb05rcczl8bSPEyn6nXTX513Ed/YhAXU7kh0sXEACrU2t1uJiEzabh0hKrlKOPI9zfLqlCTgVK57oqcwtVjlkuHrj2BQskwjcZ6+BnXOW0Vho9kfhXD59F5e1XE+FWKdvygri1HCbgZ3q1SlZVpU2nx5EO+R1soHbtp78DjFpzD4EQcBIm2Hv/26J7E6hmF+Y7jy5oOxooyy7qXMmnYf78c0mEX4rXl+Y7zG3z8+gxGuj52oBQQRErVqzpLhVmXQCi/XbbTgrtHFEp5o0Pw0OayExbpVjOBu9VOTABWBENfVMirOcAC6DbfDEAYC/dwrpPfNTtStjJnfxzd10krl+8bgootMJVNeB5hc4dxuTvwLD/H3uaWvmVMySAGcAISkzVhJQ/2YQNBHhz1x8fvAGAvBStqe/Q+KohSZmf6Gie/9OhJOVNJkmEzA+5ENWZcNQTD8MgIuVd0Q=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(55112099003)(38070700021)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RnRDR1M1T0pjcFpJMnREZklsTlZLYjVnNG9sYUVadFA0MmRwYTgxd3NNTk1s?=
 =?utf-8?B?TFlPUkh4WVZ1NlNMbVZMNlFzendQVmxDZmV1K201UHBmOW5GSEpIL2NCc2hE?=
 =?utf-8?B?RU5IWGlVZ0dQRXlDSlhEWEppWXphNkVRM2MwZ3Q4VUZJOU55YytPZWdabnpK?=
 =?utf-8?B?YVpRUEhuL1MrTVQ3VEVTUmtIS0xoUlVCSks1WFluVFIyWnVBMEZqbTl2VUc2?=
 =?utf-8?B?VWZYY3BEbGxVdVdFaHpxQUgva1phbDRDNTlubVE2YUxYZVBNc3c4b1J5MEN4?=
 =?utf-8?B?Q1lIcTlCamFZVjRvMThYUjRJNjFhanFSUVpkYzZVcFE5cDZFNGRoUzllYnd2?=
 =?utf-8?B?eEdUMjJBaVVhS3dGWXdBM2x4dHVhZ0VhOEgzU2h4akFkS29HbzRpZWQ1RUxN?=
 =?utf-8?B?NnFiOFZaZ3RhZ2N5Z2IyYjlkSjUzWlhzYTcxOG5xd0g4L1NKTEhXbDYyQVdS?=
 =?utf-8?B?c3ZVNlVKUktpc0cwN1ZpVHVmT2J2NE9MOHhRUVFtN2hFK3F0WWVJSDQ3YmQx?=
 =?utf-8?B?dkNMNmtNK01TYjQxTFdYZXhBNk12dG5kWnNOdUZtalJXN0RoK0lJeVZnZlVC?=
 =?utf-8?B?Qlpod2dOTjJLK05BSTFTd1JXKzhBZzIxbDR3ZlFIekNub1ZuTnR6OXkrZG9Z?=
 =?utf-8?B?UThKZGRiV3IxN2JBbkVhajlnOVRVNFNuaW1RSlh3SThCK3lFV085TndkcUFi?=
 =?utf-8?B?ZXdFSjhtbjR2cjRUSHNDdTUzZ1JhcFEzbEdXN2RHaEtBK0Z4SWoxZ2dScWZq?=
 =?utf-8?B?MGhzbmxpQUpxTlA1akFDQTRPcWtvOGZkeFFxcXdscWRJWXJtbXpucURtdU96?=
 =?utf-8?B?QkZDNUFhVFhMSmRqYjFmVEtNM3cwSEQ1RVNJbHhDc2JJaVhoMmxqdnFGdkZm?=
 =?utf-8?B?Y1dQc0RoWkp0MjFSSmlucWtwNnY3Z1dYNDBnMWFzempKWUp6NkY0R0RiclRS?=
 =?utf-8?B?dERVb1hOTkg2OHVLSVh3UGE1ZkxlUHgzV29tSjhFbjliSFFJOTBDay9wMWJZ?=
 =?utf-8?B?OHp3ZUlNRXVmMU5qYlFaL1lTcjJVR0NWU2piK3l2cU5EdXl3NjRodElBZGg3?=
 =?utf-8?B?TG5MNHhRNkxQaGIvc3o3U3lKWnFrU2RWQnAwdi9YUmg0Qms3ZEFpdVFCRmxW?=
 =?utf-8?B?U1pKYU5GVTNIY1JlMzNEVGJaVkhrZlFDVlA4a0p1c25kSHJEZHZxbFd6Qzlw?=
 =?utf-8?B?T2NSY0hMZytMQjBMRkRkRjI0WGNvUzFVQ1IvR1B5WFFKbWljZExXSTNkajFO?=
 =?utf-8?B?bFFwdmZPVXdnS0NlZHcxYVRPRWQ2SEYrVE01THNtWGZkTEFiZlNuSlRraml4?=
 =?utf-8?B?c3BidStpWHBUOHorbG9KL0E3NjY0TldEV2lOdXNxTStOaW9BVGhrVlNoL0Mr?=
 =?utf-8?B?Rm1jRk1XMkpIYno5VGZWajlURnZ6MzV5LytsY2VkcDVvU1dneWF1VHUvTFZl?=
 =?utf-8?B?ek9zb0tVbkFXdXE0Z0l3eVJGSHVidXRpVE92VCtOZUpBL08wMFlmT3BiWmtW?=
 =?utf-8?B?UEJtY2V4MWFjMUlMeHFlMG42M1lORzBlRGU1Skw0eWlZWTNvb2cxSUhvZ2l2?=
 =?utf-8?B?RDNkWjUyK3YxcmMxcUxmT1ZERkFvQmM3QXF3TDJlSm1HU3BIdk9KVTU2SldG?=
 =?utf-8?B?a1k5QllmUjRnRVkrSWw5SU1yb2N1bWYzbWtGWnptYmJWeitaRk1VaUs3dGpr?=
 =?utf-8?B?VTBUTUNqeURRVUJ2by8ydUtGbVNjMzVyQmczMzE4dU5XNTZYVzZ1U1F0RlRS?=
 =?utf-8?B?NHA2Ym96Wk5qMElTMFRMTWhmRHNuNDhrWTFiYzN6dHdjbldSL3dIc1N2MDE1?=
 =?utf-8?B?b1phMjZqZksybTR0Y2xHaCt4N2drTzV4bGM2djNMSUZyeUFDUTJnakxWK0hJ?=
 =?utf-8?B?cDk0VE5KTlJLclRaRW1Reml5TTFQMzJuQkE2YW5wYmRhWEluZmVucm92Y25B?=
 =?utf-8?B?eUxZVkZOSlN6ZDREMTEzTnZSa2V1Q3hOVGhkV3NJbzA2eWtsdkhQOVJmN2dU?=
 =?utf-8?B?RXI1NlNPM3NUYk5iNEJ4Qllxd2F3RHRGbUFodTZ0N0xQMkFwMVlUbkxoRkQ0?=
 =?utf-8?B?QnRRRmZXVU0zNEpGUEJQdUVjT1Z4dVdqdGhVaFhDRFEydlNTamhYQ1ViOFR5?=
 =?utf-8?B?ZW9nOHhGR2JYdUlUc1c4dXdZYTZhTTFHY2NIQTVrOEFXaE9JNkoxOHVobVBR?=
 =?utf-8?B?NHMwdE5ZUHpEakU3M0F1RVorUHB3UDhVNFFXSkR4bGphWXgrNFZDdmoyckx2?=
 =?utf-8?B?a3RhQkg4S2ZiRHFQRFIrTnJGZm1maGIyR1ZmUTV5dmxnelBpWEVVY0FVZUE0?=
 =?utf-8?B?TnB2dmxXdHhVbGlzSzV6UENYM1N2d01IM2NNUU81b2ZOQ04yRFl1QndkZ3Va?=
 =?utf-8?Q?d1NMaXEqwnUxrm7o=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EFEBA67BE2BA3048A729C6F39F660F7A@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a97d8610-c948-46c7-c277-08df5117bdfd
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 08:30:52.3102
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OkMGJtMGxzDkiFvP8M5gu+xmPZfQm9aSB9S2OSHwF0q9YTPhzYMNQDVSs0t+gzpM3A8AVDC78T91b4JiDUqqkh8B6VmGabeTIxO84dZ1kdk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5697

SGkgSWphZSwgTXllb25naHVuLCBDaGFud29vIQ0KDQpPbiBUdWUsIDIwMjYtMTItMDEgYXQgMTM6
MDggKzAxMDAsIEFsZXhhbmRlciBTdmVyZGxpbiB3cm90ZToNCj4gSGkhDQo+IA0KPiBPbiBUaHUs
IDIwMjYtMTEtMTIgYXQgMDI6MDMgLTA1MDAsIE15ZW9uZ2h1biBQYWsgd3JvdGU6DQo+ID4gVGhl
IElSUSBpcyByZXF1ZXN0ZWQgYmVmb3JlIHRoZSB3b3JrIGNsZWFudXAgYWN0aW9uIGlzIHJlZ2lz
dGVyZWQuDQo+ID4gT24gdW5iaW5kLCBkZXZyZXMgY2FuY2VscyBpcnFfd29yayBhbmQgcmVsZWFz
ZXMgaXRzIHN3aXRjaGVzIGJlZm9yZQ0KPiA+IGZyZWVpbmcgdGhlIElSUSwgYWxsb3dpbmcgYW4g
aW50ZXJydXB0IHRvIHF1ZXVlIHdvcmsgYWdhaW5zdCByZWxlYXNlZA0KPiA+IHJlc291cmNlcy4g
RWFybGllciBwcm9iZSBmYWlsdXJlcyBjYW4gbGVhdmUgdGhlIHdvcmsgdW5jYW5jZWxsZWQuDQo+
ID4gDQo+ID4gUmVxdWVzdCB0aGUgSVJRIGFmdGVyIHJlZ2lzdGVyaW5nIHRoZSBjbGVhbnVwIGFj
dGlvbiBzbyBkZXZyZXMgZnJlZXMNCj4gPiBpdCBiZWZvcmUgY2FuY2VsbGluZyB0aGUgd29yayBh
bmQgcmVsZWFzaW5nIGl0cyByZXNvdXJjZXMuIEtlZXANCj4gPiBwdG41MTUwX2luaXRfZGV2X3R5
cGUoKSBhZnRlciB0aGUgSVJRIHJlcXVlc3Q6IGNsZWFyaW5nIHBlbmRpbmcgc3RhdHVzDQo+ID4g
YmVmb3JlIGluc3RhbGxpbmcgdGhlIGZhbGxpbmctZWRnZSBoYW5kbGVyIGNhbiBsb3NlIGFuIGlu
dGVycnVwdC4NCj4gPiANCj4gPiBGb3VuZCBieSBhIHN0YXRpYyBhbmFseXNpcyB0b29sIHVuZGVy
IGRldmVsb3BtZW50Lg0KPiA+IA0KPiA+IENvbXBpbGUtdGVzdGVkIHdpdGggVz0xIGZvciBhcm02
NCBhbmQgeDg2XzY0Lg0KPiA+IE5vdCB0ZXN0ZWQgb24gaGFyZHdhcmUuDQo+ID4gDQo+ID4gRml4
ZXM6IDc4MmNkOTM5Y2JlMCAoImV4dGNvbjogcHRuNTE1MDogQWRkIHF1ZXVlIHdvcmsgc3luYyBi
ZWZvcmUgZHJpdmVyIHJlbGVhc2UiKQ0KPiA+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+
ID4gQ28tZGV2ZWxvcGVkLWJ5OiBJamFlIEtpbSA8YWU4NzgwMDBAZ21haWwuY29tPg0KPiA+IFNp
Z25lZC1vZmYtYnk6IElqYWUgS2ltIDxhZTg3ODAwMEBnbWFpbC5jb20+DQo+ID4gU2lnbmVkLW9m
Zi1ieTogTXllb25naHVuIFBhayA8bWh1bjUxMkBnbWFpbC5jb20+DQo+IA0KPiBSZW1pbmRzIG1l
IG9mIG15IHBhdGNoIGZyb20gSmFuIDI2IFsxXS4NCj4gSSdtIGd1aWx0eSBvZiBtaXhpbmcgdHdv
IGlzc3VlcyBpbnRvIG9uZSBwYXRjaCB0aG91Z2guDQo+IA0KPiBJIGFjdHVhbGx5IGV4cGVjdGVk
IHRoZSBwYXRjaCB0byBsYW5kIHNvbWV3aGVyZSBhZnRlciBhbG1vc3QgYSB5ZWFyIGluDQo+IGV4
dGNvbi10ZXN0aW5nLCBidXQgaXQgc2VlbXMgdG8ganN1dCBkaXNhcHBlYXI/DQo+IA0KPiBbMV0g
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYwMTI3MTYwNTEyLjU3NzczNS0xLWFsZXhh
bmRlci5zdmVyZGxpbkBzaWVtZW5zLmNvbS8NCj4gDQo+ID4gLS0tDQo+ID4gDQo+ID4gIGRyaXZl
cnMvZXh0Y29uL2V4dGNvbi1wdG41MTUwLmMgfCAzMCArKysrKysrKysrKysrKystLS0tLS0tLS0t
LS0tLS0NCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKyksIDE1IGRlbGV0aW9u
cygtKQ0KPiA+IA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2V4dGNvbi9leHRjb24tcHRuNTE1
MC5jIGIvZHJpdmVycy9leHRjb24vZXh0Y29uLXB0bjUxNTAuYw0KPiA+IGluZGV4IDBiOTZiNThi
NDIxMi4uNmVlNGVkZDdhZGJkIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZXh0Y29uL2V4dGNv
bi1wdG41MTUwLmMNCj4gPiArKysgYi9kcml2ZXJzL2V4dGNvbi9leHRjb24tcHRuNTE1MC5jDQo+
ID4gQEAgLTMwNywxNiArMzA3LDYgQEAgc3RhdGljIGludCBwdG41MTUwX2kyY19wcm9iZShzdHJ1
Y3QgaTJjX2NsaWVudCAqaTJjKQ0KPiA+ICAJCX0NCj4gPiAgCX0NCj4gPiAgDQo+ID4gLQlyZXQg
PSBkZXZtX3JlcXVlc3RfdGhyZWFkZWRfaXJxKGRldiwgaW5mby0+aXJxLCBOVUxMLA0KPiA+IC0J
CQkJCXB0bjUxNTBfaXJxX2hhbmRsZXIsDQo+ID4gLQkJCQkJSVJRRl9UUklHR0VSX0ZBTExJTkcg
fA0KPiA+IC0JCQkJCUlSUUZfT05FU0hPVCwNCj4gPiAtCQkJCQlpMmMtPm5hbWUsIGluZm8pOw0K
PiA+IC0JaWYgKHJldCA8IDApIHsNCj4gPiAtCQlkZXZfZXJyKGRldiwgImZhaWxlZCB0byByZXF1
ZXN0IGhhbmRsZXIgZm9yIElOVEIgSVJRXG4iKTsNCj4gPiAtCQlyZXR1cm4gcmV0Ow0KPiA+IC0J
fQ0KPiA+IC0NCj4gPiAgCS8qIEFsbG9jYXRlIGV4dGNvbiBkZXZpY2UgKi8NCj4gPiAgCWluZm8t
PmVkZXYgPSBkZXZtX2V4dGNvbl9kZXZfYWxsb2NhdGUoaW5mby0+ZGV2LCBwdG41MTUwX2V4dGNv
bl9jYWJsZSk7DQo+ID4gIAlpZiAoSVNfRVJSKGluZm8tPmVkZXYpKSB7DQo+ID4gQEAgLTMzOCwx
MSArMzI4LDYgQEAgc3RhdGljIGludCBwdG41MTUwX2kyY19wcm9iZShzdHJ1Y3QgaTJjX2NsaWVu
dCAqaTJjKQ0KPiA+ICAJZXh0Y29uX3NldF9wcm9wZXJ0eV9jYXBhYmlsaXR5KGluZm8tPmVkZXYs
IEVYVENPTl9VU0JfSE9TVCwNCj4gPiAgCQkJCQlFWFRDT05fUFJPUF9VU0JfVFlQRUNfUE9MQVJJ
VFkpOw0KPiA+ICANCj4gPiAtCS8qIEluaXRpYWxpemUgUFRONTE1MCBkZXZpY2UgYW5kIHByaW50
IHZlbmRvciBpZCBhbmQgdmVyc2lvbiBpZCAqLw0KPiA+IC0JcmV0ID0gcHRuNTE1MF9pbml0X2Rl
dl90eXBlKGluZm8pOw0KPiA+IC0JaWYgKHJldCkNCj4gPiAtCQlyZXR1cm4gLUVJTlZBTDsNCj4g
PiAtDQo+ID4gIAljb25uZWN0b3IgPSBkZXZpY2VfZ2V0X25hbWVkX2NoaWxkX25vZGUoZGV2LCAi
Y29ubmVjdG9yIik7DQo+ID4gIAlpZiAoY29ubmVjdG9yKSB7DQo+ID4gIAkJaW5mby0+b3JpZW50
X3N3ID0gZndub2RlX3R5cGVjX3N3aXRjaF9nZXQoY29ubmVjdG9yKTsNCj4gPiBAQCAtMzYyLDYg
KzM0NywyMSBAQCBzdGF0aWMgaW50IHB0bjUxNTBfaTJjX3Byb2JlKHN0cnVjdCBpMmNfY2xpZW50
ICppMmMpDQo+ID4gIAlpZiAocmV0KQ0KPiA+ICAJCXJldHVybiByZXQ7DQo+ID4gIA0KPiA+ICsJ
cmV0ID0gZGV2bV9yZXF1ZXN0X3RocmVhZGVkX2lycShkZXYsIGluZm8tPmlycSwgTlVMTCwNCj4g
PiArCQkJCQlwdG41MTUwX2lycV9oYW5kbGVyLA0KPiA+ICsJCQkJCUlSUUZfVFJJR0dFUl9GQUxM
SU5HIHwNCj4gPiArCQkJCQlJUlFGX09ORVNIT1QsDQo+ID4gKwkJCQkJaTJjLT5uYW1lLCBpbmZv
KTsNCj4gPiArCWlmIChyZXQgPCAwKSB7DQo+ID4gKwkJZGV2X2VycihkZXYsICJmYWlsZWQgdG8g
cmVxdWVzdCBoYW5kbGVyIGZvciBJTlRCIElSUVxuIik7DQo+ID4gKwkJcmV0dXJuIHJldDsNCj4g
PiArCX0NCj4gPiArDQo+ID4gKwkvKiBJbml0aWFsaXplIFBUTjUxNTAgZGV2aWNlIGFuZCBwcmlu
dCB2ZW5kb3IgaWQgYW5kIHZlcnNpb24gaWQgKi8NCj4gPiArCXJldCA9IHB0bjUxNTBfaW5pdF9k
ZXZfdHlwZShpbmZvKTsNCj4gPiArCWlmIChyZXQpDQo+ID4gKwkJcmV0dXJuIC1FSU5WQUw7DQo+
ID4gKw0KDQpUaGFua3MgQ2hhbndvbyBmb3IgbWVyZ2luZyBjNWNjOGM0NGI3YWUsIHdoaWNoIGlz
IG5vdyBhdmFpbGFibGUgaW4gbmV4dC0yMDI2MTIwMiENCg0KSnVzdCB3YW50ZWQgdG8gcmV0dXJu
IHRvIHRoZSByZXZpZXcgb2YgdGhpcyBwYXRjaDoNCkkgYmVsaWV2ZSwgaWYgSWphZSBvciBNeWVv
bmdodW4gd291bGQgcmViYXNlIGl0LCBvbmx5IHB0bjUxNTBfaW5pdF9kZXZfdHlwZSgpDQptb3Zl
bWVudCB3b3VsZCByZW1haW4gYnV0IGV4YWN0bHkgdGhpcyBwYXJ0LCBJIGJlbGlldmUsIG1pZ2h0
IGJlIG5vdCByZXF1aXJlZDoNCg0KaXQgd291bGQgcHJlc2VydmUgYW55IHBlbmRpbmcgcHJlLXBy
b2JlIGludGVycnVwdCBhbmQgd291bGQgZXZlbnR1YWxseSByZXN1bHQgaW4NCnB0bjUxNTBfaXJx
X3dvcmsoKSBjYWxsaW5nIHB0bjUxNTBfY2hlY2tfc3RhdGUoKSwgYnV0IGV4YWN0bHkgdGhpcyBh
bHJlYWR5DQpoYXBwZW5zIGFzIHRoZSB2ZXJ5IGxhc3QgYWN0aW9uIG9mIHB0bjUxNTBfaTJjX3By
b2JlKCkuDQoNClNvIGluIG15IG9waW5pb24sIHRoaXMgcGF0Y2ggbm93IG1pZ2h0IGJlIG9ic29s
ZXRlLg0KDQo+ID4gIAkvKg0KPiA+ICAJICogVXBkYXRlIGN1cnJlbnQgZXh0Y29uIHN0YXRlIGlm
IGZvciBleGFtcGxlIE9URyBjb25uZWN0aW9uIHdhcyB0aGVyZQ0KPiA+ICAJICogYmVmb3JlIHRo
ZSBwcm9iZQ0KPiA+IA0KPiA+IGJhc2UtY29tbWl0OiA2MzAwNTlhNWE2MzIzNzdiOWI3YjQ4N2Jh
Y2NkZTkyYjdhZTFkZDQ3DQoNCi0tIA0KQWxleGFuZGVyIFN2ZXJkbGluDQpTaWVtZW5zIEFHDQp3
d3cuc2llbWVucy5jb20NCg==
