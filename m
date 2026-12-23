Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798026479;
	b=3LDHYQUJVGcRkG2cjfZHbL9Gq2nUw4yut0HVkL4vIV1aQ/srvApiNKrfDDxQ5+R3do5m
	 CywBwexPj2f+TNTAOuv2d/ek2ATICy/lM1d7DwAEclg6SnPNHBRefIFSlljLBCaeoRjBg
	 FFcesK88OTF+5P7c9F27f+lk6WDvtr0qigDhY+U3uXcab98fwnzxYdWx4rivU9lp6Ta4r
	 988sHW5dMeXP2AAujnPv4tr5roE4D2SMzxoF3hivyLAo2tHaBvifCRSS5UF7enuzh+aw0
	 CJCV6BgRSiUN/velHrII9cVd8rob1+Ja+MufMDRNnYU08N5CZfDg9ihtflHuZqishGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026479;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:x-mailer:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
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
	bh=9tIu6p86bOxIVcDOGh2DIrzA+cHVBryJYrCc67QM4jk=;
	b=mrdDLln3DrJd4evLe2O+lE7SfnpVeOFY3w157HhKCgsrTOEcQpm2DUr+i1zhkvVDl4C/
	 63J8hTDgbh7+EoKA35B1mJVXJKUX4qMsVHANNTs5IxHyGQSwAhCLTdnCLHig5+it1p4vB
	 dHewvGMvIULCuaWvm0ucv+fODgm7+NaUG4pxuUBAHl0KQzNiYq1VZKf63xt7AMxmk+lkW
	 MoKFywO0SHHBdVaMX6J9FCKdRlMoCwW9xhmmGy/QqiG627SM2RoxNhTaGPlG4ylkRXuGR
	 kL0Tp+TZWwS4FbrEyPKmZBJOBOVBl90jW9IwOA+fx5OG6pdMrhr9/5hY4tTGdxBvlYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=criteo.com;
	spf=pass smtp.mailfrom=criteo.com;
	dkim=pass header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=HrEm+isM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.63
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010063.outbound.protection.outlook.com [52.101.69.63])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22040606A31A;
	Wed, 23 Dec 2026 11:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22040606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=criteo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=criteo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=criteo.com header.i=@criteo.com header.a=rsa-sha256 header.s=selector2 header.b=HrEm+isM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QeIQefKy9xZz0luMiUkqMhY1djEMAb7HL+t2j4UlGj5JliIg7GPXXEZgdKVUkLphoWT9gH0uKZ+2O3qiTTJuVc3H2SUTiPRa6xG3wIL+PGLYS/PEZ4+j8tfIYmV1GDxt5+wt9XRM6UJcB2u8IIkw7mydawwT4JI5VQgX/VNd6Ig3wudiw0uQxruc5TyA/ZCqmKCEfixZt886AHTLCEV2aOD9+q4mdi61m4oocLbBZBc5WMUdAMfpAvwjGdH5xhPb3UyF28P+fRviMALJ9ytYsRKUEbeYHxoibaeps9A7jIfzaExcUzuwixDPlsPcx9OpfteUxBiE3NBjFT/RHszfTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9tIu6p86bOxIVcDOGh2DIrzA+cHVBryJYrCc67QM4jk=;
 b=nrHXjFnKXFwghJXm8BWnaPUQb1iRXXGoZCrTp3r/698CjMKE5T+Ve3u1E1tNXAdAhYqCFGA9hqTZVRq0daBL74kzIDM+SgNQe/uid2lOMKSjG9dvqy51uvsb6Pbka+GbFjDC3VdVdBpA5Zv2r5S3EEShsB+DH5N3M88hONxUe/h5GHz+6zwRpReQqTq7s7a7iFTza5x7AP99xDdau5ICihciU7sZ+sLmzpXgKJlxDUJc4pZNUYa3QRKEwTRgdh+BJVAE63SofysJWSNgG9+uAGuL5GDNwINJb+Iq3pPH7R7IJ6SEGEEzS5qCVvfG0WD+jcHfAYsgbt8zIxLO4PpEcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=criteo.com; dmarc=pass action=none header.from=criteo.com;
 dkim=pass header.d=criteo.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=criteo.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9tIu6p86bOxIVcDOGh2DIrzA+cHVBryJYrCc67QM4jk=;
 b=HrEm+isM8cBO/lxCuzxZPCxpUWiCb3p1TvewJJTyRWBqdp5TMGr21MRZseD8/hk1DlkcNYCXfSC58wh3DwJPaOBS55ew92Dsn8cjQvySyrIptGoPQWvBAPSHju/l+/KDq9yoOBfiKoDoOFlHqPdyFTClZ8+nNUlKxOBqObFgxxvxRISNZl53vCap+MgKbZ9KtIItzm6KDnVKEbn5kKPMXHuiLzSUeivh/OIUNiAh3FRQslI5BfwoiTZ88Swmu/SRUwp+wrCXQwyNDiwPrrp0tCIiqLgheFfuXvWVQJWf3wl/l79fNYb/bbMPE8jyhS9lMg3xbxGf20+w6gWlwaKq7Q==
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com (2603:10a6:102:20d::21)
 by AMBPR04MB642219.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 11:47:54 +0000
