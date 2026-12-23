Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798039522;
	b=BYDSO/ZRbefBKlxWaOCdL4A5+mJWNTyyyShL7jwLrRc94H43QHiqslmu69A5buNrP47e
	 qJwkpXpS5QBOGOTIQTnMxxOGWbU+dZ4lJFU/Iv7R8MmyUyVq1lBaGSud0S4RGQdlZdCwk
	 ecseHa5HPjxydDPYFn1bSKpoeVqWFVyKFCn5NJdj7dINB3ENosQLzLTPhAKCiRLU0kh+E
	 eNajBlb2KgmFwmRgsQ+Fd1NW2de5uOtFR5LWT0a3h7xKqmBi5agtG61LF0s573HgiTVG4
	 nqDNY5b2gK/glgTEzSJlqjC1deMU9DlXbSeYZexZiGwSgosCQhXOl7CMEcVaXLSOgBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039522;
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
	bh=r9IJXfMiBVVvD1dOnic5aEacwX5gsGH9n+uRIhohLh0=;
	b=JPWTJG4XAaecdElVo6KDZXPlU011c/VVzLPGdp9ciVjdyfL9+zf6zyBu9aVDsdED8A8R
	 ajti+vNfACpH/xM3BdrQG9F1/HrDtwbIRw78zeKhrF4KFEump/PbhAa9eZI2jLkGk+R50
	 NbfbAJwHGqecob9KM54brLZWIJQOstycsQXTj74tEfPCZDasqCIXpwBxjBL/45YVAdZac
	 sQ6tGE9k4hmNROthxz0sriOzFoGKS9ZER9yzQPs9NuJwpJeBseMkhWjJjU6uf0YYk/GWg
	 NnR818fgjtXBe0eTl+ClVEKkMV67PPGiNYyXPHyvUeiOhLXTLQ0yjTjh6nH52y/DSIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=udFOhALJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.55
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013055.outbound.protection.outlook.com [52.101.83.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C2E606A337;
	Wed, 23 Dec 2026 15:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C2E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=udFOhALJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XQOg2hUzft4AqdjQcTCPa1eyDhpJUmFq7dM8rP23MEfiTLIHjrKrK5VO5Lm9Dih2s4DuBP5v0+2ubtLG2y4fOB2s7a2ILxWj0lfJEFPqNXwrPR2A0slffi08QXSxFBcAmOAG6ieTHGWp7+3mVLBDbjZWf1LN1oS/uOOdBbo0jX88o8BSLy6h1ibQn76R1HRFcHx85+6UoW/60/qLrUh5tboXEVbxwoUt4mqWBuVT+oBmUxpY+T4LjtXR8+JOtBAZxQpoM9hfsfjk8FUM/HdCeRBwghUfly6XZFwT5mYe3Xazj7Y9G+F9Iv7q/ySkV1RfU0gTtBjJIrgvgcF8HkFWnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r9IJXfMiBVVvD1dOnic5aEacwX5gsGH9n+uRIhohLh0=;
 b=dXhVox3hiEqyS6Wr0C2uKZcXNpwnbt5WlSehZndICAGgQIRiCex2QUcu9prRnsil3P5EwijfdFhoTekn6Kj3TVBanM9OUMPTiRpGEMna0+KY5Kt6BGHPqARif/zD1jyLRghtRVgTrMKibMQCyQZ9U6vwL2BWOl3qwfOe6lehYEQtA0pl8RgRKPyDnSTXVqVX1g34gTQFsY2azkfJ67Oz+8ch1WEOPCn8/rHQZ75cthlI5CGtqNp9ycrP/5N+wR7wCutfGQZttKkvaPNoirhaKbHnPUkY82VESvdfYuNnbQZclWdbv2HhRd7IVwMxI6J/59a/x9LImEXDMiQ2iUOauw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r9IJXfMiBVVvD1dOnic5aEacwX5gsGH9n+uRIhohLh0=;
 b=udFOhALJkB7fdi9DjTQm/IqvVVHQwW6j0+dbqNnmzj6c52hZb1DNr9WOYrJrRkAeDCMWSLSD81bcyq99SkwKMV/ZKbPcpYADTWAQSb7WJ6JIchhXIJ0zNnEvWc70FQoBoaBWoSoTu4wLFl8tRzFEMCSxpHkUeeDy+QH3kACCRlJVbE8JWpaWfRJ7+r6MqB8fT0fuh2U5fSGNiPJSmHkjcw4u+2hI70CJbq1XeKXLIqTbEpjtI8+mjJJ858nBUspBOoP7MfBfFp8CYowJMeyTN9QGl4QXOKyYcM1myAJhb8MHqN/T8ANpyjvDEAx0GKRclFQTkp+vFq/jmzhQluhsMw==
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com (2603:10a6:102:20d::21)
 by DU0PR04MB9347.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 15:25:17 +0000
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff]) by PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 15:25:17 +0000
From: Damien Claisse <d.claisse@criteo.com>
To: "michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>
CC: "konstantin.ilichev@intel.com" <konstantin.ilichev@intel.com>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
	"anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
	"przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
	"jacob.e.keller@intel.com" <jacob.e.keller@intel.com>,
	"aleksander.lobakin@intel.com" <aleksander.lobakin@intel.com>,
	"maciej.fijalkowski@intel.com" <maciej.fijalkowski@intel.com>,
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH iwl-net v2] ice: fix MSI-X max capped by the default queue
 count
