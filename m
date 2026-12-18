Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587849;
	b=lloBEpavcJw0//cMZHzSbtkYu+jBuZA0AaZI7ch7nvaCcrc+jS9XrUxByUmalW4FJfDY
	 zWDsAPP/3VgTWDvJXr/vVx8PctB23ouMhVV483ZPSuLnWc9D6+2P++ggiYu/9Vms9KeW/
	 GEsU1jYonEwcmv91uvvJZiQpVL4AGCndVrZC+WW6UeLZMiUx2ad0MbAQ4gC4o9CX7kL2a
	 r4++R4Up/enD3nu3GlC2NjNrGIJISH81+AtDqRzMQN+MhokHdr1N7J3A2QmlG/OW9T2ux
	 Lt9twYxJi7CcmoVwV6EtH+cedtKYRDzLxOwosXd+zWoSv3s2ES7d91cuSI/kz0FDgnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587849;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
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
	bh=3yRFPFL3AL8yMNgQbNBNVf/5OL3rEirxcw6tPRMtGf0=;
	b=NmxOZbysnCJWmnxToz9qQekUwW8Vx/huburIBczbnGUI8mAsPv05XEvlbVkd/09Pyd2O
	 O3khCDmjyZi60p2v7s30EtoJpAUId0ro2thvTQJ6aaGZKvM7R9jXpwGWXBqn4tKOqdTuo
	 SlqULjyPEbURdPkr9gunVMMCYgFjo677ufp7h6X4MbJECy9OQP3SWWiUd8++IAaJASeMO
	 5RMsZeB02dod3gfm/zTrORedVq/GBiCweyWafv38DxRG/f6g8b2FfsiIGo/X5U6wKkGEa
	 Xj9k/Uke6n8SB4sttK+H1bIElCLdQlK/e18A+/Gg1UwRnM9YLC0QpKXbpuwEFQzhAaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=WVOfLuDI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.3
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010003.outbound.protection.outlook.com [52.103.43.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2A1606A338;
	Fri, 18 Dec 2026 09:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2A1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=WVOfLuDI
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VDeNfkvGrkOFxNW1pBBfxaoYmqMxsqdrQcHkZ1+FY4CUHJLyC7a8e+9DmY46KAC/3w3Vm5p5y0Ax/96uRmpvl166v6E6DTyzDssXamS95NsEydAlvr6KfeAtTkQKxvBhWHfC1aNMA0NcQCK5lRD5Z6I2aJ0du9Z21DbEQq2McuZ2A8puNhR/n8wsiUXRDzB+9KVuW8G9tb5e0VXxJHTz2hi+ybH5mWcV32boZ6X7NxI8u41qTRdyUdJjJSrgDR7Usr/58c1YjFGpJHBzyMTPO1gO80xG/ZwMVXLVBCNilWqTQjojfK9Dr5pcUu/mBinzPFXFNNKqnRC1ntj0QKTvng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3yRFPFL3AL8yMNgQbNBNVf/5OL3rEirxcw6tPRMtGf0=;
 b=SXqCNxwKQ/9FqUg9XlWmfWhgLFeCcywpb0lua2hnahIciOmGNJhDXQA7sT3fZQe3FT2RsG5apl+gE9qWfS3VI3hQ3TXzQ3LL8r7qBT9v3lxNRT0rcBi3Gc2bG123ccx7aQ9ono+Kgw5387EfTtB3qOW5aI+LyMx5epySuPrnaXs8iPx34XepAIdLVqDABKxMJ9Su2SEzhiM5mnxqSC6Psf6z7epLd90aYXwffYN2s14k+fbQZ051wrFQZKUj1R7nx+5ROI2oo0Tcb9+qUIFlHkI7JJSnPRaH5Gs4Lt2cmaSzgjAE51JtkBiM5VDsQcF3tH/JNYEcZDSyMuCSrtofWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3yRFPFL3AL8yMNgQbNBNVf/5OL3rEirxcw6tPRMtGf0=;
 b=WVOfLuDIhVofNaVBXzVdFT1sX0rbKfRMR2fhIxHAwiOxYtog7faQSk/sw9iPtWGdQP92g/38ijlVmxzMrMO5N6m0ItzILEjSPwE7KvmSsOu6t27fGTPbWa2BALSLMUhVsJ7H4mqUSnt+06NYJ/x5VcRhXEQ1WiaKhI2dtFn74MZ+ebRMCQyg7zi+TfzyO0+10i98jQEhiZlPDhLUa4Fo3EH3tuQtYxnhImU58Uqr2lFraeS0GUb7V2ed9Qzpc1AegjzPqmJINbBI/I6yNLHjx7NptFLIU1JWJGtaeMhbhEABf2zrrYoAPMb2Rp+XH5eQNYCz1DEW35TCFlZc23IQbw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OSCPR01MB16425.jpnprd01.prod.outlook.com
 (2603:1096:604:348::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 09:57:18 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 09:57:17 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
CC: Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Neill Kapron
	<nkapron@google.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, Dan Scally <dan.scally@ideasonboard.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Thread-Topic: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Thread-Index: AQHdjC+vklkG4xRckU6ua1JyCzVITw==
Date: Fri, 18 Dec 2026 09:57:17 +0000
Message-ID: <20261218095712.78585-1-tkdkei@outlook.jp>
References: <20261215010028.65069-1-tkdkei@outlook.jp>
 <2026121724-brought-edginess-0104@gregkh>
 <20261218034002.33549-1-tkdkei@outlook.jp>
 <2026121845-scoured-education-da15@gregkh>
In-Reply-To: <2026121845-scoured-education-da15@gregkh>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OSCPR01MB16425:EE_
x-ms-office365-filtering-correlation-id: e538e9c6-ec2e-4c9f-5324-08df5ced4cfe
x-microsoft-antispam:
 BCL:0;ARA:14566002|25031999004|15080799012|51005399006|24021099003|25010399006|8062599012|38102599003|31061999003|8060799015|19110799012|55001999006|3412199025|440099028|26104999009|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?dUE3TU5wMGd5aVhWWkVtZU0zeHhwS3haaDVvcEtRU1JZdWxMSkNibXNFZmNi?=
 =?utf-8?B?VGxhM3BKYVhicDNJdEtYYzRWWmJ6ckVzRC9oekt6Rm16S3lCS1lHcGlwQWNN?=
 =?utf-8?B?czg5b201NEdrY29LQkdrVDlrbVV5cERPdEVqaFRqUUE5OFlYR3RYUkluWE5a?=
 =?utf-8?B?aHltNGJtM1dkbVh3Rm5sUnR1NitydlhFckpQSEQ4MW5EdUs4MkpQZ3ZsdHly?=
 =?utf-8?B?OXNVeXVocTJGYVVGc3Bsai9lMnlTemw1bWJzUm0rVVh0ZHdXcWliUmpjSGlM?=
 =?utf-8?B?dWtmbjlVYnpLVkZ3YTVvVjh1L2V4NzBYcmFHaEZicEpXeDBCbmFFYnEyaHRi?=
 =?utf-8?B?M0hDTUpTOTk4SjAwekxCdjJSSGFUR1VCRlFLMGI3NCs4eWgwTzFLdUJCTHpT?=
 =?utf-8?B?MmNuQlZMUGJaQ3JkbkNWWlVsRTlUT1p1SVFnOVFiaWlQbm02UFcrRUxyaDlT?=
 =?utf-8?B?VmVMSTc3cVI5QmxSQ0puaDJ2TjR4d2VUVzdYU3c1aE4vaWFwMlBtV0FZVnRE?=
 =?utf-8?B?MnFyQ0RwZGRKQ3hNSWNGbkVMQzdvM2Q2aTY0MEJLUVdCWDBuQ1NFTHF0Y1RC?=
 =?utf-8?B?STduL0JiYVgwcFlpUWxsQTBuNlE3YmFHcGNqWHFGT2JFcEt5SGQwMzFmZ0lZ?=
 =?utf-8?B?UFVzYWZvZDllVG1qMlJvT2ttS0ZaWm41aVJPSXBkLzhndy9GajhVTUFIaXdL?=
 =?utf-8?B?dnBDWFVndEhqWTlvN0FBL3FGNkZQMTQxWlQzL3JULzVXa2JQczNDbHZQTjE2?=
 =?utf-8?B?NmRnTDBaT1o0dlU3cVlCeDJ1S1NhN0pKbTBPT3ZnajJQcHJXYjRIaVR4eHVo?=
 =?utf-8?B?YlNYYm00dGtMSEdueTJIWDFBMkdFNHdFRjFRMno3NkQ2dzdpNlI1d1hUUnhm?=
 =?utf-8?B?VFppdWx0a2tKWlRSQjRJY05iZHNEZGVNRi9mVnpCR2tocXdQZXFtVThnQVJL?=
 =?utf-8?B?M0VSQlVHdEhvRCtRKzBFYWlSa0cyVkpnU0JaVlJRRE9XZVY0N01ibnk3ZHNM?=
 =?utf-8?B?bzF1N0NOQ0djdVVoYm9DeEwxUytpWlB0YWhFR3NCZytwR3ZMSHRZTWxXYjBU?=
 =?utf-8?B?d0R0Yzh5U2ZUeFJhdGJjenRNa3BxMllIWmR0NmwzWGZxN1pVc0tjUC8ycXZ2?=
 =?utf-8?B?WWY2Z3NncUd1NGh0NWllUEFJOGx3b3luN1B1ckVPNERuL2Rudm1UZFFhMkcr?=
 =?utf-8?B?ZTZqTjdLNzNrNGlKMEhwZlg1dVVCZlE2UDQzcHFJK1Qxb0FLd0R4UmpxZW5j?=
 =?utf-8?B?bFpUU0tTS3JnbXlZR2swUmc3Y2hxS2NiYUxXMTdSK3lteFdQOVlJbmpDem1x?=
 =?utf-8?B?V3lreUFOSDlQSzBnSVJPckRlQzQ1RmhGMXBhUURwTm9uVk8rYkRYQWF4NStE?=
 =?utf-8?Q?yq6PvkowtfcAWtpGT0q2otkbHy62OOMY=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c2NQbUlENml3WDVxcnlJT0F3Q0JMK05oY0JFeXBvK1hqUTBIZmI2elNqSjdu?=
 =?utf-8?B?Z0xXbkN4cUd5U2VQNk5FaVVkY0toRlA4eFVlTUZPdjVnY3U4T0txdU90Y0h0?=
 =?utf-8?B?VGVuQ295a2FjVnJZSjM1OEIrdXJQWThFVFhrS3NWUUZ2dlU0bDliY05qYUs4?=
 =?utf-8?B?cVYrcHYzQlJHZWlCa25VakgwYzM5cCtLVC9PczFDaEJZcEp6eDhIZmZURTF3?=
 =?utf-8?B?WlliaGNja3NMeXgzK21KRUxtTFpicjVJNFJZeTZFN2ttVDRJQlBib3dOSFhm?=
 =?utf-8?B?SWxoNkZQQldKZzZjOWxhekxpUG5kSXc1eldzdnhUaVZXbjF1QmU4dlVtemha?=
 =?utf-8?B?WUpZb3RQUUNwQ3BweGh6QmJDSXQwZFE4OHdSclhESEdpbWUvMGhnZG10ZnpJ?=
 =?utf-8?B?SW5yWjVtclFJQ3NkNFdEY2FmWm1Fa2syR0F1UlFyc29sakVYVjZic1hpa3VK?=
 =?utf-8?B?cVhLWHlCOGNNRFFjUUFpNjYzOHBCV0dIVXArcGQ5UnFZVGYvZnJ2ejFJKzN1?=
 =?utf-8?B?b3pYaEtLejV4TFFHT2w2aHNuUHRDaEl1Qm8xRXlYTkFqRTFNZE5xQmM2aWF6?=
 =?utf-8?B?ZDg2bm15b0tyZktpMk1CdXlBcmdnczRKWlRDSkUvRFJTY3hjSXZac0YzeHlH?=
 =?utf-8?B?Q1B3MGpqMVJMZW1lWEVuZG45N0ZXN2JoOE1mcUR2WmFkc2pJTkM3aGpnSVJw?=
 =?utf-8?B?OEFVUlMxMEpWWDgwMHM2OUh5ZHl4QlBsRUtiZjM4WDJxeVlvSmc5U3FZRUZL?=
 =?utf-8?B?WTZLZ2k3dCtnQ29zd3kyY05TenE1N0k4MHpPY2FYUjdVd29oS2VwTFgxZ252?=
 =?utf-8?B?dlR3KzNLUlhwb1FMVjhRNUVOMG5uYlQybVk0MXZNdEVnTVlwYmY3VFhDZFps?=
 =?utf-8?B?SG5Cb29JYkhhUExkaG0yc0J2NHVjRjlLYjltdmZpMWh1U3VYY2JCazFlUW5H?=
 =?utf-8?B?SjI0RjBIcVBLeFBDSVlUOFQxY1pwYmFPMEpPQ0E3R1RCT2ROQUNYNWNJaGFY?=
 =?utf-8?B?UEc5NGF4WllNTVZJYTl3blBZbERuRHZqZ2k2b0J1cGtQZTdlaFN3ekF5VEpD?=
 =?utf-8?B?N2tqV1A1U1dSTnR0WlJBRzhVejFZOFV0V2FLdzNhanNKMzR5dnBHY1FWRnlh?=
 =?utf-8?B?UnNTMjJINjNaY1dsaGVPcFgwcUhMOXQ2aTZyNzNxN0tqRFVscGNGd01QVnFH?=
 =?utf-8?B?dU5nWmNyaWZhZFNSODVpRXZaMWthUUl1V3ovazd4U25McmtLVzV0dWV6WWk0?=
 =?utf-8?B?d3REei9ycVplVXJ2dS9QUEhLVWgyelFZRWFDSlh4bEMyYzNkLzE2ZG5qS3JH?=
 =?utf-8?B?c1RhQlFmcmk0azllbnhLYWVtZkdHQ2tGVkxRS013ZGkybFJjZnpIdkorMmo1?=
 =?utf-8?B?WUUyWGxrQWxia1FzK0VlYWhiRDY3ZHJDS0x6MEFrT2YvdkhLNHNKUzRFVHJn?=
 =?utf-8?B?bHpDNy8zK29NdE5NOGgvSFV2UDdsdmhRRXBzRnpzWDBQUUNxSjhSVTBjcU5X?=
 =?utf-8?B?a25DbTJHcytocnVjbkF3OVNoMXJzcDBIVXg5cysyQkdKZnJwUENqN1AxUDVM?=
 =?utf-8?B?ZFhIeGRQcFM1cjFOeTlOaVNhUk1ZcjIrY1R1ZnBleDdzTnhVWlpWTzlyay9h?=
 =?utf-8?B?bmQ0VUJnNTEwclYrb0huc1NyRDNzdFpHLzdXSUpKelk3aXM1eHM3QmdmK3FB?=
 =?utf-8?B?YjdJU3BwNkFXaVVsQks3clBYa1N0Z2llMyt3aGJTVlhGWVVUU0RDMHdMK0Zh?=
 =?utf-8?B?em4xaFpQb3U1TlR0OEVKRTFOVG9Yd0UwNDNiQkpFeGRUc1ZCYzZ1SFVZdnVO?=
 =?utf-8?Q?MCzh9MwT4dRVNVID4BDs7D0zek0IKLNglySFQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <85165C132B88AE42939313ACDE5BDBD0@jpnprd01.prod.outlook.com>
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
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: e538e9c6-ec2e-4c9f-5324-08df5ced4cfe
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 09:57:17.8497
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB16425

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMDg6Mzg6NDhBTSArMDEwMCwgR3JlZyBLcm9haC1IYXJ0
bWFuIHdyb3RlOgo+IE9uIEZyaSwgRGVjIDE4LCAyMDI2IGF0IDAzOjQwOjA1QU0gKzAwMDAsIEtl
aXN1a2UgVHN1a3VkYSB3cm90ZToKPiA+IEl0IGFmZmVjdHMgYW55IFVWQyBnYWRnZXQgYXBwbGlj
YXRpb24gYnVpbHQgZm9yIGEgMzItYml0IHVzZXJsYW5kCj4gPiBydW5uaW5nIG9uIGEgNjQtYml0
IGtlcm5lbC4gMzItYml0IFJhc3BiZXJyeSBQaSBPUyBvbiBCQ00yNzExIGRldmljZXMsCj4gPiBp
bmNsdWRpbmcgdGhlIENNNCwgdXNlcyB0aGF0IGNvbWJpbmF0aW9uLiBGcm9tIGtlcm5lbCA2LjE4
LCBSYXNwYmVycnkKPiA+IFBpIG5vIGxvbmdlciBzdXBwb3J0cyAzMi1iaXQga2VybmVsIGJ1aWxk
cyBmb3IgdGhvc2UgZGV2aWNlcyBbMV0uCj4gPiBBIDIwMTkgY29tbWl0IGluIEFuZHJvaWQncyBR
dWFsY29tbSBrZXJuZWwgdHJlZSBkZXNjcmliZXMgdGhlIHNhbWUKPiA+IHV2Y19nYWRnZXQgZmFp
bHVyZSBhbmQgZml4ZXMgaXQgaW4gdGhlIFY0TDIgY29tcGF0IGxheWVyIFsyXS4KPgo+IEJ1dCB0
aGF0IGNoYW5nZSBpcyBsb25nIGdvbmUgZnJvbSBBbmRyb2lkIHN1cHBvcnRlZCBrZXJuZWxzLCBy
aWdodD8KClllcy4gSSBjaGVja2VkIEFuZHJvaWQncyBzdXBwb3J0ZWQgY29tbW9uLWtlcm5lbCBi
cmFuY2hlcy4gTm9uZSBoYXMKdGhhdCBjaGFuZ2Ugb3IgYSBVVkMgZ2FkZ2V0IGNvbXBhdCBoYW5k
bGVyLiBJIG1lbnRpb25lZCB0aGUgMjAxOQpRdWFsY29tbSBjaGFuZ2UgYmVjYXVzZSBpdCBkZXNj
cmliZWQgdGhlIHNhbWUgZmFpbHVyZS4KCj4gQWdhaW4sIHdoeSBub3QganVzdCB1c2UgNjRiaXQg
dXNlcnNwYWNlIG9uIHRoZXNlIHN5c3RlbXMsIHdoYXQgcHJldmVudHMKPiB0aGF0PwoKTm90aGlu
ZyBwcmV2ZW50cyB0aGF0LiBUaGUgMzItYml0IFJhc3BiZXJyeSBQaSBPUyBkaXN0cmlidXRpb24g
b24KQkNNMjcxMSBhbHJlYWR5IHVzZXMgYSA2NC1iaXQga2VybmVsLiBBIFVWQyBnYWRnZXQgYXBw
bGljYXRpb24gYnVpbHQKZm9yIGl0cyAzMi1iaXQgdXNlcmxhbmQgcmVhY2hlcyB0aGUgY29tcGF0
IHBhdGggdG9kYXkuIE9uIGEgUmFzcGJlcnJ5ClBpIENvbXB1dGUgTW9kdWxlIDQgd2l0aCB0aGUg
dW5tb2RpZmllZCBkcml2ZXIsIFNFTkRfUkVTUE9OU0UgcmV0dXJuZWQKRU5PVFRZIGFuZCB0aGUg
aG9zdCBjb3VsZCBub3QgaW5pdGlhbGl6ZSB0aGUgY2FtZXJhLiBXaXRoIHRoZSBwYXRjaCwKdGhl
IHNhbWUgMzItYml0IGJpbmFyeSBhbnN3ZXJlZCB0aGUgaG9zdCBhbmQgc3RyZWFtZWQuIEEgNjQt
Yml0IGJ1aWxkCndvcmtzIGFyb3VuZCB0aGUgZmFpbHVyZSBmb3IgdGhhdCBhcHBsaWNhdGlvbiwg
YnV0IHRoZSBpb2N0bCByZW1haW5zCmJyb2tlbiBmb3IgMzItYml0IGFwcGxpY2F0aW9ucy4KCkJl
Zm9yZSA2LjE4LCB0aG9zZSBib2FyZHMgY291bGQgYWxzbyBib290IGEgMzItYml0IGtlcm5lbC4g
QSBzeXN0ZW0KdXNpbmcgdGhhdCBvcHRpb24gd291bGQgcmVhY2ggdGhlIHNhbWUgZmFpbHVyZSBp
ZiBpdCB1cGRhdGVkIHRvIGEKc3VwcG9ydGVkIDYuMTgga2VybmVsIHdoaWxlIGtlZXBpbmcgaXRz
IDMyLWJpdCB1c2VybGFuZC4gSSBkbyBub3Qga25vdwpvZiBhIHByb2R1Y3Rpb24gYXBwbGljYXRp
b24gYWZmZWN0ZWQgYnkgdGhpczsgbXkgZXZpZGVuY2UgaXMgdGhlCjMyLWJpdCB0ZXN0IHByb2dy
YW0uIFRoZSByZXF1ZXN0IHN0cnVjdHVyZSBoYXMgdGhlIHNhbWUgbGF5b3V0IGluCmJvdGggQUJJ
cywgc28gbm8gY29udmVyc2lvbiBpcyBuZWVkZWQuCgpUaGFua3MsCktlaXN1a2UK
