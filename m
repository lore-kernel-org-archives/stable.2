Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.29
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025480;
	b=NkOAO4Yun95TVHgvlpoESa+B564GT31N2HgbjXQwofGALlOuhSNremMlIRREFWlihAF+
	 IB+ngE+pUQranLOs1bFq2pwYM0+I5TzCdrnt8n3XViMnSJ/wcaA6u5YqS34N7DJGcsdTW
	 v9gRCr58ikkTgiICiOJAXtY+lQejb4XyojJTRrLh4UCdVvJqCQtZRy1PKtftD/7woplIr
	 lXz0L6A6ZgxjAoXSsmfu977raAlKUVwZy2NYHZmBR9zegw5UZr62ne1yl9cR3X+ruudh8
	 5if586A4R1gg//gmrpah1h823e5tSWODr4dt/cD6jXgCCtl9yzIr6ckiIlIoSMmKVhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025480;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-mailer:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=HXJd6S1gSZGoBzk6sUxf8e18S9ygpC8XZzvr5TfozdQ=;
	b=1EVL0GC+j0kMWeeuqq2WNwL4pHYXnBDgzYgTrpmWMaii+HvY7Y27o/Q6Ai8bp3j+8Fja
	 gmJIdMzfP+9m6b2b1sGIFj2I90z5AF/zo7iMc7Cb8hcoHYiPzBFPnxxoqXAatUuX7zwb+
	 FV070iHHlEEqfSvXecxbEycoy/Mr9l+85KHK4FJ5cIOPy7VgW1EVuzr+bQ5cQLxTirDyk
	 eEXq2bBRfRXbYzqLNozYvXzjkJ5YBJJaf4VZUZWnElu6qOsgmJFqvoK9DYy6CJq5iyblQ
	 vT1Cl3x54E4xRDOlvQK9cWCL8WXNfhkHZtQ3yZ2YUMERRCd1IykYq6if7cvLoHN6FJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=H7Af7yAP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.29
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010029.outbound.protection.outlook.com [52.101.84.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0486C606A31A;
	Wed, 23 Dec 2026 11:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0486C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=H7Af7yAP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gAsUQenc/IfMZ39yDHzvvZzORlv3MKa+Tngr+IM2XHetK03jFl58LB0PEgnFj8OIRwroGGCeRsaUb+q5v+yE62W2Wb3wwUrbWtb7WB+6tXX53N1Tbw3FwB76b085DT0XSlivzcBgZ2B1C29UiqVX1axOKhrJyEVj1D7w1kacTwDyejG90iyymQqsA9y3bjEQI3nH3yOGAUPN6vFBYVQRhnWNsxaaSq5uA0IvjBpRKuCYicdyokJBfD8yh0YmJ5yWxXiIeBHk2ErdV4A/fBKvKWv6xVNdHco0yqW2p0gISLctjpjG8piXNXkd2BacEW6r1PUcrwWUeoRhpqvzO59fKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HXJd6S1gSZGoBzk6sUxf8e18S9ygpC8XZzvr5TfozdQ=;
 b=jeJ/WJMjR84J3j2tO2FKcotRU9lEHAtS70piC2MopOzGzWJJ/GqhfvkMGuGitHSUvl3lEz5wMnIuw39xmlWHXHY7RDuEU8g9Ejn1MKqiIHTESzWeYk2FcSCKAE2UWtuswdtZ/MSdqfoB2UoygXwt2YLm2hjT2DE5SoHQp1lQNZKdv3F6OG3oQACwtMFiUsRkcl0jo2gSce4TtPOQi+o4dImIZtscxG+kTx27iqKgJHl+VgF6cvMLp4bslJC6VkFjW5IL76/2A2MdjUMBpOJapLsQczJDW+V6x9EeLBAicSEw3XLE+Mt7oAMjfuB37bx7TadTa67aNSzwCJXye/GsIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HXJd6S1gSZGoBzk6sUxf8e18S9ygpC8XZzvr5TfozdQ=;
 b=H7Af7yAPoW806afP0KECENfDbd+G9f3iLfqjpIQM6UrNeOUX1Pd2ri8N0V915HQRM+8lxP+8/tPY8nXFt2BaU9+kw44HxVvtpo+ldGDCGtHIDAJ/7iOuBXch8MWAqca4Mj8L/AlDoI468jWgjdMmiREfS9j/7vIhjeoMXbSC7WGEeYtdRfbzIPvHhK/K7lDhvStqWFtLhnq+00Gby8BUPZ0h3XqL1kEsedMF0b4S6gI7vFJKcTd3WWtsIwbpZnYVFz1pfrbWHMzWi/47+bbFNCOFezOTPjHPaXUNt0mDboilaHZUAV2s4v081MK+b4Zep7WHcGPorEXR/aegi/KJ4w==
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com (2603:10a6:102:20d::21)
 by AM0PR04MB7106.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 11:31:15 +0000
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff]) by PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 11:31:15 +0000
From: Damien Claisse <d.claisse@criteo.com>
To: "konstantin.ilichev@intel.com" <konstantin.ilichev@intel.com>,
	"michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
	"przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
	"jacob.e.keller@intel.com" <jacob.e.keller@intel.com>,
	"aleksander.lobakin@intel.com" <aleksander.lobakin@intel.com>,
	"maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Damien Claisse
	<d.claisse@criteo.com>