Received: from PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff]) by PAXPR04MB8974.eurprd04.prod.outlook.com
 ([fe80::6c1:334d:deb8:5aff%5]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 11:47:54 +0000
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
Subject: [PATCH iwl-net v2] ice: fix MSI-X max capped by the default queue
 count
Thread-Topic: [PATCH iwl-net v2] ice: fix MSI-X max capped by the default
 queue count
Thread-Index: AQHdktNyWDtKo1zqNUClZN4NPQ2gbQ==
Date: Wed, 23 Dec 2026 11:47:54 +0000
Message-ID: <20261223114740.1528885-1-d.claisse@criteo.com>
Accept-Language: fr-FR, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: git-send-email 2.53.0
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=criteo.com;
x-ms-traffictypediagnostic: PAXPR04MB8974:EE_|AMBPR04MB642219:EE_
x-ms-publictraffictype: Email
client-request-id: aeab4450-0869-455e-99f7-91637bcac618
request-id: bb3de3fc-758f-4546-c8f5-08df60ea94c6
x-ms-office365-filtering-correlation-id: bb3de3fc-758f-4546-c8f5-08df60ea94c6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|366016|18002099003|38070700021|261102123227099003|10067099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261021123027099003|261021135927099003|261009223027099003|56012099006|11063799006|5023799004;
x-microsoft-antispam-message-info:
 6ClIyTxkeK2eiPysmDT9urASdwLSa4Zp35jxzmU80+kyKoICckFi3Vuinkwc6whgYHnrdhlv+j32j+TtrD57EsQ2xprCIfDs+T4a0+aGrIHtoUoT/EBku2JrLLXzReBhuo3892C3N6Ai9148HZtFUYrwiFXAVXHyoYus0KFCqgdVfJzZl9EG6YPfezh9o3q5Gwg4oLyIStFR8BKT0uamvuHeMI9MBqoEFta74qORg/nZVjaD2V9gTML83Vzmvkynfh44p3V65y7ztGiyZC2K8U+rVEgMGjgmoV9c7utG/01Hsr/GO1TQEqFM+yVz+Yarr93pH3vHbE2HnlIXC3WUX4gNePc5em/4/Zejf8YPvxAc5NAUK1Iw6gZ9EtASLeWm75Wj44kZziTkBeaTP+Csii1aV4zFU6v8PXROjnBiNrr9lq954KdyaHy6aOKOljOjmtRRjbv+uFakkhCVu4nYSCvQ8Ku5RbX0VwS9NC8NhesQpICbX9ZyLsuCv5RzxeU7ZmRYKhZ3yj7sDh+qT8afj3KPADHPEVWXHJDQsQxnx7uT0W3fF+McdhKJ91eVQ/ANslva7zGsWTwgAG9Z76GdyAm8X7sONhkcmZWNDx8aIbyMpclMjfHX+0Ih6JTSaQdEB1I3VDzP099H7nmzWa1e36iZlBQkc7TJe/XgK+fkUUk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(18002099003)(38070700021)(261102123227099003)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021135927099003)(261009223027099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZU5tQ3VKZlNEZkJlTTVXTlhJL25VRFE2SFpQRVNNM21Hbzc1T3oraGQrbzYy?=
 =?utf-8?B?akNpdlpCVXpsbjlCWmZ2S0psM0czYWlzZ2cwNnhVaDlnbGRtMUJkT3RwRlRl?=
 =?utf-8?B?Kzh0K1V4b05PWDhTdDhWT0s5Qm13TzdzcFRJcGNHUzhwTWtzbUsvWkpGZWR6?=
 =?utf-8?B?V3lBdW05RWNDaFRNUDEvZ0kzcDVEdlRCT21RcW9KUFhRRGMvcklYSnhudDV6?=
 =?utf-8?B?TnlKRFRTRGp3TldQc3lST01zVXJjOHRXcktIMFNsaExjS2xuQllmaTU5Tlpk?=
 =?utf-8?B?VFlsZGg2UVF3UUpMcEIwaFhBK1A1T3dsYkM4M3BIZDZNY0JkOThuSkpkRUtY?=
 =?utf-8?B?WlFOejd5ZjM2WU9EQzZXL2NPa2hNZFhwcnNONUhzMGxEVHhIeVFHNGhTQlBu?=
 =?utf-8?B?UEJZbEdzSFFlRnREQkxuYjB2dFlGNktUUUVYYTE4QlduUVdvYTI3dkluY0Q1?=
 =?utf-8?B?SXVqeXl2UU9KbEgzcnBGN3dJeUtjNVBURWR0c1pxZTZVVkwvcVVSdjYzMERS?=
 =?utf-8?B?YU9ZNFRYRlpPbUZ2aEdSVFlLVk0xRStONU95b2FmdzFkdlBjOEpNeFRLWWxZ?=
 =?utf-8?B?SERtZzgxaUcvc254YXhwWWxMb1NNUE1idEZnNVVMM1FkK3ZHQm1UaGhNcEtl?=
 =?utf-8?B?ZlZETFY4WWlWcE4yOHE1VzlnNC9OdklPeitnWHJhOThyWXpiT1FVY29RSGov?=
 =?utf-8?B?TnZ4ME5XZFg2QlhrTm0rc05QNkhXY0RLOWtGUEhoakNZbTlnRDFVelRzclRt?=
 =?utf-8?B?QmNRU2FGZDdaYUZpR21CUWs1YmJ6TGc1TmE5YStybzAxNGF3S3g2dUhSSEJy?=
 =?utf-8?B?NEQyQzVTTDBJODRtL3F6NHNZek9kVlA4cWtyTWtDblJFNVpxNytoWEg2TmlE?=
 =?utf-8?B?MXA4ak4zNzllVEk4RXQvSG1pOXJORUhqcVQrZVQyaURQaHFUbE1kVms4MzBa?=
 =?utf-8?B?SkEzd3l3ZGJtQ1V3cEpMK00zeWh3YjM5bTF2RFVydVhhL0s0blIzOW9OVmVn?=
 =?utf-8?B?c2VmVk9QTEF4MXhwblBoeG1HQkNvVEptMThaTUg2MDZJdmNPc2VOaFY3OThY?=
 =?utf-8?B?Vms2OHY0MkF4ckl2cHhpdXVXeDR0ckdINmN6aGZQdDFqZ1B2MWFNTkpEQzlP?=
 =?utf-8?B?TldSTHNrR3gxbTJIdHBkblF2TkltQkdGUHBscEE0YzhoZEhvekVZczEwc2Q4?=
 =?utf-8?B?N0dOUUY5VzhaTXlhMXlGNi9VeGZOVGpMNWY0SlRQV3Y5MmxVN0lwaDAyR0wx?=
 =?utf-8?B?ajlOZi9qVHZENURqTmRwWnZnYmxRZCtDVTNFMWdSdTZiUXhZTENsM29LeFJ6?=
 =?utf-8?B?WTdnN3QvZUdKVXVYVnFpaldYNEZDcitzMmxJWi9lbUFVaXQ3RFhGTEVWajE2?=
 =?utf-8?B?NXdOVzNzSWRrWWhWekpEME9BSHdZcURCdlNCbW1OeHQreE9CSldsb2hsUXVH?=
 =?utf-8?B?Q1NDSGo1RE52NkViT1dVc3phWCtZTmRybnlXWUxxR0J1VWhDNG9Td0YvcXBB?=
 =?utf-8?B?SXBXaC9MMytLM0FjdHRhRlhRSWhUTlJycTAxZ2JKWVpaeGFsZ2xtOGlZelFk?=
 =?utf-8?B?ejVYVWljb1NETzNqdVlSU2lZUmFZeXhqVjNiclM1dkdTcytxYUxidkhhaDQ0?=
 =?utf-8?B?Qm1aR28vWTNZVGZRenlZcm9GaksrTGtmdjErdnVUZlZlNDN6OGdUMk5PMXUv?=
 =?utf-8?B?MEhOUUdoS241UXkrMjhwYzhmcGNpYW0wUEI3Q0RoMDBiZjZmYXBHTmsreklR?=
 =?utf-8?B?UlZGMDJ2bmVPRE96d3RFYk5BcFZLWXlpalhOZngySGliRjJhNnZ3SlRsWVdG?=
 =?utf-8?B?aFVKR3JIWDhkZFFmSWN0ckJZeHp1c1BpR1Q1d2Q4cjUrZUoyM3lDb3M1MEFT?=
 =?utf-8?B?dHpVUzd2MTArQ2FWTi9sY0g2MXZFK0p6ZlJwdzVEcnJ1b3JCSlppSURIV0Zp?=
 =?utf-8?B?TkVGcjBGZTMwc3JEcWtzYmNwNFRXU0hkaWhwYXVJTlM0WHpKT0tFZWNaN3JR?=
 =?utf-8?B?TGpsdjdUcEpWU3ZrY3lsNE9KMWVKZkV6NWU0MkRyeHJOaUxpWTJrVjYrOTBz?=
 =?utf-8?B?VjRVaDBuY005aXNEOXJONEx4NEVoRVlNUy91Y2pzcHB2L092Z2JQK2VHOHgy?=
 =?utf-8?B?UVdhL2RNb3l1SThMTlVQanZrbGtFeWIyUklKMCtWc1NjOVdPKzZ0ZGNWZWZE?=
 =?utf-8?B?Q1BNZlpobXpXV0dSRFpaVzlaUy9aTEdCSkdvM2NNMmM0SnpkSWVYNllVRDRr?=
 =?utf-8?B?a2tKVDJWZWduVXl3ZjZUUG1aY01vVEJ5enQ5U1JXS2RHQXFtbzJiZXZTTXJa?=
 =?utf-8?Q?yQ74xu8Jh+BN9r/Ueg?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2F2139EE92CD5D44B269FD7278F37F60@eurprd04.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: bb3de3fc-758f-4546-c8f5-08df60ea94c6
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 11:47:54.4284
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 2a35d8fd-574d-48e3-927c-8c398e225a01
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6nGcI3rxRP9p9uX5e0jgfAkeFQZOhgYCfgDdpFU6jcm97Ntpt6nOQflS1XPzZ2aIpL5P+mqm0/5bpcd+DHvVnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB642219

Q29tbWl0IGVlMTNhYTFhMmM1YSAoImljZTogdXNlIG5ldGlmX2dldF9udW1fZGVmYXVsdF9yc3Nf
cXVldWVzKCkiKQpsb3dlcmVkIHRoZSBkZWZhdWx0IG51bWJlciBvZiBxdWV1ZXMsIGFuZCBzdGF0
ZWQgdGhhdCBldGh0b29sIGNhbiBzdGlsbApyYWlzZSBpdCB1cCB0byBudW1fb25saW5lX2NwdXMo
KS4gQnV0IGl0IGFsc28gbG93ZXJlZCBwZi0+bXNpeC5tYXgsIHRoZQptYXhpbXVtIG51bWJlciBv
ZiB2ZWN0b3JzIG9mIHRoZSBQRiwgdG8gd2hhdCB0aGlzIGRlZmF1bHQgbmVlZHMuIE9uIGEKMzIt
Y29yZS82NC10aHJlYWQgaG9zdCwgImV0aHRvb2wgLUwgPGRldj4gY29tYmluZWQgMjgiIGlzIGFj
Y2VwdGVkLCBidXQKb25seSAxNiBxdWV1ZSB2ZWN0b3JzIGFyZSBhbGxvY2F0ZWQgYW5kIHF1ZXVl
IHBhaXJzIHNoYXJlIGludGVycnVwdHM6CgogIGljZSAwMDAwOjQ1OjAwLjA6IEZhaWxlZCB0byBh
bGxvY2F0ZSAyOCBxX3ZlY3RvcnMgZm9yIFZTSSA2LCBuZXcgdmFsdWUgMTYKCkFsdGhvdWdoIGl0
IGlzIHBvc3NpYmxlIHRvIHdvcmsgYXJvdW5kIHRoaXMgaXNzdWUgd2l0aCB0aGUgZGV2bGluawpw
YXJhbWV0ZXIgbXNpeF92ZWNfcGVyX3BmX21heCBhbmQgYSByZWxvYWQsIGl0IGxvb2tzIHByZWZl
cmFibGUgdG8gaGF2ZQpzYW5lIGRlZmF1bHRzIGZvciBtb3N0IHVzZSBjYXNlcy4KClRoZSB2ZWN0
b3JzIGFib3ZlIHBmLT5tc2l4Lm1heCBhcmUgcmVzZXJ2ZWQgZm9yIFZGcy4gU2l6ZSBpdCBmcm9t
Cm51bV9vbmxpbmVfY3B1cygpIGFzIGxvbmcgYXMgdGhpcyBsZWF2ZXMgYXQgbGVhc3QgaGFsZiBv
ZiB0aGUgdmVjdG9ycyB0bwpWRnMsIGFuZCBmcm9tIHRoZSBkZWZhdWx0IG51bWJlciBvZiBxdWV1
ZXMgb3RoZXJ3aXNlLiBUaGlzIHdheSwgc3lzdGVtcwp3aXRoIGZld2VyIGNvcmVzIGNhbiBoYXZl
IG9uZSB2ZWN0b3IgcGVyIHF1ZXVlLCB1cCB0byBvbmUgcXVldWUgcGVyIENQVSwKYW5kIFNSLUlP
ViBzdGlsbCB3b3JrcyBvbiBoaWdoLWNvcmUgc3lzdGVtcywgd2hlcmUgbm90aGluZyBjaGFuZ2Vz
LgoKQWxsIFZGcyB0aGF0IGNvdWxkIGJlIGVuYWJsZWQgYmVmb3JlIHN0aWxsIGNhbi4gQnV0IGRl
cGVuZGluZyBvbiB0aGUKbnVtYmVyIG9mIENQVXMgYW5kIFZGcywgZWFjaCBWRiBjYW4gZ2V0IGZl
d2VyIHZlY3RvcnMsIGFuZCBzbyBmZXdlcgpxdWV1ZXMsIGVzcGVjaWFsbHkgd2hlbiB0aGUgbnVt
YmVyIG9mIENQVXMgaXMganVzdCBiZWxvdyB0aGUgbGltaXQsIGFzCmluIHRoZSBzZWNvbmQgbGlu
ZToKCiAgICAgICAgICAgICAgICAgICAgICAgICAgIFBGIG1heCAgICAgICB2ZWN0b3JzIHBlciBW
RgogICAgICAgICAgICAgICAgICAgICAgIGJlZm9yZSAgYWZ0ZXIgICAgYmVmb3JlICBhZnRlcgog
ICA2NCBDUFVzLCAyIHBvcnRzICAgICAgICAzNiAgICAxMzIgICAgICAgICA1ICAgICAgNQogIDIw
MCBDUFVzLCAyIHBvcnRzICAgICAgIDEwNCAgICA0MDQgICAgICAgICA1ICAgICAgMwogIDUxMiBD
UFVzLCAyIHBvcnRzICAgICAgIDI2MCAgICAyNjAgICAgICAgICA1ICAgICAgNQogIDUxMiBDUFVz
LCA0IHBvcnRzICAgICAgIDI2MCAgICAyNjAgICAgICAgICAzICAgICAgMwoKKGNvbXB1dGVkLCB3
aXRoIFJETUEgYW5kIEZsb3cgRGlyZWN0b3IgZW5hYmxlZCwgYW5kIDIwNDggdmVjdG9ycyBhbmQg
MjU2ClZGcyBwZXIgZGV2aWNlIHNwbGl0IGJldHdlZW4gcG9ydHMsIGFsbCBvZiB0aGVtIGVuYWJs
ZWQpCgpUaGUgaXNzdWUgd2FzIGZvdW5kIG9uIGEgbWFjaGluZSBpbiByZWFsIHVzZS4gVGhlIGZp
eCBoYXMgYmVlbiB0ZXN0ZWQgb24KdGhpcyBob3N0LCB3aXRoIGEgMi1wb3J0IEU4MTAgTklDIGFu
ZCBSRE1BIGRpc2FibGVkOiB3aXRoIDY0IGNoYW5uZWxzLAo2NCBxdWV1ZSB2ZWN0b3JzIGFyZSBh
bGxvY2F0ZWQsIGFuZCBhbGwgMTI4IHN1cHBvcnRlZCBWRnMgY2FuIHN0aWxsIGJlCmVuYWJsZWQs
IHdpdGggNSB2ZWN0b3JzIGVhY2ggYXMgd2l0aG91dCB0aGlzIHBhdGNoLgoKRml4ZXM6IGVlMTNh
YTFhMmM1YSAoImljZTogdXNlIG5ldGlmX2dldF9udW1fZGVmYXVsdF9yc3NfcXVldWVzKCkiKQpD
Yzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpTaWduZWQtb2ZmLWJ5OiBEYW1pZW4gQ2xhaXNzZSA8
ZC5jbGFpc3NlQGNyaXRlby5jb20+Ci0tLQp2MjoKIC0ga2VlcCB0aGUgZGVmYXVsdCBudW1iZXIg
b2YgcXVldWVzIGlmIHRoZSBQRiB3b3VsZCBvdGhlcndpc2UgdXNlIG1vcmUKICAgdGhhbiBoYWxm
IG9mIHRoZSB2ZWN0b3JzLCB0byBwcmVzZXJ2ZSBTUi1JT1Ygb24gaGlnaC1jb3JlIHN5c3RlbXMK
IC0gbWVudGlvbiB0aGUgaW1wYWN0IG9uIHZlY3RvcnMgcGVyIFZGIGFuZCB0aGUgZGV2bGluayB3
b3JrYXJvdW5kIGluIHRoZQogICBjb21taXQgbWVzc2FnZQp2MTogaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvbmV0ZGV2LzIwMjYxMjIxMTcwMDUyLjE0MzQ3ODUtMS1kLmNsYWlzc2VAY3JpdGVvLmNv
bS8KCiBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX2lycS5jIHwgMjAgKysrKysr
KysrKysrKy0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspLCA3IGRlbGV0
aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2Vf
aXJxLmMgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX2lycS5jCmluZGV4IGNk
NTk1Nzk1NjhiNy4uMTVlN2NkZWY5NjlkIDEwMDY0NAotLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5l
dC9pbnRlbC9pY2UvaWNlX2lycS5jCisrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lj
ZS9pY2VfaXJxLmMKQEAgLTEwNCwxMiArMTA0LDE5IEBAIHN0YXRpYyBzdHJ1Y3QgaWNlX2lycV9l
bnRyeSAqaWNlX2dldF9pcnFfcmVzKHN0cnVjdCBpY2VfcGYgKnBmLAogfQogCiAjZGVmaW5lIElD
RV9SRE1BX0FFUV9NU0lYIDEKLXN0YXRpYyBpbnQgaWNlX2dldF9kZWZhdWx0X21zaXhfYW1vdW50
KHN0cnVjdCBpY2VfcGYgKnBmKQorc3RhdGljIGludCBpY2VfZ2V0X2RlZmF1bHRfbXNpeF9hbW91
bnQoc3RydWN0IGljZV9wZiAqcGYsIGludCB0b3RhbF92ZWN0b3JzKQogewotCXJldHVybiBJQ0Vf
TUlOX0xBTl9PSUNSX01TSVggKyBuZXRpZl9nZXRfbnVtX2RlZmF1bHRfcnNzX3F1ZXVlcygpICsK
LQkgICAgICAgKHRlc3RfYml0KElDRV9GTEFHX0ZEX0VOQSwgcGYtPmZsYWdzKSA/IElDRV9GRElS
X01TSVggOiAwKSArCi0JICAgICAgIChpY2VfaXNfcmRtYV9lbmEocGYpID8gbmV0aWZfZ2V0X251
bV9kZWZhdWx0X3Jzc19xdWV1ZXMoKSArCi0JCQkJICAgICAgSUNFX1JETUFfQUVRX01TSVggOiAw
KTsKKwlpbnQgdGFyZ2V0X3ZlY3RvcnMsIG90aGVycywgcmRtYTsKKworCXJkbWEgPSBpY2VfaXNf
cmRtYV9lbmEocGYpOworCW90aGVycyA9IElDRV9NSU5fTEFOX09JQ1JfTVNJWCArIHJkbWEgKiBJ
Q0VfUkRNQV9BRVFfTVNJWCArCisJCSAodGVzdF9iaXQoSUNFX0ZMQUdfRkRfRU5BLCBwZi0+Zmxh
Z3MpID8gSUNFX0ZESVJfTVNJWCA6IDApOworCXRhcmdldF92ZWN0b3JzID0gb3RoZXJzICsgbnVt
X29ubGluZV9jcHVzKCkgKiAoMSArIHJkbWEpOworCisJaWYgKHRhcmdldF92ZWN0b3JzID4gdG90
YWxfdmVjdG9ycyAvIDIpCisJCXRhcmdldF92ZWN0b3JzID0gb3RoZXJzICsgbmV0aWZfZ2V0X251
bV9kZWZhdWx0X3Jzc19xdWV1ZXMoKSAqICgxICsgcmRtYSk7CisKKwlyZXR1cm4gbWluKHRvdGFs
X3ZlY3RvcnMsIHRhcmdldF92ZWN0b3JzKTsKIH0KIAogLyoqCkBAIC0xMzcsOCArMTQ0LDcgQEAg
aW50IGljZV9pbml0X2ludGVycnVwdF9zY2hlbWUoc3RydWN0IGljZV9wZiAqcGYpCiAJCXBmLT5t
c2l4Lm1pbiA9IElDRV9NSU5fTVNJWDsKIAogCWlmICghcGYtPm1zaXgubWF4KQotCQlwZi0+bXNp
eC5tYXggPSBtaW4odG90YWxfdmVjdG9ycywKLQkJCQkgICBpY2VfZ2V0X2RlZmF1bHRfbXNpeF9h
bW91bnQocGYpKTsKKwkJcGYtPm1zaXgubWF4ID0gaWNlX2dldF9kZWZhdWx0X21zaXhfYW1vdW50
KHBmLCB0b3RhbF92ZWN0b3JzKTsKIAogCXBmLT5tc2l4LnRvdGFsID0gdG90YWxfdmVjdG9yczsK
IAlwZi0+bXNpeC5yZXN0ID0gdG90YWxfdmVjdG9ycyAtIHBmLT5tc2l4Lm1heDsKLS0gCjIuNTMu
MAoK
