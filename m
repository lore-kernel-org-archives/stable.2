Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222428;
	b=OG19yn8yjow3/ouVHNRsFK6OH5p+eHwE5k6sNwcXPc1o1gKD4zfukBtORNIefi6WEaLO
	 YrcXm96iA2kQFAWAF0ridy+CPDGuQExLsCnHoIDMSsz2A/ZzuItBhtiJNNwlOgGy7WHKb
	 vxY56zLVFFiM9ojHJQII7nSmaByB5nSKizVpFyEf9fk1mB+b2Gxz15+YgL3ZqP5qBFU4h
	 mrGbPjEL1bv3cXfeOK0BoXN1E8XTidhgpuPiqbT5/78wGku+zSLieQQbnl9iiq4wo5XO1
	 YcOnTWd379ke55uV03okLw4iuooEJIm4X6wL0ptzIS7q8VPkqmqj5JjjOlk2VIO06EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222428;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=C5zaH9tVSFSJJJd2i1X69gQcT37mhJK0JxZpGvALx5k=;
	b=F9PAmWOCGm4jntuH4+n73W66j4K3m2uEH0jSKud0UFWwMjghf2mJ9zFKUtyXXFRjvUN2
	 BN9zHrTSDNpLKxxqHx2Ngof4jr8ttUmETvg4OwvXGK8Gz6Nrp7pQXP5TtZttsYGIj2Nku
	 Gypttv/qlMFUIaPpQjmU/Tk4Sae1m0nNISUMbANY/ecc7zfvBAsdSP81vBx9ferX3jN8M
	 LF4ieIsCFKerIuEYSi3xacNyYRw1RqeSD5+aNbaYIZ1dx/7Q2GFjHHHiuWsxVaofQhlbA
	 5lR+KoV09ctevohEUSX04xHYtEb3GX9GSLWWQ+w6wUJfLBDUT5wfMlXNVVB8NdIfXcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Pp1zRPcE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.33
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013033.outbound.protection.outlook.com [40.107.159.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433C6606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 433C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=Pp1zRPcE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DJDVpx5nCMuWJaiRms1Pd+ovgBH4z6Tgj9DB2gBTvon8vHGjWZwERfuGjb+BECKX0+jCmELOGKXwbdjrBgT1ZooM3+OZ14PryGdcXH0rhGDctJ61Qjl0d+I0ybw5RlNXrooJg38+sYvrBK2j2MaobC/mlBXNrT1tiMQPXVxXAUVoLWE+UItQbdCZrM/qK88ZfmgoIKqGrOR7CEX3ymRGfr37Dr+sfgkl8WNS8HKejvouGye+SCtMYMMvzJLYD5ARJmqb7XNhOEOUItx4ZF+Mjg2Pl0fiEQ/6RgVVBRNViBNyHQzQqF4mOLr0jB8qFk0qUM/4qxK/SYDEFhA4qqIFTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C5zaH9tVSFSJJJd2i1X69gQcT37mhJK0JxZpGvALx5k=;
 b=lHZz5qktgWTWNMc+ajAK6vZqDLnc/aGJ8vvk2vRjuN1XvlxQuV6c0tblGdBaj85S6PyvBUKDQnf/JfxcvX9SYNvUKGWWMa9s3BX1FqRniRN8oK8jRZZ60axgm5Hci1fgxXPmlMEA19tyFGGqXlMi3cj+sxG3Xa0n9Q7Rry1vrQHzuO90lxieUDYPR+PvMm4AunewfOFX7yroEFlMMtdDgC7F+9LKVfLar341CvQbYSl4/q6T3LvWnRdmZ/HIVy3boAYlTfHV4tJEHSvm2XJX1pQn5d5LUrRq1dhlrdM/PbBNfTlrJNKo8O0WZXt2DQD02JrtY8vc/CPOboDR1H1XDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C5zaH9tVSFSJJJd2i1X69gQcT37mhJK0JxZpGvALx5k=;
 b=Pp1zRPcEmx7M9eqjK4mDiEpkwXEyJGjFfQVPUVCcDvEjPC7uoJS1hoAex+vdBslHt53/TwIwymRJnw9J1+qGz2BNbXQmDJnd/cXxEvvBn5LXQ1jGAz+K3i9jKAglUO+GhAaN1lMrdWqdOkXAIiBGEz6x0OTdAOIIDaFat94M1gpNixtl8+ty1YDE3Ojp0MCxkwNmXC4Us3g/2KZGDF9VW1vJw+8RgM1wxCYsmEZV/U8YImcr2euz4Ct7jx4epmzVyMnyyCOUdT8EpOjutLM+n/5+Gf+h/JWKxn2Wr6hWlc9JT0QcXPHP932ExxYBQChtVpUl/ex86pXhvQMyWUqkfw==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by DU0PR10MB5994.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:3b2::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:40:23 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0709.004; Wed, 2 Dec 2026
 14:40:23 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "linux-mm@kvack.org" <linux-mm@kvack.org>, "david@kernel.org"
	<david@kernel.org>
CC: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"vbabka@kernel.org" <vbabka@kernel.org>, "liam@infradead.org"
	<liam@infradead.org>, "mhocko@suse.com" <mhocko@suse.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, "rppt@kernel.org"
	<rppt@kernel.org>
Subject: Re: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
Thread-Topic: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
Thread-Index: AQHdglbsLK3MCQ9egEq6THa/pdRjz7dJsLWAgAAHiACAAANcAIAAD/+A
Date: Wed, 2 Dec 2026 14:40:23 +0000
Message-ID: <e71d7f218084f3db77881856740a7b2186ed0520.camel@siemens.com>
References: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
	 <0e2371df-698f-4086-8f02-ffaaa339899e@kernel.org>
	 <cf73ae1059446e9e5f605ed9f3688adcbf56f630.camel@siemens.com>
	 <3c87431d-04b6-4079-8e68-b3dc726a1d72@kernel.org>
In-Reply-To: <3c87431d-04b6-4079-8e68-b3dc726a1d72@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|DU0PR10MB5994:EE_
x-ms-office365-filtering-correlation-id: f01abac6-bad6-418b-5ad0-08df5082329c
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|10070799003|366016|23010399003|1800799024|55112099003|38070700021|10067099003|56012099006|11063799006|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261102130727099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 FeUI0vt/tJl6Bb05tm3Mlh7rar59b8DwUaJdPvz9VXgsw6fzZsvp/t+qxNX3pC0n7Gr7iyu/6864n9NTHk8lepXOci4YqOsPpM+AW38VSbdiwe1/hWuZWQFf5GFm9ULpAoPEAELvMN1HnVavWIYgUgNpM1sJJO00psuA1CCRsS0ittv2APTMQfMUBVO+Rn8ZH5xLNJ5sDsfXKGxqVsBv0Z1byPZB9wkgGdR5D1mqd/zrxiS4tS4G4XgKXJfXTSIOcBrBjG1EYyRAXDLf8lQAxvumHD0di+ECFJkv0Mm5r0tIBrhNJYSh2Rr5qrm9YdeSi4M/8i0FG/Vk0eopqEPoNkNEc1XrdUV1KE79JlV1WwHCplVT2KowaV895V5yxpnTrFp7LHQ4YmgMiRjkdOFzh7KsXNGV3S1zrC9kjVq6/LlPJFNHU5c+cl77L2dKyTqtvrYXkLTEbeeesC1350/JRGy6bA1BHSi5r2L4Cllg9dcpM2mDYAJkDBfkJiyGpXAZRpnuh4CttzfpfQ2Xl+bYWYhiuTww5PvsECGWQcdTncnIWQnOy/nILoch4RsgiIT3R7n2dka61wOfXtbUYKlC83Cwwa9Un2F+p+WHLXuVwY2N9l756T/GRcI02dCJVDdSAfM3+cQT9MTzDDtkxGKcGrlAYenR1MDnxyA3VqqUBqA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(10070799003)(366016)(23010399003)(1800799024)(55112099003)(38070700021)(10067099003)(56012099006)(11063799006)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102130727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?ZEkwaGt5R2RzMm5pd0dSUzQ2NFlRNXlaelNzT2gvZVdwTEQvVmFrdkI5QzJW?=
 =?utf-8?B?ZjFvTEk3REczMkl3YW11dm45a0NYL2QrM3g4RlB2bmR3THRjNjNEN1BSTWo1?=
 =?utf-8?B?cnVTQW1POTQrRG93WDZRK2pFRzhBUFdDa0NvaWFibDRuenlYdmVVajI0eXR0?=
 =?utf-8?B?ZzZ3U3JQRE5VVUlFUHhqdjNGeUl4cWlDT2VhcjJuZmpwbW9vNWZMZ1VMK3U0?=
 =?utf-8?B?M0pMOEt2aHV3di9wYms4QzVvWVpRM056VUM4ekg0M0ZvNGJGcmQ2aXlyMVJT?=
 =?utf-8?B?VWNaR3lQKzJNdVVjRXJ6ZVRiSVQ3S3RhUzFSdFhVV3J3a2FxZGU5d0wyNE8z?=
 =?utf-8?B?K0lvREJRYWZuNUJxcEZrTnJ1MEthcVZzenBQdHMxcXpCRkVtaU9jUWJQYmVP?=
 =?utf-8?B?b1JBU1ZReUhlb2t0VkNMVHA4aEU5cHlRT1NLMVdHVWVqUFY4QTVnSHM0SjMw?=
 =?utf-8?B?SkVSL2tnZXlRK1A5MzI0Yk9QRkdyNkI3QkF4U25uZzl0eERVcDNtRHVlZ3RH?=
 =?utf-8?B?VmhGNndFUW5NWjB1amZDcHJjQWpoREpmNS9yb1Fvd1V2MFV1L3k3ZmpodTRL?=
 =?utf-8?B?cktTU3JWdE1weGdaU1UvLzJNSTR1VDY2MVdFU1RTalJHSzRWUk1mb3p0VnU5?=
 =?utf-8?B?R3p4eHBJc1EvTEtvL1dLL1JiaG10bU10akF1VnUveG5EaWhlcW4yZGtyL3Ur?=
 =?utf-8?B?dmUzTjU4QlQvc3Q4d3cxRzNqQ3RCS0NxUjNRU0M3d1FXSTI2NmtYTUcwTExB?=
 =?utf-8?B?b1IrbjRKS25DM0wrUnhsNWNmUUVEVmN2TzMrcHlEYXpBMUpMZ1kzNWJ4bnRm?=
 =?utf-8?B?dGJhWlFxNHlpY0wyMC8vNEc3Q2VzR2dRd081MmMwREhwNlNiU0U4enJVUFFO?=
 =?utf-8?B?YkROWXNyQ09zMENFT0ZmWUx5S2tmeWk5cGdvWjhSZUpUanphQlpYUzJHcHRs?=
 =?utf-8?B?QTFTV1o2MHMrT0g2bWMzZDI3aXBXWlNsQlR4a0ttK2RvUE5BTUZiQjBLUklM?=
 =?utf-8?B?TXp2Qi9JOGxrWDFMbzQxdzJHNnBzY3R2VWI2cHNoVlNiMXVFQzZKdllkUEZI?=
 =?utf-8?B?MSs1a2s2QkI1Nzl5SjJGZk5IU0luWWN0QVJ4dGlXQVhiM0x6eWJXRGxiN3hn?=
 =?utf-8?B?Z0FLQytjWElQU05hcVBKcENEVldRWXJqdlZEOThFbUU2WUV6RTY4NXpyTWlR?=
 =?utf-8?B?N0Y2MGdIcWQySit6NzFnL2lPa1BzUVlwcHIyR1pYVCtKeDNqakRzVWRpUkl2?=
 =?utf-8?B?OWptZzBLbW9xbHVxZHBxYVRudEdKc2VuNWFTSWhiV2hkMS9TaXZYR2poR0F4?=
 =?utf-8?B?NUdiNjhKYis1YVFEL0RYL1JTUzAzbXZXT3IvVC83ZFJaM2JtZko4S2I2V3Vt?=
 =?utf-8?B?eUdJdW9iN1dXd3U2ckUwN1B1TE13US90T3Fibkw2SytOYkxBZDhHMnVvSnR2?=
 =?utf-8?B?QUlGN3lFeTBEMENuWmk4RnptSEtWV1NJSHQ0dTRTeE42S0JZNEk4SlZMd0s3?=
 =?utf-8?B?emdDRkZlZEovZkx1SjcvemFYV3NxY0lTQWdPRWVFYlUrQ1lIUFpVejRXaXk5?=
 =?utf-8?B?b01KdHRDRFJ1ak5vRVRqK1pyZnJkaGVvZ01UUWl0eHYrVjAvcitpN0VYeFhD?=
 =?utf-8?B?VTJITXIyNVI4THpDMUttYk5TSTRaVElmZWIydGpBaWdvd1BNNitPazNZM0tm?=
 =?utf-8?B?Y2pGc3hNdS84ZlBtekhuc2h4NEZBZ0dzazJpbnNZT3N6UHdCR2N4cUFoRW9o?=
 =?utf-8?B?UmNBQSt5Zkx0V3VEODNRS2t2ZG8vTzF6NjRCS0dZV1dnQ1VUM2NxUjBpbk5k?=
 =?utf-8?B?U3N4c3loVDlpSzFvSGZraFFPTmdQRW12czlYemkwVzQveFQvY0JUaG5vRTcy?=
 =?utf-8?B?TjBkZFUzT3lpME1xMEZyWTVmaGZvY2ZWN1lvOENncUovMjVSK3B5THhPNTNm?=
 =?utf-8?B?WlJWaHJsOU9nZWxpQy9SYm93MG1UbUtOSHU1QUt5RzA5dkRtcHk0UTdpUTQy?=
 =?utf-8?B?RTR6amhyRkZxK2xwMWJoWkhNSHEwWUJKdTc5dkNLL2Q2ZGlsVExEYzNoTjZv?=
 =?utf-8?B?MW1SVFdJVHFxL2NDdGpaWGtqWEV6cnhVak4xS2NYZmFWd2pmaEVodU4vSHRl?=
 =?utf-8?B?a1BIa0ZQampFTHB6M25ZY2VHcDRadWhROXo1bnUwbVM4YWNZTmJ6VG0vd3o0?=
 =?utf-8?B?VWliV3pEejU0dkRnWGVaQnJPbzJIUnpqZnk4S1RoU0V0TzY3Qjk1REZZWWpU?=
 =?utf-8?B?eHFzdUpzTW12SWVpUGtWYmVTQmh2WFlIZVhnUHFzNUZKdmVhOVh6UkZLdmlq?=
 =?utf-8?B?RWtHbFFYTk9WbjdMRnlRU2toK3ZPY3ZVanNjeDdjZzRSdVJqMDdSN3BjU3h5?=
 =?utf-8?Q?bhkooDCh12fe04zWlt/dSuw9DP54704K1mcPvLuWocpub?=
x-ms-exchange-antispam-messagedata-1:
 IHGoyaJF+l21m1lwg5Tiq9f920YXU8+ABJsseHTKVzDaL77mL0QF9fKu
Content-Type: text/plain; charset="utf-8"
Content-ID: <05BAD1D32970BC4880BCE79FA869C792@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f01abac6-bad6-418b-5ad0-08df5082329c
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 14:40:23.4708
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SBpOFu/0pKkoU3oRB0EUmyhXOoWEd3ehBNlK1PQ4a4n7hBU42oIZLjQDelHnxZQh/ltMp6LvmpQzCi3YyScj0DCyWsKPxQQ0cEmIH2FYg3Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB5994

SGkgRGF2aWQsDQoNCk9uIFdlZCwgMjAyNi0xMi0wMiBhdCAxNDoyMiArMDEwMCwgRGF2aWQgSGls
ZGVuYnJhbmQgKEFybSkgd3JvdGU6DQo+ID4gPiA+IFdpdGhvdXQgQ09ORklHX01NVV9OT1RJRklF
UiwgbW11X25vdGlmaWVyX3JhbmdlX2luaXQoKSBhbmQNCj4gPiA+ID4gbW11X25vdGlmaWVyX3Jh
bmdlX2luaXRfb3duZXIoKSBhcmUgbWFjcm9zIHdoaWNoIGRpc2NhcmQgYWxsIGFyZ3VtZW50cw0K
PiA+ID4gPiBleGNlcHQgcmFuZ2UsIHN0YXJ0IGFuZCBlbmQuIEEgbG9jYWwgdmFyaWFibGUgd2hp
Y2ggaXMgb25seSBwYXNzZWQgdG8NCj4gPiA+ID4gdGhlbSBpcyB0aGVyZWZvcmUgcmVwb3J0ZWQg
YXMgdW51c2VkLCBidXQgb25seSBpbiAhQ09ORklHX01NVV9OT1RJRklFUg0KPiA+ID4gPiBidWls
ZHMuDQo+ID4gPiA+IA0KPiA+ID4gPiBDYWxsZXJzIG11c3Qgbm90IGNhcmUgd2hldGhlciB0aGVz
ZSBhcmUgbWFjcm9zLiBUdXJuIHRoZW0gaW50byBzdGF0aWMNCj4gPiA+ID4gaW5saW5lIGZ1bmN0
aW9ucyB3aXRoIHRoZSBzYW1lIHByb3RvdHlwZXMgYXMgaW4gdGhlIENPTkZJR19NTVVfTk9USUZJ
RVI9eQ0KPiA+ID4gPiBjYXNlLCBzbyB0aGF0IGFsbCBhcmd1bWVudHMgYXJlIGNvbnN1bWVkIGFu
ZCB0eXBlLWNoZWNrZWQuIE5vIGNoYW5nZSBpbg0KPiA+ID4gPiBnZW5lcmF0ZWQgY29kZS4NCj4g
PiA+ID4gDQo+ID4gPiA+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnICMgNi4xLngNCj4gPiA+
IA0KPiA+ID4gU3RhYmxlIHdpdGhvdXQgRml4ZXM/IElzIHRoaXMgYSA2LjEueC1vbmx5IGZpeD8N
Cj4gPiA+IA0KPiA+ID4gV2UgdXN1YWxseSBpbmRpY2F0ZSB0aGF0IGluIHRoZSBbUEFUQ0hdIHRh
ZyBhbmQgZGVzY3JpYmUgaXQgcHJvcGVybHkgaW4gdGhlDQo+ID4gPiBwYXRjaCBkZXNjcmlwdGlv
bi4NCj4gPiANCj4gPiB5ZXMsIHRoaXMgaXMgYSBiaXQgdHJpY2t5IHNpdHVhdGlvbiBhbmQgSSB3
ZW50IGEgbG9uZ2VyIHdheSB0bw0KPiA+IGRlc2NyaWJlIGl0LCBidXQgeW91J3ZlIHRyaW1tZWQg
aXQgaW4geW91ciByZXBseSA7LSkNCj4gDQo+IFdoaWNoIGlzIHdoeSBpdCBzaG91bGQgcHJvcGVy
bHkgYmUgZGVzY3JpYmVkIGFib3ZlIHRoZSAiLS0tIiA6KQ0KPiANCj4gQmVjYXVzZSB0aGF0J3Mg
d2hhdCB3b3VsZCBnZXQgbWVyZ2VkIGFuZCB3aGF0IHdpbGwgaGF2ZSB0byBiZSBzZWxmLWRlc2Ny
aWJpbmcuDQo+IA0KPiBTdGFibGUgd2l0aG91dCBGaXhlcyB1c3VhbGx5IGRvZXNuJ3QgbWFrZSBz
ZW5zZSwgZXNwZWNpYWxseSB3aGVuIG5vdCBldmVuDQo+IG1lbnRpb25pbmcgdGhlIHByb2JsZW1h
dGljIGNvbW1pdCBpbiB0aGUgZGVzY3JpcHRpb24uDQo+IA0KPiA+IA0KPiA+ID4gT24gNi4xLnks
IHRoZSBiYWNrcG9ydCBvZiBjb21taXQgOTJkYWE4NjUyZjg4ICgibW0vaHVnZXRsYjogZml4IG1y
ZW1hcA0KPiA+ID4gZGVhZGxvY2sgd2hlbiBQTUQgc2hhcmluZyBpcyBwb3NzaWJsZSIpIGxlZnQg
c3VjaCBhIHZhcmlhYmxlIGluDQo+ID4gPiBfX3VubWFwX2h1Z2VwYWdlX3JhbmdlKCksIGJyZWFr
aW5nIC1XZXJyb3IgYnVpbGRzLiBNYWlubGluZSBhbmQgbmV3ZXINCj4gPiA+IHN0YWJsZSB0cmVl
cyBhcmUgbm90IGFmZmVjdGVkLg0KPiA+ID4gDQo+ID4gPiBCdWlsZCBmYWlsdXJlIG9uIHY2LjEu
MTkzIHdpdGggQ09ORklHX01NVV9OT1RJRklFUj1uOg0KPiA+ID4gDQo+ID4gPiAgIG1tL2h1Z2V0
bGIuYzogSW4gZnVuY3Rpb24gJ19fdW5tYXBfaHVnZXBhZ2VfcmFuZ2UnOg0KPiA+ID4gICBtbS9o
dWdldGxiLmM6NTUwOToyNzogZXJyb3I6IHVudXNlZCB2YXJpYWJsZSAnbW0nIFstV2Vycm9yPXVu
dXNlZC12YXJpYWJsZV0NCj4gPiA+ICAgICAgICAgIHN0cnVjdCBtbV9zdHJ1Y3QgKm1tID0gdm1h
LT52bV9tbTsNCj4gPiA+ICAgICAgICAgICAgICAgICAgICAgICAgICAgIF5+DQo+ID4gPiANCj4g
PiA+IDYuMS55IHN0aWxsIGhhcyB0aGUgdm1hIGFyZ3VtZW50IHJlbW92ZWQgYnkgY29tbWl0IDdk
NGE4YmUwYzRiMg0KPiA+ID4gKCJtbS9tbXVfbm90aWZpZXI6IHJlbW92ZSB1bnVzZWQgbW11X25v
dGlmaWVyX3JhbmdlX3VwZGF0ZV90b19yZWFkX29ubHkNCj4gPiA+IGV4cG9ydCIpLCBzbyB0aGlz
IHdpbGwgbmVlZCBhbiBhZGFwdGVkIGJhY2twb3J0Lg0KPiA+IA0KPiA+IFNvIHdpdGggbmV4dC0y
MDI2MTIwMSBJIGNhbm5vdCByZXByb2R1Y2UgYW55IGJ1aWxkIHByb2JsZW1zIGJlY2F1c2UNCj4g
PiB1cHN0cmVhbSA5MmRhYTg2NTJmODggaXMgZGlmZmVyZW50IGZyb20gdjYuMS54IDAyZTkzMjk4
MTM1OS4NCj4gDQo+IE9rYXksIHNvIHN0YWJsZS1vbmx5IHByb2JsZW0uDQoNCkZvciBub3csIGFj
Y2lkZW50YWxseS4uLg0KDQo+ID4gTm93IGl0IHByb2JhYmx5IGRvZXNuJ3QgbWFrZSBzZW5zZSB0
byBhZGRyZXNzIHRoaXMgaXNzdWUgYXMgLXN0YWJsZQ0KPiA+IHBhdGNoIG9ubHksIGJlY2F1c2Ug
dGhlc2UgbWFjcm9zIHdvdWxkIHByb2JhYmx5IGNhdXNlIGlzc3VlcyBhZ2Fpbg0KPiA+IGFuZCBh
Z2FpbiB1bnRpbCBjb252ZXJ0ZWQsIHRoYXQncyB3aHkgIm1hc3RlciIgY29tbWl0LiANCj4gDQo+
IElmIG5vIGJ1aWxkIGluIG1haW5saW5lIGlzIGJyb2tlbiwgd2h5IHNob3VsZCB3ZSBjYXJlIGFu
ZCB3aHkgd291bGQgaXQgImNhdXNlDQo+IGlzc3VlcyBhZ2FpbiI/DQoNCkJlY2F1c2UgYSBtYWNy
byBkaXNndWlzZWQgYXMgYSBmdW5jdGlvbiBpZ25vcmVzIG1vc3Qgb2YgaXRzIGFyZ3VtZW50cw0K
YW5kIGNhdXNlcyB3YXJuaW5ncyBhdCBwZXJmZWN0bHkgdmFsaWQgY2FsbC1zaXRlcyBhbmQgZXZl
biB3b3JzZSwgbm90DQp3aGVuIG9yaWdpbmFsIGRldmVsb3BlcnMgYnVpbGQgd2l0aCBDT05GSUdf
TU1VX05PVElGSUVSLCBidXQgYWZ0ZXINCnRoZSBjb2RlIGhhcyBiZWVuIG1lcmdlZCBhbmQgYmVp
bmcgYnVpbHQgZWxzZXdoZXJlIHdpdGhvdXQNCkNPTkZJR19NTVVfTk9USUZJRVI/DQoNCj4gPiBB
bmQgLXN0YWJsZQ0KPiA+IG1haW50YWluZXJzIHByb2JhYmx5IHdhbnQgaXQsIHVubGVzcyB0aGV5
IGRvIG5vdCBjYXJlIGFib3V0ICItV2Vycm9yIg0KPiA+IHJlZ3Jlc3Npb24uDQo+ID4gDQo+ID4g
QnV0IEkgd2FzIGhlc2l0YW50IG9uIGFkZGluZyBGaXhlczogdG8gIm1hc3RlciIgY29tbWl0IGJl
Y2F1c2U6DQo+ID4gLSA5MmRhYTg2NTJmODggZG9lc24ndCBjYXVzZSBhbnkgcHJvYmxlbXMNCj4g
PiAtIDAyZTkzMjk4MTM1OSBpcyBub3QgYSByb290IGNhdXNlLCBidXQgb25seSBhIHRyaWdnZXIg
YW5kIGl0J3Mgbm90IHBhcnQgb2YNCj4gPiAgICJtYXN0ZXIiDQo+ID4gDQo+ID4gSWYgdGhlcmUg
YXJlIHN0aWxsIGJldHRlciB3YXlzIHRvIHN1Ym1pdCB0aGUgcGF0Y2gsIEkndmUgbm8gcHJvYmxl
bXMNCj4gPiB0byByZS1zcGluLg0KPiBMZXQncyBhc2sgR3JlZzogR3JlZywgaG93IHRvIGZpeCBz
dGFibGUtb25seSBjb21waWxlIHByb2JsZW1zIHRoYXQgYXBwZWFyIHdpdGgNCj4gIi1XZXJyb3Ii
ID8NCg0KLS0gDQpBbGV4YW5kZXIgU3ZlcmRsaW4NClNpZW1lbnMgQUcNCnd3dy5zaWVtZW5zLmNv
bQ0K