Thread-Topic: [PATCH iwl-net v2] ice: fix MSI-X max capped by the default
 queue count
Thread-Index: AQHdktNyWDtKo1zqNUClZN4NPQ2gbbdqmMKAgAAlNYA=
Date: Wed, 23 Dec 2026 15:25:17 +0000
Message-ID: <20261223152515.1540541-1-d.claisse@criteo.com>
References: <ayvIpcAUnOzc/VrF@mev-dev.igk.intel.com>
In-Reply-To: <ayvIpcAUnOzc/VrF@mev-dev.igk.intel.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: git-send-email 2.53.0
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
x-ms-traffictypediagnostic: PAXPR04MB8974:EE_|DU0PR04MB9347:EE_
x-ms-publictraffictype: Email
client-request-id: 902698b6-e41a-4fba-a86f-744ebb4a25b9
request-id: bfbf81e1-f195-4d45-124a-08df6108f312
x-ms-office365-filtering-correlation-id: bfbf81e1-f195-4d45-124a-08df6108f312
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|23010399003|1800799024|376014|11063799006|56012099006|38070700021|22082099003|18002099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261022075727099003|261022105027099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info:
 KZaR7mhdhLGOwBGV1YwP/u8lxr7Wi/ucDC6HfjIK5ImHHpSww6T8ewAh1hpZNucTBdJcN+D0HAtvlzyRinbEM3ncfZxOgA3LwsG1FjsHoEZVXxsz2UpGFxheACEeVNdREyVrs8OoJCTV9tg2gasdRHXwFPqPWjFUNxdKE/isquFz57va8LIis3nurxdQmt0Z4XXXCp98X9zPqef8uHeiIDAV3DQCqRHILyS3oVamhTo+w2ihJprkTzpXEcDdl4nPxR1r4xywdctq4PyYUiuvfDNxV+rIsxvcAPnf4Cq83BtnMB0SO7CUbN9P9l0ipx1LyMOctrqdneBiyCqr6cJZgg2eikOwMudTxHbjEVuiz+GyvOmrjmQxOR1HDT40ta1eBvP12H78gmqy4A+MXD2/5oHqB1aB17BIGtiFL0rF3Wy238xOOJkIVt3CQY9pTR1bunSZ62H846RFEb1azcfv1yQbqp2mNSeVIdMAIl5acDxQRqBaKCI5wai8YodneM6AFMIqrqb6RRwcvuwOEFvqOMp6Zo8tXWy5ZdBXFluWvfo20/SAIgh/UMNbap4nkAStGIvvz2ZlrJWsPahcgqmthcYyyTcWwlOBxHRL4LhKw6Xz6gk+PCF6bpYMjhmabGkVjqtuylZiR9raYRjkV2co0K/I0FsraTD9E/SNQCPqmOe2CssEgJeO5Evs8z3BsQlIp3dd3CfiaLxF+B3CXrgLdRxOCoSEA9aJigNJPvbvoc0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(23010399003)(1800799024)(376014)(11063799006)(56012099006)(38070700021)(22082099003)(18002099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022075727099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YzZQOFdzeWFEdUMyWDJ6aWMwR0ZPc09UT0RWMFZieUhtRnA2MEtRditFSlNG?=
 =?utf-8?B?QXBSZEJGYURvSWptODlzUnJ4RjVEZE00OG5FMGtzYm1ZTUdmNUxyQUZvMm9w?=
 =?utf-8?B?bTZKS0ROL2M5RHQ1elJnSzdIQ0RiVzk0TDZhVnhiM1RxR2xXNXA4TlFYZFE4?=
 =?utf-8?B?TFBVOWNYNEdteE9uWXMyUnpZdHJxV2NOTmdzSWZiVkg3SEY5czNyTzNHZFJI?=
 =?utf-8?B?QjI1OXFMS1dUb2JMWko5WGQ2T0dvWkFiUW80N1FWVmJNUVYzMzg4MGVaNWZz?=
 =?utf-8?B?c21rdW5Bdko3LzZ3TWNXb0lQejdDWGc2M3FVMUx1MDdpRHQ2K1hRTkhTQmJm?=
 =?utf-8?B?dEY3dkZaM09UNDJ1cFI2UXVEa3IxYWVlUm9kUlpvc25rdFVwTjRBeHQ2WEZ5?=
 =?utf-8?B?VktIeno3cXNiUWtpK0tZNk9saDBadlpuMVR5YklxY3EyRUJ4YkVNdTZhdXFY?=
 =?utf-8?B?S25GdHYzdU4welBJQ29nTHo5ZjFTS2xqcXVLa05JNnNROVNZZEY0dGpUcEZW?=
 =?utf-8?B?ZVlTR3p1a1RSVWI5QTRMcGlKZ1psaHhRd3VqeFE1UnBrL1RkekhtTXVEZFph?=
 =?utf-8?B?dTk5VENEZjVNTDVGbzlXWU1xOWFkZVg0ZUdyZ1N5NjlCaEE4b25lRTdFVzBt?=
 =?utf-8?B?VTJFbGlPWmFZcVQxK1dscVpTbXBTbFU5YUZFU2M5VGFtZkRhYy9Kc3U2a3ov?=
 =?utf-8?B?SFgvZjRaN1VhT1g3b1lpTFJtd254RjgwV29ONExzWVhacDdBbUQ2UktMMUtx?=
 =?utf-8?B?VzdqaUpSdWp2TzJZbjB0U1V4bDc2Q2xHR0MwUnZ4OXNRajh6MTByV0E1SXRF?=
 =?utf-8?B?YVlGWGdWampQeE40cmxsK0dyYjNNZ3pnOThlMzcxOWc2YkVscHpsaWlicXlY?=
 =?utf-8?B?YXZrV0RYRUlWemk4SHZoanl6M24rbUZxMUxtMXZqRkdpT29hdUpDZTRzb2FJ?=
 =?utf-8?B?REhaZ1hFcC9PdXNJNndUVUNwYm1lNElZeHkrNGp2V2pjbzRESTBmMlBud3pE?=
 =?utf-8?B?eCtmSXEwZUVwZ3VxMUdwRHIrL3hiV3dxQ2pGQlBqMzNva1ZwTmorL2RrTDh3?=
 =?utf-8?B?ejVITldkT3NsL0ZFdlNIK29kWkRsNXNRZVNrVERlSStxY0xqZlNOWjZpYUVO?=
 =?utf-8?B?NitjVUpEbCtpQll2WHNxRGxjUEVXOEVlVXI4dHQ3a1FsQktQdDBYaEFuUW0w?=
 =?utf-8?B?WnpNR0N1ODVxcmlFNktDaCtaZDVTMndWSWFnUnY2TlBETUtGRHUyY2xmQlB6?=
 =?utf-8?B?ZGFpL3N1dlprVm4zQVpMRXUrQXBOQnhmN2JlZHFGUXYwVXBwdElHTDZNOU56?=
 =?utf-8?B?akYycVFMWldDYkFlc0xpRGdxMVArWDNRL0dxbXZlUU02K1RyRkVZTmkyOUZ4?=
 =?utf-8?B?N2xIVFVvaHE1RGZiaEV6MkNwNGZicWVLYUcrblk2L0ZTOGFHWWJNNFVxZHBj?=
 =?utf-8?B?MTcwL0JMT0dYQUR5UXp6L1hPZWU0Z3dwMTZzN1BYNW1rc1BjblJKK0F0SGJD?=
 =?utf-8?B?VGhYTXlBTXVwWlM3cUlJZ1NHUHZ4cVJiMnZ2bTB2MTVacGgybVlqWVRzc2tY?=
 =?utf-8?B?SGpsZHN1NXp2SG9Rd2wrdXJqcDNYTlNHWktMNm5OVlJxTTVYclNmMnVSQXRj?=
 =?utf-8?B?dDcvWWJCQ2lXa0tCMkhPL1VnekIxSDcvMXR1c2Jyd0xUcDhFK0NsR0F3TnRM?=
 =?utf-8?B?akt3Y3RnL0ZKTXJOSkdtWC9tSEhHTUxiMmlENzdlNmNIUVBVc3F4cVpDaTQr?=
 =?utf-8?B?Qyt5TFU2Vmg0d1kyWWc0VldoL0xCYWlyRVJsVG1iZkljMi9icDV0YjRURTY4?=
 =?utf-8?B?Ymx4elJQUmlvdSt3RDZrYkFjWFFoTTFuNUZWeWFUMW0zZWdUS0ZaZDFnUUFz?=
 =?utf-8?B?eDUrNzRHazc3c0lGWGJvNit0QjFYemRuaVNhTDNBSVIydXVzVk1hZXUzRlcv?=
 =?utf-8?B?MWU1TlR3YUY0SjhZUGZoUjBQZXZWOTA4a2hGbThvd0hhd3ZjVHhzMnM4ZXpo?=
 =?utf-8?B?M2RFbzQwSjI4KytmZ1VOZGYwYUs4NXc0QVp4bk15ZWVNclQzY1Z2S010b0Zl?=
 =?utf-8?B?NmlxT0pFU1JrV2FPMi9UWmJ2NCtzV0VyQlZlVDBsZzdyUnBFTHlWNzNNOFhZ?=
 =?utf-8?B?MlM0VWUzWGF5MTllMkc2Z212Z1gxNTIrczhWM0F2UStGUC9yMHQ2Vmhyb0xa?=
 =?utf-8?B?L1JUV25Oa3JWRGN4cjV4a3paVVA3SnR0eTNpMG1WVm1NVjlrd2FPcklHOEhh?=
 =?utf-8?B?dUIrbnpLdzRWQ05ndVpPOEV2cnU5N2V4UVFZdlcweXpjRlAvNjlFYU1YSjNP?=
 =?utf-8?Q?7ymtpgMhxYxHTxdWaz?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A89D2A89F4FA0648837A8CD7DBE9A8A3@eurprd04.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bfbf81e1-f195-4d45-124a-08df6108f312
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 15:25:17.5450
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: aN16BPXHwEvmZectiiSLo5OyInEFf40qB0WHmVFtcGstj67RVWYyHOtwIUkFL7zYLT3mfcwgbTxE231Zmyp80w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR04MB9347

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMDI6MTI6MDVQTSArMDEwMCwgTWljaGFsIFN3aWF0a293
c2tpIHdyb3RlOgo+IERvbid0IHlvdSB0aGluayBhZnRlciB0aGUgY2hhbmdlcyBzb21lb25lIGNh
biBjb21lIHVwIHdpdGggdGhlIHNhbWUKPiBpc3N1ZSBmcm9tIHRoZSBvdGhlciBzaWRlIChwcmV2
aW91c2x5IEkgaGF2ZSBYIE1TSS1YIG9uIFZGcywgbm93IEkgaGF2ZQo+IGxlc3MpIGFuZCBwdWJs
aXNoIGEgZml4PwoKSXQncyBwb3NzaWJsZSBjb21wYXJlZCB0byB2Ny4wLCBkZXBlbmRpbmcgb24g
dGhlIG51bWJlciBvZiBDUFVzIGFuZCBWRnMsCnRoYXQncyB3aHkgSSBtZW50aW9uZWQgaXQgaW4g
dGhlIGNvbW1pdCBtZXNzYWdlLiBCdXQgY29tcGFyZWQgdG8gdGhlCmNvZGUganVzdCBiZWZvcmUg
ZWUxM2FhMWEyYzVhLCBWRnMgbmV2ZXIgZ2V0IGZld2VyIHZlY3RvcnMsIGFzIHRoZSBQRgptYXgg
d2FzIGFsd2F5cyBjb21wdXRlZCBmcm9tIG51bV9vbmxpbmVfY3B1cygpIHRoZXJlLgoKVXNlcnMg
cnVubmluZyBhIGxvdCBvZiBWRnMgb24gaGlnaC1jb3JlIHN5c3RlbXMgYWxyZWFkeSBoYWQgdG8g
bG93ZXIgdGhlClBGIG1heCB3aXRoIGRldmxpbmsgYXQgdGhhdCB0aW1lLCBub3Qgb25seSB0byBi
ZSBhYmxlIHRvIGVuYWJsZSBhbGwgVkZzLApidXQgYWxzbyB0byBnaXZlIHRoZW0gbW9yZSBxdWV1
ZXMuIEV2ZW4gd2l0aCBlZTEzYWExYTJjNWEsIHNpemluZyBpdApmcm9tIGhhbGYgb2YgdGhlIGNv
cmVzIGNhbiBzdGlsbCBiZSB0b28gbXVjaCBmb3IgdGhlbSwgc28gdGhleSBtYXkKYWxyZWFkeSBu
ZWVkIGRldmxpbmsgdG9kYXkuIFRoaXMgc2V0dGluZyBzdGlsbCB0YWtlcyBwcmVjZWRlbmNlLCBz
byB0aGV5CnNob3VsZG4ndCBiZSBpbXBhY3RlZC4KCj4gQW55d2F5IGNvZGUgbG9va3MgZmluZSwg
SSBhbSBub3Qgc3Ryb25nbHkgb3Bwb3NpdGUsIGp1c3QgZG9uJ3Qgd2FudAo+IGV2ZXJ5b25lIHRv
IHR3ZWFrIHRoaXMgaW4gY29kZSB3aGVuIGRldmxpbmsgKyBldGh0b29sIGFsbG93IGFueSBjaGFu
Z2VzCj4gdG8gTVNJLVguCj4KPiBSZXZpZXdlZC1ieTogTWljaGFsIFN3aWF0a293c2tpIDxtaWNo
YWwuc3dpYXRrb3dza2lAbGludXguaW50ZWwuY29tPgoKVGhhbmtzIGZvciB0aGUgcmV2aWV3ISBJ
IGFncmVlLCBjdXN0b20gbmVlZHMgc2hvdWxkIGdvIHRocm91Z2ggZGV2bGluay4KCj4gSnVzdCBj
dXJpb3VzLCBkbyB5b3UgcmVhbGx5IGhhdmUgYmV0dGVyIHBlcmZvcm1hbmNlIHdpdGggdGhpcyBu
dW1iZXIgb2YKPiBxdWV1ZXM/IEkgcmVtZW1iZXIgbWFpbGluZyB0aHJlYWQgd2hlbiB0aGUKPiBu
ZXRpZl9nZXRfbnVtX2RlZmF1bHRfcnNzX3F1ZXVlcygpIHdhcyBpbnRyb2R1Y2VkIGFuZCBtb3N0
IGNvbW1lbnRzCj4gYXJvdW5kIHRoYXQgd2FzIHRoYXQgaXQgaXMgd2FzdGluZyBvZiByZXNvdXJj
ZXMgdG8gc2V0IHF1ZXVlcyB0byBudW1iZXIKPiBvZiBDUFVzLiBGb3IgZXhhbXBsZSBbMV0gb3Ig
WzJdLgoKSSBkb24ndCBoYXZlIGJlbmNobWFyayByZXN1bHRzIHRvIHNoYXJlLCBidXQgdGhlc2Ug
aG9zdHMgYXJlIGRlZGljYXRlZAp0byBuZXR3b3JrIHRyYWZmaWMuIFNvIHdlIHVzZSAyOCBvZiB0
aGUgMzIgY29yZXMgZm9yIHRoaXMgd29yaywgd2l0aCBvbmUKcXVldWUgZWFjaCwgYW5kIGtlZXAg
NCBjb3JlcyBmb3Igc3lzdGVtIGFuZCBob3VzZWtlZXBpbmcgdGFza3MuCgpJIGFncmVlIHRoYXQg
aXQgY291bGQgYmUgYSB3YXN0ZSBhcyBhIGRlZmF1bHQsIGFuZCB0aGlzIHBhdGNoIGRvZXNuJ3QK
Y2hhbmdlIHRoZSBkZWZhdWx0IG51bWJlciBvZiBxdWV1ZXM6IGl0IG9ubHkgbWFrZXMgdmVjdG9y
cyBhdmFpbGFibGUKd2hlbiBtb3JlIHF1ZXVlcyBhcmUgcmVxdWVzdGVkIHdpdGggZXRodG9vbCwg
YXMgd2FzIHRoZSBjYXNlIGJlZm9yZQplZTEzYWExYTJjNWEuCgo+IEkgdW5kZXJzdGFuZCB0aGF0
IGRldmxpbmsgcmVsb2FkIGlzIGxlc3MgaGFuZHkgdG8gdXNlIHRoYW4gZXRodG9vbCAoYXMKPiB5
b3Ugc2FpZCwgeW91IGhhdmUgdG8gcmVtb3ZlIFZGcyBldGMpLCBidXQgY2FuJ3QgeW91IGp1c3Qg
c2V0IGRlZmF1bHQKPiB5b3Ugd2FudCBhZnRlciBwcm9iaW5nPwoKWWVzLCB3ZSBjb3VsZCBkbyBp
dCBhdCBib290LCBiZWZvcmUgY29uZmlndXJpbmcgdGhlIG5ldHdvcmsuIEl0J3MganVzdApvbmUg
bW9yZSBzdGVwLCB3aGljaCB3YXNuJ3QgbmVlZGVkIGJlZm9yZSBlZTEzYWExYTJjNWEsIGFuZCBp
dCdzIGVhc3kgdG8KbWlzcyBhcyBldGh0b29sIHJlcG9ydHMgc3VjY2Vzcy4KClRoYW5rcywKRGFt
aWVuCg==