Subject: Re: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Topic: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Index: AQHdkWzXrhu+UTzId0WKozGrINt/NLdo67wAgABWBoCAAECgEIAAvWQAgAA/k4A=
Date: Wed, 23 Dec 2026 11:31:15 +0000
Message-ID: <20261223113107.1523970-1-d.claisse@criteo.com>
References: <ayt7nMN6IZgKHyor@mev-dev.igk.intel.com>
In-Reply-To: <ayt7nMN6IZgKHyor@mev-dev.igk.intel.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: git-send-email 2.53.0
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
x-ms-traffictypediagnostic: PAXPR04MB8974:EE_|AM0PR04MB7106:EE_
x-ms-publictraffictype: Email
client-request-id: d99d2e83-fe04-4009-b54a-d493fc452180
request-id: 1170b9a1-baef-42b3-de72-08df60e8414d
x-ms-office365-filtering-correlation-id: 1170b9a1-baef-42b3-de72-08df60e8414d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|261028144727099003|22082099003|3023799007|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261021135927099003|261026140227099003|11063799006|5023799004|38070700021|18002099003|6133799003;
x-microsoft-antispam-message-info:
 PgMUAciTXFAfZ81rTfgelLVNYx6PX5oAp2LsbB+IIHEoU9fuHtfZeTS3lurQpmueOPqqhGWluJnqceNCBF/ekFa+H1Yv/DG1sjbQ0EA/YkSMMoUlaAmBQtN/Tklo5vYT8VSqjcE9EyCZzn1n06JRnhBQBgrqgLc9gcd/Ix9aR6Dc+JlSwCGIBAAuI1pm7CC0oCYGV3+E4Fwvi57FxX6eCLo4bnwQ08oyBiU/WrxszrZ3hkPTLjEWd9pgbkOonKxSMCv4IejrMJ0/cXLWbKU5BF5DFJci0DDQUAZivVyns/lqUVMcNBSIidEF4ThqZBc7uFsv7xAJopONoH6m/MXH7RcQHcFPTd4SE9odasU6PBwuT9xW2oKh5NmjcyQU29EBj8PSxDjUdmvEFpWr1I9CBzHjZruajAzniULap2sc1EvFvyaJZWyQQGP4DpVIvOHjK25I2bG/6uOpHJUbtkZFNwuTYAMN3ITCSJhbYpgFrcrKvUXEhbo+i6lLw5wsRoSBeB9yMBBS32pJdRkrJwV/oYNiQ8UMhjMMyN72cGl/MfCraecxwkA6VR7OnrbOC+v60jWrXTsxFYCifDaPHrDS4LKguNJnXEjtGSSXYUCPQ2izkoN75EVD55A5VKYwcMibAWpj+s5legCpPgVp+/AFR5dcNNoz3VN+O+CEUk+pWEpbuADU17WwidPcXh/zoEQL+d3QRA9St3M0d/eytGlqTWj6+h/VjlzXCwOMs2P/c6c=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(261028144727099003)(22082099003)(3023799007)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021135927099003)(261026140227099003)(11063799006)(5023799004)(38070700021)(18002099003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MmNsUDlVZ01JUXZPVTlSYmdJVEE0ZVVSMENMV3YyaHVNN2dCajl2ekV0dzhP?=
 =?utf-8?B?S2hlSTBBNTlpZnIwUENBRjRxMmdob3oyY0dIK29GYVFaaWY5Qko5RzV0SnpC?=
 =?utf-8?B?d215WHhSalpBR1JMSHcyNHE2cWdKUCszSEVWYWkzNTQ5ZVR5ZlRxdjVrNVhQ?=
 =?utf-8?B?Q05kOVkwaGhUQ1c4M2tvUkpPdTI3cDlhSVA1NjEwaFp2NnhzVFcvcU8rZE9Q?=
 =?utf-8?B?SUdTZDNqMnN1NU1Ja1dZWDZzenN2Qy9ZY3FCMXVLUFYvVVphUUtFN0xnaHVl?=
 =?utf-8?B?OUFvZUxFZFlzaC9LSUFOVWZ2a3JHZk8rd3RGb0p4dHM3bDNMalFaRXd5aC9r?=
 =?utf-8?B?SXA4SnBCMmFsVnI3SDJuam1EWDdYZDQyKzkyNWFOTHlabDNCaUF2ZEJYUllR?=
 =?utf-8?B?T21rSXdlWUkxUXc3d05RV3NyM2dTS2ZBMlp0dytpR0kxUjg4MWJrMWZaTFdt?=
 =?utf-8?B?YUtEM2xyWmxEb2Z2U3hGaFVZWTdLbFkxRm5vRm0zaUxxaW16b0gvQzdBRGpv?=
 =?utf-8?B?cStQYVowOTllNExvT241V2V6Y2pyVVBHOXpQWWR3aGJKMTVFb09LM1VJTEVS?=
 =?utf-8?B?Ymo0NDczWTNDRC9rK3JsQmEvUGFiSnQ4YjJLL2tzRW5helkrYjYvd3hweXpK?=
 =?utf-8?B?bFcrNlVUMHdGNnhBSWl4MnEzbDgrQVRyWlRjQk1LbDNleEdGeVVWTk1xb2lQ?=
 =?utf-8?B?TExkOVBLQ05Tb1NGM1VDdG1SYy9RMGgwQVZTTEk2akptRUNSTlp4RGJ0N3FD?=
 =?utf-8?B?Nm13a0pMZ1l0TmVQbUo0Vml3R3NTM0hmUFJWTTR0d1VVWC9STnhpRnJGdjRZ?=
 =?utf-8?B?cUhpKy9GUmxmWmtCZEF6cjdIOU9KTW9rU2RlelhlQ251cG5GQzNQMFRWVXJx?=
 =?utf-8?B?bEVNL3RWMVJPNEpDMDcxNXdqTjVuUi9Mbmc0b21OUGVFeHo4WkZxTDRxdmI0?=
 =?utf-8?B?ak5VRnhUbGNhQTlNZ2JUN212RW5mbkYrWk42ak1tNGVHeTVGRXZ6dUFodHZ3?=
 =?utf-8?B?UmQ4UC84Z010cGkzNHFvalZVQ282SDVxOWpZdkJzYjdKeEJIYnNUQ3NJeUJk?=
 =?utf-8?B?a2Q0cmd2Y1Q5ckV4UjQxclNnQWhHWS9QSFlwdXAzbU80eFNkdWJHNzdhWTUx?=
 =?utf-8?B?eXJqU1J0Q2hVWVl3LzhudmVLQm1aVkV3bVNRT0lLd0p6ZVFmRUtBN2cyczJZ?=
 =?utf-8?B?L2ZHSWVhWVplNnN6SFBCQ0pGQXk1TEdGOUNMclRJZjdoNDZSSE1VRTREaWdE?=
 =?utf-8?B?cnVYUU1Ec1RGZjMxQXBJTWw3dG9xNWo1MnFRV2c2anVmUmRsRDJDTTg3Vzlv?=
 =?utf-8?B?TzhTL1hMcElLZjJrV1NXbnhiQ1V6eFFKc3FyRXFDU25sWjdwN3VMVUN3c1g3?=
 =?utf-8?B?WFRLMDBqQXBobHF4NzFITW5XUTJ0SlkrbXFrWldUNzBMdjN2a2s5MFBBMXJD?=
 =?utf-8?B?aTV3S21NL09CTE1jOVE1LzdWU2NNRjdOK3NQejlkVk5seFZOMGw0SlkrVElU?=
 =?utf-8?B?Z245Rys1SEc2WW1uUHExZStSS0VVNm5IeThlMDhVangwSW5SL203Q3lsVGVJ?=
 =?utf-8?B?dkJSK09MeTl0Nmkyc2tQWlMvL0lCN2dWR2tyWmY4QlZSbjlxWWJ5TXNaWnh1?=
 =?utf-8?B?VlNYTDRXMWhLYmFoVGE2Q1o1R2lzWUZWTENYOHpOek1MVEduOGhNbk11UlRR?=
 =?utf-8?B?WmFtMmNXMUdPWXl5U3l6Z0dwU0pZWWw0MzNTd2Nvb2ZLOVlqeTIvNW8wNDBC?=
 =?utf-8?B?d0w3bUprYjNqK3haL3NXV3AyYUdyMkNIUk9RQ3NGNUg1M0V6blBlTFhFSFVO?=
 =?utf-8?B?SW9KbjVkbHQyaHdVVTU0WllqbFYyZFo5cmhtWnhFVm1ORlVwSzYrUkdzWTBF?=
 =?utf-8?B?ckFPVHZZUCtOTlE1QWVPeVZHdy9VQjcxUit0RFA0TktmWlV6N1BkVGUxdFJm?=
 =?utf-8?B?V0tyTUhwMGJpRjdyZG0xTG10cGtSWEVsSGE0anplbDkrQ0Y2WThqUUdDdmxX?=
 =?utf-8?B?dHA4VkdpWTJFVkVRUmpBVlphbFBObEphazU0U1NBQS9UazJQblB4QW1sZk9q?=
 =?utf-8?B?UzhKNWVTK2lKNmZnM24xMFBydGJtaVJMSmVrTmxjMmtvU0c2NmFEMmc5RVRo?=
 =?utf-8?B?L0Y2dFplemxxVHh5L2x2WTlac25wdjRYWmp0R1VnR3RkdmNwYXFTdkJjYjF0?=
 =?utf-8?B?QVBSTUpaN3Y3dEVVbVlBMjBZeFhrY09XbHpSK0ZJdEtvNFVOZlJRa1d4OHNB?=
 =?utf-8?B?Yzl6dnpCRGFtZjVGay9nckZlWHFPYXRub0Z4eFlGb2gvNjI2QTNxVm41bGJ6?=
 =?utf-8?Q?ygWDnmLXZbK+Ei+wnz?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3611AB571CBEB3419A82AE576E3A79CB@eurprd04.prod.outlook.com>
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
X-OriginatorOrg: criteo.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8974.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1170b9a1-baef-42b3-de72-08df60e8414d
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 11:31:15.3913
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: XmDB2niyBxFIel5GWmqgQDPLQOlRiRkh6yoJh41QyPMgGnAj9ZmKNYVGFWzo1CkPS226cnJ8ivq9+2m3z8Z52w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB7106

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMDg6NDM6MzRBTSArMDEwMCwgTWljaGFsIFN3aWF0a293
c2tpIHdyb3RlOgo+IFdoeSBub3QgdG8gdXNlOgo+IGRldmxpbmsgZGV2IHBhcmFtIHNldCBwY2kv
MDAwMDoxNjowMC4wIG5hbWUgbXNpeF92ZWNfcGVyX3BmX21heCB2YWx1ZSA2NCBjbW9kZSBkcml2
ZXJpbml0Cj4gYW5kIHJlbG9hZCBhZnRlciB0aGF0Ogo+IGRldmxpbmsgZGV2IHJlbG9hZCBwY2kv
MDAwMDoxNjowMC4wCj4KPiB0byBpbmNyZWFzZSBwZi0+bXNpeC5tYXg/Cj4KPiBUaGUgaWRlYSB3
YXMgdGhhdCB1c2VyIGNhbiB0d2VhayB0aGlzIHBhcmFtZXRlcnMuCgpIaSBNaWNoYWwsCgpZb3Un
cmUgcmlnaHQsIGRldmxpbmsgY2FuIHJhaXNlIGl0LiBJdCdzIGEgZ29vZCB0aGluZyB0aGF0IHVz
ZXJzIHdpdGgKY3VzdG9tIG5lZWRzIGNhbiB0dW5lIHRoaXMgdGhyb3VnaCBkZXZsaW5rLiBCdXQg
SSB0aGluayBpdCB3b3VsZCBiZQpuaWNlIHRvIGFsc28gaGF2ZSBzYW5lIGRlZmF1bHRzIHRoYXQg
d29yayBvdXQgb2YgdGhlIGJveCBmb3IgbW9zdCB1c2UKY2FzZXMsIGFuZCB1c2luZyAyOCBjb3Jl
cyBvbiBhIG5ldHdvcmtpbmcgaG9zdCB3aXRoIGEgMzItY29yZSBDUFUgbGlrZQpvdXJzIHNlZW1z
IGNvbW1vbi4KCkFsc28sIGV0aHRvb2wgYWxvbmUgd2FzIGVub3VnaCBiZWZvcmUgZWUxM2FhMWEy
YzVhLCBhbmQgaXRzIGNvbW1pdAptZXNzYWdlIHNheXMgaXQgc2hvdWxkIHN0aWxsIGJlOgoKICBT
dGlsbCwgdXNpbmcgZXRodG9vbCB0aGUgbnVtYmVyIG9mIHF1ZXVlcyBjYW4gYmUgY2hhbmdlZCB1
cCB0bwogIG51bV9vbmxpbmVfY3B1cygpLiBJdCBjYW4gYmUgZG9uZSBieSBjYWxsaW5nOgogICRl
dGh0b29sIC1MIGV0aFggY29tYmluZWQgJChucHJvYykKCiAgVGhpcyBjaGFuZ2UgYWZmZWN0cyBv
bmx5IHRoZSBkZWZhdWx0IHF1ZXVlIGFtb3VudC4KClRoZSBxdWV1ZXMgY2FuIGluZGVlZCBiZSBj
aGFuZ2VkLCBidXQgbm90IHRoZWlyIHZlY3RvcnMsIHVubGVzcyB1c2luZwpkZXZsaW5rLCB3aGlj
aCBoYXMgYSBoaWdoZXIgY29zdCB0aGFuIGV0aHRvb2wgaGVyZTogdGhlIHJlbG9hZAp1bnJlZ2lz
dGVycyBhbmQgcmVjcmVhdGVzIHRoZSBuZXRkZXYsIHJlcXVpcmVzIHJlbW92aW5nIGFsbCBWRnMg
Zmlyc3QsCmFuZCBhZGRzIG9wZXJhdGlvbmFsIGJ1cmRlbiBjb21wYXJlZCB0byBhIHNpbXBsZSBl
dGh0b29sIC1MIGNvbW1hbmQuCgp2MiB3b3VsZCBwcm92aWRlIHN1Y2ggZGVmYXVsdHM6IGV0aHRv
b2wgd291bGQgd29yayBhZ2FpbiB3aXRob3V0CmRldmxpbmsgd2hlbiB0aGVyZSBhcmUgZW5vdWdo
IHZlY3RvcnMsIGFuZCBub3RoaW5nIHdvdWxkIGNoYW5nZSBvbgpoaWdoLWNvcmUgc3lzdGVtcy4g
ZGV2bGluayB3b3VsZCBzdGlsbCBvdmVycmlkZSBpdCBmb3IgY3VzdG9tIG5lZWRzLgoKSSdtIHNl
bmRpbmcgdjIgYXMgYSBzZXBhcmF0ZSB0aHJlYWQuIEZlZWwgZnJlZSB0byBjb21tZW50IHRoZXJl
LgoKVGhhbmtzLApEYW1pZW4K
