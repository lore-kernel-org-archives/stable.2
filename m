Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195761;
	b=E1ervI6rAO+LCXm1oL3WSb4Rwfuzrog7NyawJ73PHEhd5rXTUBxA47yDLOmGAcxFr/Xd
	 h+FEemiZh8SaxhJ+WiaRpOl2Q3ATHc9aYWqA0lg19EApiDvA/djW4xSX8qMKZYeV+Ya4v
	 B7ZaWpYvRnNIP/c+xTtErPz7/nC5httOC2qM3AVQdcURoP+r5366ZObonOcFmTCxhQ+xl
	 UobFvIc/pQki0E/ArGlFI8Kst/yt4o4B/6RGOnIm6GP0dqhwF+WBpXsLS4P7RnGHXuUvr
	 a0fVvvjSe1GUUW4EriukmTCt0GNKH2GoUaYlJwzDiKK7T1Z74S8Pko/4TzpBm/1WU+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195761;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cU8y8CHUB5cV1RN2+5g2ieZM011d8u66BJSEiSkxt7U=;
	b=WrPQtwNRJ2UhFbyAIfFjTRLtiJLcmINloxGS1ex/DL509meCaqv1ZxFH47uOcD/HTqzi
	 iRuz3+/kjLU5KFjZhSUUDJO53dQaXmru8D0JCMrSjk8NebrwBHe6GOE5anzXuE2l3XX5r
	 CK89X/2DzzHkgH0lV8leSGmqSp8SMdwRzVcWKzNdhJSYzrP9aEaSlo6TPcIYeCfSVyx6B
	 a8/5GTLVSU0V2eVsiFMTE3qT5+61FtijwjptEdw6kJfZ/1OthrogZM4wqZdYlYyr0ux09
	 0aah6j8lh8W+nEg/r8jrwDdJjz13CUJE7DstFbue2IHwEfm39MmArdBbzWr5YsQVRsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=m1COY4Xi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.20
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010020.outbound.protection.outlook.com [52.103.66.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3AA606A323;
	Wed,  2 Dec 2026 07:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3AA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=m1COY4Xi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RUGOFcmzY46fGP0V+JfG8m6Re5Iq+EtYFv46xqJYtPN+Pg4zNkNm7ATTJx+hqz7JCE2MyYDjEAhqOq4Cx2gZ1LDvMUuiUWR34xhs8rPFjZUn4Vs+P1dDB44QBAJTi3y+aU8dUpqyIS2yADeJdEKYtogTGADYHGsPvTxeQUkxDuVrU+c03enZpNKcocdZVKY51oK6hftna+19PxdAWBe5LXS0/miv4eXjV69qDwJ6ZcU3E26Zp+yvoYveB7nIRdlQOsM4YZ+pzMuH1XwHfndk7qWuOVarNyzPvYQvDhs5jR77phOKXX55C5DURIaRo9xq/2isJPjaZbuBzLMKFKq49w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cU8y8CHUB5cV1RN2+5g2ieZM011d8u66BJSEiSkxt7U=;
 b=ke+m/sdMEgRjwpolq5Jg+tCxA4GCdAKPqpCY5P4jch57RsP+0Gcy+dP6Fg1j5ysThdYXegm2/2SbXQqr63RBi5E4jVVY5NRfFiEe5/jsQ1nW662ClRDRoSllPMKW8Tf8RiMSV2IOc0sNdpD0aqvU00OUnUxHxCr4pOgStIiPSnmoVHyxg9umKDxO/3NfdujAMgAMJL/oxq9CpgaGxFoeO5Q64FdPjYK2pWCPbn/ISZ4XWF7WWYVSJcDsa8/16joJN1VW6RN1/iwuomPjP5sMWAQyC+UGlOkTZ3XIE00LX274djYjw0T0WMKJasiMmISh870y1Ij/zM6A/jjPgVq1+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cU8y8CHUB5cV1RN2+5g2ieZM011d8u66BJSEiSkxt7U=;
 b=m1COY4XiCvo5TItR5MSCfhCv4nhQxzEFQA5l0OB2Qn/DdjPHtbz1TYOXgQulPwulBNhHL5xrLYWxfhoCmu8XSUPUZOcSkvse9ak1fDoBjvm79kAuJ8Wfi5FwZC5ynVzqUCPW0rE71iCO4BSwEFpaBW/knhuz0mShLg+szD/NlmGcT8dKNR44vwfbWDRt8Ld+X5ZlRMV2P/RA6Y4x1Is1ZbBwMgRbqJbrVbgrFwrcMjaK/Yk/ggDrYAdZetaj2k6Pm/1+CDqbfMAa1A9+cWSnHUvO6iTrIBJes2V3BzKuysnP9uy6fhq6EGbyYFj8f+MquLVfpbixi1BJwTfvV9OV4g==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OS7PR01MB11952.jpnprd01.prod.outlook.com
 (2603:1096:604:23f::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:15:55 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 07:15:55 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Xu Yang
	<xu.yang_2@nxp.com>, Michael Grzeschik <mgr@kernel.org>, Frank Li
	<Frank.Li@nxp.com>, Farhad Alemi <farhad.alemi@berkeley.edu>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v2] usb: gadget: uvc: compute isoc payload size at encode time
Thread-Topic: [PATCH v2] usb: gadget: uvc: compute isoc payload size at encode
 time
Thread-Index: AQHdgiz4JmoJ6hHQ+k6Qkv5Akn3l6w==
Date: Wed, 2 Dec 2026 07:15:55 +0000
Message-ID: <20261202071552.5481-1-tkdkei@outlook.jp>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OS7PR01MB11952:EE_
x-ms-office365-filtering-correlation-id: 4b5caa6b-0097-4dc4-9051-08df50441b50
x-microsoft-antispam:
 BCL:0;ARA:14566002|51005399006|25010399006|55001999006|24021099003|19110799012|8060799015|38102599003|8062599012|31061999003|13031999006|41001999006|25031999004|5062599005|15080799012|1602099012|10035399007|40105399003|102099032|4302099013|26104999009|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?utf-8?B?K3JkdzJSbkc4Yyt4N1JXRjhqZjEwVzZhVE84UnpJU09XQ09mZWNDbjYxaHBq?=
 =?utf-8?B?bkNoM0lhclV4TWxRbEt0WWVoYWpoblhFM2tRTjEvQXNielRMYkR4WU5rYXFZ?=
 =?utf-8?B?ZUlxaG04K1UxOU9uZHpUUkVoejdjR01hQVFWc08rVURra0NpNmFSQkZUdU5D?=
 =?utf-8?B?MjlVdmVPMU5ZZmdSbHVkaUxzSFAvVDZUc3Zab1BvV2hCdkdkYXA0Um1LcGNT?=
 =?utf-8?B?MFhqeDVjUnozejdKSitOcXFEbEVuNlk4N0hnZllGR1RCVzdSRGQ3Nzl4d1hX?=
 =?utf-8?B?MkJjeG1MR2xSaEx2NnVXUEVIV2tFK2xKZzk3Z0srWk0veFRvT0FMTytoZFpH?=
 =?utf-8?B?ZkRNUUo2YU9xQndra2dmbWwyK1hQOUhXSHFtRC9WT0JmdVB3KzFqUG1rVDBG?=
 =?utf-8?B?bWxsZ0hCc2w5cFMraStVbVU2eTRCayt3T2RXRUcxTnI2M0dnTFN5YmFnSzhZ?=
 =?utf-8?B?bHdNTC9hT0l6cmNKTVFBenE2eGhGZUFNdU5raHJEZmVuMWZkbmlnWGp4VVpJ?=
 =?utf-8?B?OGloMG96LzYyelN1cjA3ZmlSQUt3VCtIZFpzaWJUVDBIZ1YyRjk2OWxYaDdu?=
 =?utf-8?B?SDdmankwaGo2a285ZlJ4blZGQlpTb2xidTdwWE00MkRFa1B0eVlkKzZMRGZl?=
 =?utf-8?B?bENHRnMyZWRpZVBLcUhxU080ZzJ0SkNhanVJOHdzZGErNFVyZWFxcjZramJG?=
 =?utf-8?B?ZTBoaVg3WTBSSlFXNk0xYjNlS2g4N2RiaHpMaWZjTjJnMUlxekNucXhVOTFG?=
 =?utf-8?B?MjFMRXlTMkYwV1M2bFNMMzVMbkVGMTdwcjdWMFRjczhtM0NrNWVyUURHRXBF?=
 =?utf-8?B?WlZFQVRIcEhRSG9YWEJkR2NnKzA3QjR6bjY2ZlgxRHJacW9Md3RWamZaVEI5?=
 =?utf-8?B?Mm55NjRiYjA3bjNnUDVFaG9IZVd6OXBJNUZrNmNOSEozQVF4bjAvNUVkbmxm?=
 =?utf-8?B?WWdpZUhPemVUcjZWZFU5OFRhaTRDVHRjQzM0TzZ4aWswbGo3NHlqQnZqbFhO?=
 =?utf-8?B?Mk9QZFBvTEViT0RuVHRING8ydFVsRDlSSWdiWXdCMmpvVHJ3b0g0Rkt6RGJX?=
 =?utf-8?B?S1Bvc0NXaUhjbWRJL25ON3I1cDQ0UVI5WXFyZU9JbytxY2dIaGFNdUlaVHkw?=
 =?utf-8?B?aUNNMDhsNlNIWGJOVGdVbFFPcjF3TjBkanAzMmNEMUVzdlU4UmlLeG1OT3M0?=
 =?utf-8?B?N01qRmQ1enVMbCtNWlRoUkM4R2R2TC9HOURjL24yNEZwN1FRaGFNVjhMOEpP?=
 =?utf-8?B?WmV0aTczdmNQb3QrZ1c0WFg0Q01KUDM4ZWVGMzRxZ0dvTU82MWZDb0RUZ3lo?=
 =?utf-8?B?Y1ZyK1lneXJNN1lTSmJsVllPOVhhbmpocUhSRGlrU3BvQitrdTRaKzJ6VjZa?=
 =?utf-8?B?dmgxWEk5T3ViS21MdzZBY2JRTWVuOGtzSXY1RDhYRXRBQTFFQ1M2MjZ5dHN6?=
 =?utf-8?B?VFBsdzRwUStHbjBWMTk2TFVudWxyNGw4OHZsUnlqMUdLYWc1Skt3cFRicDdT?=
 =?utf-8?B?aVdPZ1NGRnRNcDA2RGFDNzVqYXBKNGdNSlU3RUJKbDJGZms1T0htQmlPdWJG?=
 =?utf-8?Q?X1aCbyXH5aXRffIkDxIqlBz7A=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aEZ2dlB5U2Mra3BEazBNMmszbHVCb20zMGRINC85bGVxNEM5QmNKd0pQT3NU?=
 =?utf-8?B?YUV6aWVyVkFUaS82REx5ZURUVmJkVk5JcFlCQTVkWVJEUkVRNVh5TXNoZ2sz?=
 =?utf-8?B?ZThONXhQV0EySU9BQnpDTDJTbHg3RjFkS2t3SHllZGpmcmZvd2taai9yTko2?=
 =?utf-8?B?cmhtT2JNeW5OWm96MitiYmd5ejFsTnJGeEVGbEhjNTVXYlBkK3J0a3lhbGky?=
 =?utf-8?B?MUFSSVNJbGZCazE0RjduM1VTQXE5L0RsVzFkVS9nSTlYd3k1KzdERmtJTFFs?=
 =?utf-8?B?K0hER2txQ3VQQVd3eHJmMm8zY1kvck9GR2wxK1Rjc2FlSHFiVEMrbE1aM3R5?=
 =?utf-8?B?RUZ6b3NVdDI4RU05ak0wcVNwdTZNQkJFdWY3VDdCc0diZk0xbWtkVlF3WXBC?=
 =?utf-8?B?UWZTcUdneWNlSnRlTGNidm5DaGlPbE40V2NMTFhWRlo4eURqSGZpM2doWWJ4?=
 =?utf-8?B?TDcvMGJEZTRreTFuWURqbTJkM2YrbUp2S3BjVGh2MGtiZHdDZTZVSGtlWTEr?=
 =?utf-8?B?cVFPdXg0dzZORFVyRGtSa1ZjRUdaTGQxZWREUHZqKzlRTU9kUSswQlRNZU96?=
 =?utf-8?B?bHpjT2ljMVBJckh5Q1lWNmljNndieVFCT2tpN0kxSEVNNDQ4eWZ1NmVIdlRz?=
 =?utf-8?B?Ulh2RFdRSEhNTFJ4VHNiUitsNFl3M3I4NWk1T2VQc3FFQm5ORjZXWHJ0cFcz?=
 =?utf-8?B?SklSN0tjVitycnRzR3hoOHNCbkFOUSsycE9HUWhtM2JEVjAvREVQd0tuWEVY?=
 =?utf-8?B?VE9pV3pzMU9IUlQ3eFZ0MDM5K2toQmZ3ekRiVG04cVJISW5hbk5UeHFJcDVt?=
 =?utf-8?B?V1RKV091ejYwaVpMZGMvckd3dnRVU0ZVYUI5eUUya3FkOHgzNXpJUDVVbnhq?=
 =?utf-8?B?SU0zVERsUlQ1MzZmbnBOdG1VbldiRTFYOWlJRGl3ZDc2SXlPSzhCejJxczl1?=
 =?utf-8?B?WE96Sysza20wNWdoSkN1d3ZJSVJVaEFvak1xQXcyMHhLMTdHOE9EYVVpWCtu?=
 =?utf-8?B?dFA0U3gxNmQrNEhXcnhNQ0p6STNZRERsSlJyQk5Sa0lHVWZaNUl2TFJ1YXRT?=
 =?utf-8?B?NElqVllvMUxtZTl5eFNYdXFWWno4dFRMZXI0ZEVGeGhwWi9DN2NZRUNpa2Ra?=
 =?utf-8?B?bWVCWUp6emZXSTM3bEw4dndyRjE3Q3pIVG1JbzNHS01ON3RoNC9pZi9tRkFh?=
 =?utf-8?B?OTkwNFVtbXdHbFhHN2FMQXhvTWNHNllITkYvRDdTM2lETFA3UVJLQmlKdE5B?=
 =?utf-8?B?QjFZNVdtYVdBTDYrQjMvU0p6eTNEUWdzKzlEVmxGWHdwU0hNNGlSK21KNmVD?=
 =?utf-8?B?UHFQYmtyNzJnNHhYN05qOXVaaWJBcDc1WGZyUUkzc0Qwcng5bkRGUDNod0d3?=
 =?utf-8?B?Rk9ST2lZblVUd3B0VjhBUEpCT3VpNGhFaDcvNFNBUVk5MktNL1BySXNKQnNW?=
 =?utf-8?B?QUZzc3N5V0tIdUhBQ1lveE9qd0JtSSttM0FtcTIwd2lrbTFYTlJtVnlLVXcy?=
 =?utf-8?B?eHkwKzkvWjAyaHRzNklyU1g0eml5T3VBSDRuSXBnQkhseStPM0dMMnFmQWdH?=
 =?utf-8?B?a3FCZVdxK2dGb042OVhmeFg2Yk5acmJqSTFZYmtHcVVNVUkxTXpRR3pNQXNp?=
 =?utf-8?B?bHU3dXJyVmtUSHZZZ3cyN2I5VDRuMVYxVjZSbEVaMnJRZ2dQc0dIUmRXWitx?=
 =?utf-8?B?c3FRWk0vR0RCRVcvVUNzMzZtRHMvM2Q4RzNqOVZ2cDkwMWQxWXVBcG1wOGxr?=
 =?utf-8?B?R0ZlNHJLYWo1UlVZb3JmOXV5QkwzWVE0TlZsaEt4Zi9QRWRvT2JPZG94aXBI?=
 =?utf-8?Q?PIOlELi/Y0sBb/wXLeDbx0o3waS6V0n+foPP0=3D?=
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
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b5caa6b-0097-4dc4-9051-08df50441b50
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 07:15:55.6097
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB11952

dXZjX2J1ZmZlcl9wcmVwYXJlKCkgY2FsY3VsYXRlcyByZXFfcGF5bG9hZF9zaXplIHdoZW4gdXNl
cnNwYWNlIHF1ZXVlcyBhCmJ1ZmZlci4gQmVmb3JlIHRoZSBmaXJzdCBTVFJFQU1PTiwgcmVxc19w
ZXJfZnJhbWUgaXMgemVybywgc28gdGhlIHBheWxvYWQKc2l6ZSBmYWxscyBiYWNrIHRvIG1heF9y
ZXFfc2l6ZS4gQWZ0ZXIgdGhlIGhvc3Qgc2VsZWN0cyBzdHJlYW1pbmcgYWx0IDEsCnRoaXMgZmFs
bGJhY2sgY2FuIGV4Y2VlZCB0aGUgaXNvY2hyb25vdXMgcmVxdWVzdCBzaXplIGxhdGVyIGFsbG9j
YXRlZCBhdApTVFJFQU1PTi4gSWYgUUJVRiBvY2N1cnMgYmVmb3JlIGFsdCAxLCBtYXhfcmVxX3Np
emUgaXMgc3RpbGwgemVybzsgdGhlCmNvcHlpbmcgZW5jb2RlciB0aGVuIHN1YnRyYWN0cyB0aGUg
VVZDIGhlYWRlciBsZW5ndGggZnJvbSBhIHplcm8gcGF5bG9hZApzaXplLiBFaXRoZXIgY2FzZSBj
YW4gbWFrZSBpdCBjb3B5IHBhc3QgdGhlIHJlcXVlc3QgYnVmZmVyLiBBIGJ1ZmZlcgpxdWV1ZWQg
YmVmb3JlIGEgbGF0ZXIgU1RSRUFNT04gY2FuIGFsc28gdXNlIHRoZSBwcmV2aW91cyBzdHJlYW0n
cyByZXF1ZXN0CmxheW91dCBiZWNhdXNlIHJlcXNfcGVyX2ZyYW1lIGFuZCByZXFfc2l6ZSBhcmUg
bm90IHJlc2V0LgoKT24gYSBSYXNwYmVycnkgUGkgQ000LCBhIDMyMHgxODAgWVVZViBzdHJlYW0g
d2l0aCBhIDUxMi1ieXRlIHN0b3JlZApwYXlsb2FkIGFuZCAyMjgtYnl0ZSByZXF1ZXN0cyBwcm9k
dWNlZCBsaXN0X2RlbCBjb3JydXB0aW9uIGFuZCBhbiBPb3BzLgoKQ2FsY3VsYXRlIHRoZSBwYXls
b2FkIHNpemUgaW4gdXZjZ192aWRlb19wdW1wKCkgaW5zdGVhZCwgYWZ0ZXIgdGhlCmN1cnJlbnQg
cmVxdWVzdCBjb3VudCBhbmQgc2l6ZSBoYXZlIGJlZW4gc2V0LCBhbmQgcmVtb3ZlIHRoZSBwcmVw
YXJlLXRpbWUKY2FsY3VsYXRpb24uIEJvdW5kIHRoZSByZXN1bHQgYnkgcmVxX3NpemUuIFJvdW5k
IHVwIHdpdGggYSBxdW90aWVudCBhbmQKcmVtYWluZGVyLCB0aGVuIGNhcCB0aGUgZGF0YSBhbmQg
aGVhZGVyIGxlbmd0aHMgYmVmb3JlIGFkZGluZyB0aGVtIHRvCmF2b2lkIDMyLWJpdCBvdmVyZmxv
dy4KCkZpeGVzOiA5OGFkMDMyOTE1NjAgKCJ1c2I6IGdhZGdldDogdXZjOiBzZXQgcmVxX2xlbmd0
aCBiYXNlZCBvbiBwYXlsb2FkIGJ5IG5yZXFzIGluc3RlYWQgb2YgcmVxX3NpemUiKQpGaXhlczog
MmVkYzFhY2IxYTI1ICgidXNiOiBnYWRnZXQ6IHV2YzogZml4IHJlcV9wYXlsb2FkX3NpemUgY2Fs
Y3VsYXRpb24iKQpSZXBvcnRlZC1ieTogRmFyaGFkIEFsZW1pIDxmYXJoYWQuYWxlbWlAYmVya2Vs
ZXkuZWR1PgpDbG9zZXM6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvQ0ErMG92Q2g1dU9nQjVD
UW01ZXFaRm9XRTExVXFzND10NHlFUy03RTFfb0g2MEh0YUt3QG1haWwuZ21haWwuY29tCkNjOiBz
dGFibGVAdmdlci5rZXJuZWwub3JnClNpZ25lZC1vZmYtYnk6IEtlaXN1a2UgVHN1a3VkYSA8dGtk
a2VpQG91dGxvb2suanA+Ci0tLQp2MjogUmVjb21wdXRlIHRoZSBwYXlsb2FkIHNpemUgaW4gdGhl
IHB1bXAuIFRoZSB2MSBjbGFtcCBjb3VsZCBsZWF2ZSBhCiAgICBwcmUtYWx0LTEgcXVldWVkIGJ1
ZmZlciBhdCB6ZXJvIG9yIHByZXNlcnZlIGEgcHJldmlvdXMgc3RyZWFtJ3MgdmFsdWUuCgp2MTog
aHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTIwMTA3MjY1OS45NDk4Mi0xLXRrZGtlaUBv
dXRsb29rLmpwClJldmlldzogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9zYXNoaWtvLW91dGJv
eC0yNDI3ODNAa2VybmVsLm9yZwoKSGFyZHdhcmUgdmFsaWRhdGlvbjogUmFzcGJlcnJ5IFBpIENN
NCAoZHdjMikgdG8gYSBMaW51eCBVU0IgaG9zdCwgMzIweDE4MApZVVlWLiBBIHRlc3Qtb25seSB1
c2Vyc3BhY2UgcHJvZ3JhbSBxdWV1ZWQgZm91ciBidWZmZXJzIGJlZm9yZSBlbmFibGluZwp0aGUg
VVZDIGZ1bmN0aW9uIGFuZCBzdHJlYW1lZCB0aGUgc2FtZSBidWZmZXJzIGFmdGVyIHRoZSBob3N0
IHNlbGVjdGVkCmFsdCAxLiBUaGUgaG9zdCBjYXB0dXJlZCAxMiBmcmFtZXMgd2l0aG91dCBhIGtl
cm5lbCBmYXVsdC4gVGhlIGZpcnN0CmZyYW1lJ3MgbG93ZXIgcG9ydGlvbiB3YXMgZGlzcGxhY2Vk
OyBmcmFtZXMgMi0xMiB3ZXJlIGludGFjdC4KCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9nYWRn
ZXQvZnVuY3Rpb24vdXZjX3F1ZXVlLmMgYi9kcml2ZXJzL3VzYi9nYWRnZXQvZnVuY3Rpb24vdXZj
X3F1ZXVlLmMKLS0tIGEvZHJpdmVycy91c2IvZ2FkZ2V0L2Z1bmN0aW9uL3V2Y19xdWV1ZS5jCisr
KyBiL2RyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfcXVldWUuYwpAQCAtNjEsNyArNjEs
NiBAQAogc3RhdGljIGludCB1dmNfYnVmZmVyX3ByZXBhcmUoc3RydWN0IHZiMl9idWZmZXIgKnZi
KQogewogCXN0cnVjdCB1dmNfdmlkZW9fcXVldWUgKnF1ZXVlID0gdmIyX2dldF9kcnZfcHJpdih2
Yi0+dmIyX3F1ZXVlKTsKLQlzdHJ1Y3QgdXZjX3ZpZGVvICp2aWRlbyA9IGNvbnRhaW5lcl9vZihx
dWV1ZSwgc3RydWN0IHV2Y192aWRlbywgcXVldWUpOwogCXN0cnVjdCB2YjJfdjRsMl9idWZmZXIg
KnZidWYgPSB0b192YjJfdjRsMl9idWZmZXIodmIpOwogCXN0cnVjdCB1dmNfYnVmZmVyICpidWYg
PSBjb250YWluZXJfb2YodmJ1Ziwgc3RydWN0IHV2Y19idWZmZXIsIGJ1Zik7CiAKQEAgLTg2LDE3
ICs4NSw2IEBACiAJCWJ1Zi0+Ynl0ZXN1c2VkID0gMDsKIAl9IGVsc2UgewogCQlidWYtPmJ5dGVz
dXNlZCA9IHZiMl9nZXRfcGxhbmVfcGF5bG9hZCh2YiwgMCk7Ci0KLQkJaWYgKHZpZGVvLT5yZXFz
X3Blcl9mcmFtZSAhPSAwKQl7Ci0JCQlidWYtPnJlcV9wYXlsb2FkX3NpemUgPQotCQkJCURJVl9S
T1VORF9VUChidWYtPmJ5dGVzdXNlZCArCi0JCQkJCSh2aWRlby0+cmVxc19wZXJfZnJhbWUgKiBV
VkNHX1JFUVVFU1RfSEVBREVSX0xFTiksCi0JCQkJCXZpZGVvLT5yZXFzX3Blcl9mcmFtZSk7Ci0J
CQlpZiAoYnVmLT5yZXFfcGF5bG9hZF9zaXplID4gdmlkZW8tPnJlcV9zaXplKQotCQkJCWJ1Zi0+
cmVxX3BheWxvYWRfc2l6ZSA9IHZpZGVvLT5yZXFfc2l6ZTsKLQkJfSBlbHNlIHsKLQkJCWJ1Zi0+
cmVxX3BheWxvYWRfc2l6ZSA9IHZpZGVvLT5tYXhfcmVxX3NpemU7Ci0JCX0KIAl9CiAKIAlyZXR1
cm4gMDsKZGlmZiAtLWdpdCBhL2RyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfdmlkZW8u
YyBiL2RyaXZlcnMvdXNiL2dhZGdldC9mdW5jdGlvbi91dmNfdmlkZW8uYwotLS0gYS9kcml2ZXJz
L3VzYi9nYWRnZXQvZnVuY3Rpb24vdXZjX3ZpZGVvLmMKKysrIGIvZHJpdmVycy91c2IvZ2FkZ2V0
L2Z1bmN0aW9uL3V2Y192aWRlby5jCkBAIC02NTEsNiArNjUxLDIyIEBACiAJCQlicmVhazsKIAkJ
fQogCisJCWlmICghaXNfYnVsaykgeworCQkJdW5zaWduZWQgaW50IGRhdGFfc2l6ZTsKKworCQkJ
LyoKKwkJCSAqIEEgYnVmZmVyIGNhbiBiZSBxdWV1ZWQgYmVmb3JlIFNUUkVBTU9OLCB3aGVuIHRo
ZSByZXF1ZXN0CisJCQkgKiBsYXlvdXQgaXMgdW5zZXQgb3Igc3RpbGwgcmVmbGVjdHMgYSBwcmV2
aW91cyBzdHJlYW0uCisJCQkgKi8KKwkJCWRhdGFfc2l6ZSA9IGJ1Zi0+Ynl0ZXN1c2VkIC8gdmlk
ZW8tPnJlcXNfcGVyX2ZyYW1lOworCQkJaWYgKGJ1Zi0+Ynl0ZXN1c2VkICUgdmlkZW8tPnJlcXNf
cGVyX2ZyYW1lKQorCQkJCWRhdGFfc2l6ZSsrOworCQkJZGF0YV9zaXplID0gbWluKGRhdGFfc2l6
ZSwgdmlkZW8tPnJlcV9zaXplKTsKKwkJCWJ1Zi0+cmVxX3BheWxvYWRfc2l6ZSA9IGRhdGFfc2l6
ZSArCisJCQkJbWluKHZpZGVvLT5yZXFfc2l6ZSAtIGRhdGFfc2l6ZSwKKwkJCQkgICAgVVZDR19S
RVFVRVNUX0hFQURFUl9MRU4pOworCQl9CisKIAkJdmlkZW8tPmVuY29kZShyZXEsIHZpZGVvLCBi
dWYpOwogCiAJCXNwaW5fdW5sb2NrX2lycXJlc3RvcmUoJnF1ZXVlLT5pcnFsb2NrLCBmbGFncyk7
Cg==
