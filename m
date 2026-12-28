Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479075;
	b=2Da/C+HD29dP5LFK/X0P0CuMMUO0XqaVqTxQR8TaH51W10pkJS7O24N+KOZFWL4IHTw1
	 /8KT3y8x9tT+GuFZ1qvuupRlleRZkiWrWV0WWC+aGl9baidDdZE5vGcGY0intmgoR8S/K
	 SnQ9fB5MAuM5B4ZjLW/eczNrhXJYOezoPTJaBGAGda4WwXJk4203ZSVdXH4OCbJ53xKB2
	 I9Ax4dyvLhvofBEIFb5RRt4ALs6o+/giSuCktXMNaiLULkSwJQD6buVCRbqQvth/vSqWc
	 gj+/n1ArMWilqfBtPykZp+f/v8h1WAx0/B73KZjElVnH8XgKgKJl3+VETiPVRK89Hyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479075;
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
	bh=e1YnhvsSxSOXxBs/A9ydwoujDCkB5cshz/kDrRPLzs8=;
	b=QbWV0kvqvOtWpu8Q9sQJPOIfx0lBBItiQa3yyNxsb5f1gvV5689bPcu9hgrjGXAoVCkz
	 VlmSX7mcHT0SgNI7NzfvlLjxw56s1db6mLLJvlPMko4eKkDMbf6RvVyTdPM+aE4kkbct8
	 ynK7pzMiCfDXUIyakTTFlZBRNCpKsFt4nB2Q5Q0UIRVkZNGcajx+VIKmxCelIoGyoJJij
	 AUOy0tbxOJiRIZeVgyH8pNroye6pRjZ3m0Zx2t3HqVj+DPxUonz6bvQsyOfETScOxKslO
	 nPbfGaO28qFl6OclQn8iBsMuqKiSR5wRnRS3TGJT6gE0QIzaUS3qjq6aS9VNTxW5vRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=MKhafKfo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.35
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011035.outbound.protection.outlook.com [52.103.43.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC70606A31F;
	Mon, 28 Dec 2026 17:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC70606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=MKhafKfo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GRhK9HqPLE9di3kOd9gV6u2y9hOCMdOG36YBF6tXjA/iiFtVjjSRsWHUd4PBFwOxWz/sHI9Q0D7LIwSfEN67cRH/V1F0Dc0g/0B76PPeeuEHwc68JSv3FzYuYu0hvPc76EsoGnccEeOM5RjnPA70bNaWfiAsInkPXMBi5HItU3aLQs0wCJwiU8k2VOWVJregSWZapZlY6sqfB625XxYlZg9tzXAaPLaAFQjLD8lSU9CNr2YZt5XDMpYV7u5r5DX7F+oLwWm4NVQCPjbjIG9YaNGk8KUYuEP88JRRoi5BCiQZySd13yP3Nt4e7b1niNfproyXFHU5yw5duQVtjPH2NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e1YnhvsSxSOXxBs/A9ydwoujDCkB5cshz/kDrRPLzs8=;
 b=xPuuulmx0IG5HXvrn9KAUux6vxZkpqtp5ECGqormeNyQa86iOalcO8AQOfv+jiQQQh1HHQBeygogY9L3C3bOVoA97kLXcnFqhOILTDDZAdTKe9W0PTaUBBj9AZw3FHgB2hA8r2WWTRDWTHwDPfVcRGP3W0qjqeEnIF0MfJ7WrSaMTn5KzINT4gaR1KpeCZHBKa2ty6E3I/M5lSti8NLMwNsN4ZYDi86ZcQt+9bz4uNdyZ0ML5gGlhTNuR4Aw45YMw5TC+snJOa3kuWxtOckwMJv0oqvRft2GvQG6aiy2MrSkJs4Bk7ux+Mr3NhswWDL8VNe1T/65rhU0YsLnEl269A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e1YnhvsSxSOXxBs/A9ydwoujDCkB5cshz/kDrRPLzs8=;
 b=MKhafKfoPk8U2AgGVBC1q/MLHBzWV1r/9UrzxePa+gxX+Lxnl+mHohB8W+i/sOvWfJ/YtJ0Ea+j78NLzoHgS1n5i1gtWI7XMGRDDJ062ODL3FBB4PxKGDFm8qDKyKgssahtaZc2v3+ETVUDtQDDfXajGrWH1ILXDyRnNVWnxvTOdF5QEYQT7btoYpcthR2gS+Huhb6yLFoG7WE0SwZ5b5SBoEsg5A0ZBMUQixo3L2lmCfK/xnu4T1lkAhXhATtV7YQiL8zKniv3W0ujw/N6wAiuxXsapa3c+GrsUxd1K1WteF1O9C3F9F6iGt8+BrCh/kXXek2vDid3znxqMcW3kFw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TYRPR01MB12973.jpnprd01.prod.outlook.com
 (2603:1096:405:1cb::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 17:31:11 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 17:31:11 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "xuwencong2003@foxmail.com" <xuwencong2003@foxmail.com>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>
CC: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Neill Kapron
	<nkapron@google.com>, Haoli Zhang <26031212468@stu.xidian.edu.cn>
Subject: Re: [PATCH] usb: gadget: configfs: protect cdev.configs with gi->lock
Thread-Topic: [PATCH] usb: gadget: configfs: protect cdev.configs with
 gi->lock
Thread-Index: AQHdlvE6PjahC6R+8UmFMcKIDU83Ug==
Date: Mon, 28 Dec 2026 17:31:10 +0000
Message-ID: <20261228173106.72183-1-tkdkei@outlook.jp>
References: <tencent_BA2A4918ED55FFB056326109EB005BAFB10A@qq.com>
In-Reply-To: <tencent_BA2A4918ED55FFB056326109EB005BAFB10A@qq.com>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TYRPR01MB12973:EE_
x-ms-office365-filtering-correlation-id: b2c45f84-32b9-4cda-e192-08df65085d4a
x-microsoft-antispam:
 BCL:0;ARA:14566002|25010399006|4140399003|55001999006|15080799012|261223233016899003|24021099003|25031999004|51005399006|38102599003|31061999003|8062599012|8060799015|19110799012|440099028|4302099013|3412199025|26104999009|10035399007|102099032|1602099012|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?akxhS1RSaDI5d1BmZ2U0Y05ScjZGWTVsZC9iTGVmM1JZb2xOaWJBbWttK3Zm?=
 =?utf-8?B?VnR1M1M3Zm1acW9DK0EwRmsrZU1jMlRRckE4bXNJbHYwRlhValV6bjVnM3Qw?=
 =?utf-8?B?Z2p6T0xoMXdZaWorMXdPL2RhZHBsaTNDYTF5UXlPL0wwZHk1ZDVWSmU2N3Qx?=
 =?utf-8?B?czZ2dldNUzltUjdFMmprYnYzSDNpc2pTVG1oUkpobXJlMTQrd0FaSk5kSVlZ?=
 =?utf-8?B?cDExTVQxTGZ3RTQvZVdLb1g2V3VPQnpoVVhzUTBGZVpsM3BlTkViazFJbzl2?=
 =?utf-8?B?eUlKdnd3ZEJHUFF2QVlnZnBEU3kxeUZ0N1ZUdFVKSnc4ZDBLckFoblRTa092?=
 =?utf-8?B?cWxodjBsbzNJRGdJTWErWW1sckFlbk9IY0pNT1V3aVhVSHMvb01VdklGaWpm?=
 =?utf-8?B?cDlrYWtaN0NZUE0vTFZwUDVjOEFETUZmcUVjTmVQbWFvTmd5Y1c1eVJFTFFM?=
 =?utf-8?B?V0szdWNJaHZmalluZG5YTi9NMXRhSVN1S1U4N1JEZFVOYThFL3E3OWcxNE5F?=
 =?utf-8?B?bXF2MDROL3hGODVMb1ZaMDhoUGFRZFVHZ1VaV280cm56NWhmMG1mRm4vS2pk?=
 =?utf-8?B?eXRwWTBXWURwVWJJVStES3VsZTVyOUVZWG5Cc3dxRjgrbm4yMnY3SXVQU2lu?=
 =?utf-8?B?NjVLWU11UXJORDkrS09VYnVidklFdytKRDdTcWdxRlBSMUJISW92QnlTL0Jz?=
 =?utf-8?B?NkNQYUZrQ09sZWRJTWJwL3VzUm9QUXpibEF1cUVzZ2lqN3d2bkdaNFVNTU5k?=
 =?utf-8?B?b0t4bVVJa3RVVFdPNmRNOGNiem9HWHp1dGNiS0s2VUdpbFFaQ1B1M3lObXJW?=
 =?utf-8?B?WVpMTU0wZkxqRjZUWHg4cFlOeS8vWDFJOVY2Um5tMmhSLzA1ZElYVHdDZ2xq?=
 =?utf-8?B?Zm1kb2xCYkFWbzlxQ2NIeWIzbUJqRTJPQVR6ZGsxTjExVkNGaGttd0ZXRzcz?=
 =?utf-8?B?Ym9hRkxsN0pqc1JqaGpmTEdFKzBYZ05EUTV4dkdtUHlXVnBPaWN4ZWlHOENQ?=
 =?utf-8?B?ak5jS0JycVc4TmRRUGN4U3Q3b0g3eVdFcjQwYnV3WFdQTG11ZGlxNE5mQ3k0?=
 =?utf-8?B?bURHUHlpd2UvSXk1WFFxSGw4VmN1QmgwYzFueTRyRzdWTk8wNHdjZ2ZiRDRR?=
 =?utf-8?B?MmcvNFhkSVB0cXlSTjVPamtoL0RWQnYyWEhMNmZoMEx6Y0hFRE4wUHNrQlRR?=
 =?utf-8?B?UlJLUmtxT2JNYUl1aDlYazZYdEhTU3Iva3R3TzVMOUJBWHpJbVlDeWRFbmM1?=
 =?utf-8?B?WkplYzNZaWpaQ3BYanJwcFJ3RnRoNFdKM0d3U3JiNURYTE1KNnd2ZEpveHp0?=
 =?utf-8?B?VmhENGtZNmpIbHJ6NEE4N1ZHWUV5aEdpTkNRc2d1THlWUEZIYzFWK3YvN25T?=
 =?utf-8?B?N2Nxdm5iUUJkMkFFN1JOLzZKTW1sSFdJSml6R0xGbVliUy9qR0YxTmM3dTFS?=
 =?utf-8?B?QTdlVEtIbUExUUZqVDZ2WXNNWU56V0xNaXV1T3R3PT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VnNDZUIwK21NclI2YjVUOHowL01MLytBTWRVbk9wTDdhcGppODk1dEEyVS9j?=
 =?utf-8?B?ZHp0NEpoZC94SCtIa2kxMDFUOHQwQzZIaTlpdWl1SHUwV0dpZnRKWUhJckEx?=
 =?utf-8?B?NXE3ZmR3S3F3ODlvOGJodDhIUnVYUFRMbEhSek5Lb25EYXJwQWkvTDVqRmhV?=
 =?utf-8?B?Y0xTV0tPVmhlS01hRmlCUTYvdW1sSnk2QlU3cm1BVTRaUmVIV2x3SThmcXFK?=
 =?utf-8?B?dHpGaUoyNGRaMmgvZTRYZmpaZVRvd1BzYURJdzBuK3VscXhyVVFGSGtVcFBz?=
 =?utf-8?B?QTdHQ3ZPa09RY1RFZFJvNVNQSkdqeU1MSFRrZXc1clphTjh5aXlSQ0tFc1Nm?=
 =?utf-8?B?UTY3SVBZSmlLMmR3UjYxY0RsSVU2QWFBTVBTY0Mwem0wWWUwb2NDaysvMW9k?=
 =?utf-8?B?YmUraXJ5RW1jTWplcnpnaEtEMnlBY2U1d1JoWU8zRG9DTmdPT21ZdDdmZW1G?=
 =?utf-8?B?TWwxOVJHMjB6NjJ2ait4cTFFUjlWR05IUm9LOWZ0K0xYVEZjeHgzSGpxeWhE?=
 =?utf-8?B?eDVLMXdRa1Y4TnI0NnhzNy9aVTBYem9za3d5R2JMUVdMNk4vY0lETy82c0g0?=
 =?utf-8?B?L3hTbTUwYVRWNWkvV0drZmdLcW15ekNwRWNrdnQ2VmhTZ2hwUHhxVHg3QjBl?=
 =?utf-8?B?bWdTS0ZKRTlaV2sxc09VeTdvV1NQZEF4SUpBVGlFUWQremh0eGRtOU1IUE1L?=
 =?utf-8?B?eGpMZ0RmWkh0SWFlblQ3UU5NUFl5YU95em4wQWdlSi9GRFdCYWpQSGhyM0dt?=
 =?utf-8?B?eFFBMlNwK3ZDUFhHdjVsOXI5SEM2WXh3dHl0YVl4TFdrU2U5am53VVVGRzgx?=
 =?utf-8?B?UzYvR0NDejZiR2lXeFJ6V2xFc09iQkNHU2NXK2RZblo2VGdSZGIxWVh3QnVB?=
 =?utf-8?B?V1RuZDZMUVBhRVJJQjdKZElGSEdBYmc4MU9TcnpoYkxjVFVhTmNYa3VuUjFM?=
 =?utf-8?B?cnJXT0JmRmZrMlFBdDFVbEl2NGkraDJ3THJqcTNsSURDdkF1OVFiQWdENG9w?=
 =?utf-8?B?ZEJ0RzdycG5BbkdxZVRyMDB4c0s4UFBHaXB4ckUrN1BLZmM0YzVnTnN0SjN5?=
 =?utf-8?B?aEUwaFJSdUFTLzBHRFJxajFsYkJHa2JtVldySVdIU05EY2xLQm1OYlNKdXRG?=
 =?utf-8?B?d2IyZndxMVd2ZGNYb3IwVXJWTlhrdERXdnRoQkk5VkhROXNuZjljeS9kQStF?=
 =?utf-8?B?OHVSTUl6L1NZT1ZzdlcxbkZ6amZSaUdUZlJPM29UUk15NWJhVEhjVktGUHFP?=
 =?utf-8?B?cEdEVk5mZmlvSUtuY1hMbVo1SXhrR3U5MXVlNjdmSzFnV1R2Tk9PaW1JZXR1?=
 =?utf-8?B?cUNyNDBmZXlXd1RwTTlrZHZrbXBEU1FHOENnWVBDdEFQSXlMTzR6SWFUbjdR?=
 =?utf-8?B?UmdLZ1prZjRzdnhKa1c0L1dWL0ZOc1lUdDBxdWQ5d3ZpdWY0c0NYdnBGYzAr?=
 =?utf-8?B?Q212Z2RrQlhvNlZYTVNZcWpmTDUxaldIQjR0SDE4aGlQeDhCM0R6WFpyTE4x?=
 =?utf-8?B?cjNwNFVFeGs4TG1IUnBkTEc2cEFPWC9QcWtzQmxaRTZCSjE0eEZaRkRCZXJ6?=
 =?utf-8?B?a2xiQ3V3WHF0S3lHWFVCVVlFVHYwdDdaWk56aVU3bGhEMXp3dkUrSE5RWG1O?=
 =?utf-8?B?M2FjNXVrMWVGaisxdk5DMG0xM203eWV0THNPRVRYS2FoVVhaUFh5VThDV1RG?=
 =?utf-8?B?YmpEYXJKLzlQUmIwc0FZL3U5Y2lzSEZNZUZQd2xsNDVYS3c4cVgxRnA5eGtG?=
 =?utf-8?B?QXZpVUJXVkw3Q2ZYc3M1c3ppUFd5Wms5VUQ5VjdMV3l0cE1ZWUJoRnBHQ05Y?=
 =?utf-8?Q?/nTIoLAdaUELfSmnyYtUO0ViMH8KFwRiTK9Jo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <37BDBBD6515578439A3E71C00A6766C5@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: b2c45f84-32b9-4cda-e192-08df65085d4a
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 17:31:10.8653
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB12973

SGkgV2VuY29uZywKCk9uIE1vbiwgRGVjIDI4LCAyMDI2IGF0IDA1OjAwOjE0UE0gKzA4MDAsIFdl
bmNvbmcgWHUgd3JvdGU6Cj4gQEAgLTc2Myw2ICs3NjksMTUgQEAgc3RhdGljIHZvaWQgY29uZmln
X2Rlc2NfZHJvcCgKPiBbLi4uXQo+ICsJbXV0ZXhfbG9jaygmZ2ktPmxvY2spOwo+ICsJaWYgKGdp
LT5jb21wb3NpdGUuZ2FkZ2V0X2RyaXZlci51ZGNfbmFtZSkKPiArCQl1bnJlZ2lzdGVyX2dhZGdl
dChnaSk7Cj4gKwlsaXN0X2RlbCgmY2ZnLT5jLmxpc3QpOwoKVGhpcyBvdmVybGFwcyB3aXRoIEhh
b2xpJ3MgdjQgMS8yOgpodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMjE2MTM1ODA1LjQ3
OTgxOS0yLTI2MDMxMjEyNDY4QHN0dS54aWRpYW4uZWR1LmNuCgpDb3VsZCB5b3UgYW5kIEhhb2xp
IGNvb3JkaW5hdGUgdGhlIHR3byBwYXRjaGVzPwoKVGhhbmtzLApLZWlzdWtlCg==
