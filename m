Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798449474;
	b=FRCm6MohVVURWeOQ4vN6xP0Coc3iOyNQWCycZxIIS9X4tq/RdLfuaR+j9YVM6SwUHsXJ
	 GHIj+VTx68IQNslupuEfzwAd+Vne94re/V11dBUfrgPVOX/sB5GsR3BT3uVWAjMqpciCu
	 IPtXVXDBAfacijSkG1rpTI+6054CA8nADlSaY6EE1NrRljD0Qjzuv1GI+bNwNPfitflKi
	 /HLG7LCfqS8yViHSPxYWz/pfJquOfZ4Ksz3VA/SBHIn3lsw5exnuZTNgYsxIFyLKoFd41
	 ioaaXBr5WEHJmZK54nx5AIHwFm25ELPkM5zUkY/yg+9evFROvTjH26q5rHrbTwDPSNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449474;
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
	bh=5qKtJQ6o1Fmb9XA1GjR8Zb2EowaXw49HflhvgTtyOiw=;
	b=HitRuJqIDql9Pqdez3LS8gJW6F853f/E2LkHYpKxrqOHqpav/+PrHw3+Ud9p1eD1vSsp
	 LkPfZtbgbmRU2aGt3Zq5wiq5OaFggcBKp6Zq4hJZbtmdlYXm38DB3hn7eN247fzZA0Q5R
	 vnoZhAi1GPvHDsGpwxV0kZvuP0WZBWfuVdtMqGxedtFocZ+btvHEmVAoJjE1nO1hArhV7
	 w/MRfK+AYxSPaSh0mQoXS56sXEj47k1wpsFaV7+8860s+LkQ/Da7nPqLrEKPLeumHVaxO
	 ZuKVuLB1OMiNHMe/gZejjn0u4R8hqkMQwi3YLAzCkeIo+SQrUYScBPnDTSiXW3T6fRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b="VUA/82y7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.1
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010001.outbound.protection.outlook.com [52.103.66.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4D4606A31F;
	Mon, 28 Dec 2026 09:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C4D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=VUA/82y7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bRyl6IyegPMiBMXMGlcwVjFv+HEBK16RmQ2b+OuqZgZQQBTN7byu/guxhfa6zJIvAOQBRUQjXJBH96AeNfvsyl25Oe/YKcLF4iZE/6hlrDie+zCmupK9RFGYqtAF67VnVOUSSkWCaKfwZCem9DUy8ApXoga5HAD0e3m0v3QnyrNKSSKKkvKQIajVy4v178xbnYSxj40IejTBhxFfUMM1W8obnHsrQDdGKIhhKy71zTkx+ic2IUao32dGKyqksUXBhpbTli6hMqmgEEDmJmoqmSdmX7LFkoQm0JZIFReXEGhVf9eXuDUvuq6sZGjrNTCwbraSZLKtX/mDuRdWIeQAyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5qKtJQ6o1Fmb9XA1GjR8Zb2EowaXw49HflhvgTtyOiw=;
 b=ZusJXtV/Fu1DXMTP19VvCPftKa1Cge/dFwDDyk+0H1WpjxKP0HYMBvtgCVbb6/1e0OXzrLZ1xT1tjEV8yyCjPD5+UfIKr30cMWC4C8eXGkGYOwEE7Rp+9tpQhhtkEhkwLE2E/cRIP+6TP/NABstRefr46wC6ah7U7MnN6PKb69m57wnQcp8I3suVo0+GFhaljbREk/1b3OG3qEFAij9NZV/muOQWnNKXktWZpSdr1+ZA0r/zRfSj4QSMa0yYg50l/Nmyc75quGz9ptdizCfPdhasND6hJYU+aohbZIgCoxZWw5icLizXuTNDKt7N/7b2mVIwdDmLxBZsYXdFOw9VrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5qKtJQ6o1Fmb9XA1GjR8Zb2EowaXw49HflhvgTtyOiw=;
 b=VUA/82y7qs6AASf3WVvjLjbebWuYwqGAm35SpGhqIelUkZQe6cRWN8MPLcNX3D0svDQ5S5b8jW7+12nR6oP2/1xmJykucRZ8mLa6+cqbCHhY8rnZoEygfg20HRKwx5PY5ycR9RPQ9RNSCAzha7bBdKIA4/iS9CrCi1fFxqMS1gBs1lcmm/NDzB3ab0+JPFyfQEz88KnlkZJlPCbM7bAkqTDaBnhiOLU9NoLeW+08Lwlg+cKITmhfmqIFqaPrNUjI9uIjWd0nMZxkNC2+VzRuIfKzib1wfw2ahbwsafkHAdS5QKdZ0pxEYk1qsk4jUONSD6hFKVo/dqdqZ4FfpJDBtw==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by TYKPR01MB731858.jpnprd01.prod.outlook.com
 (2603:1096:403:900::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:17:50 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 09:17:49 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "james@jamessawyer.co.uk" <james@jamessawyer.co.uk>
CC: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: do not make configfs attributes
 world-writable
Thread-Topic: [PATCH] usb: gadget: uvc: do not make configfs attributes
 world-writable
Thread-Index: AQHdlqxPmbfRCcz2hU2w5y2rtkIkFg==
Date: Mon, 28 Dec 2026 09:17:49 +0000
Message-ID: <20261228091743.21909-1-tkdkei@outlook.jp>
References:
 <20261223-usb-uvc-configfs-perm-v1-1-19644ca4a51f@jamessawyer.co.uk>
In-Reply-To:
 <20261223-usb-uvc-configfs-perm-v1-1-19644ca4a51f@jamessawyer.co.uk>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|TYKPR01MB731858:EE_
x-ms-office365-filtering-correlation-id: 99e2bbed-9288-4da4-2088-08df64c371a0
x-microsoft-antispam:
 BCL:0;ARA:14566002|8022599003|261223233016899003|8062599012|31061999003|38102599003|8060799015|19110799012|55001999006|24021099003|15080799012|25031999004|25010399006|3412199025|440099028|26104999009|102099032|3071699003;
x-microsoft-antispam-message-info:
 =?utf-8?B?Q0JxcVJubmMxYm9URDAyaGRGYVV3aExtM0lXdlNvelVXQlhDbEdzZmFpQjM0?=
 =?utf-8?B?eDJXRzBqbXNENXVReHhSeVFQdHRpTHJYbm56UHJ2T2xiZlc0bkQ0SHA1UVNw?=
 =?utf-8?B?MVFldWZYMi9QcTBBZllZODFtU1RWQmVkeXJER1ZIWFZIT21uMHZVczZ1Y24w?=
 =?utf-8?B?amxsL0JaSlZ4RFUzS1hGeHVqY1lKeHdHWGRqTzY3Y3VWREp4WXJ3WU05T0Z3?=
 =?utf-8?B?NHFwbWJnS1ZjL2pBbS9DblNXYi94aVF3U3ZBUkdSeHhsbGdUOExNWC9Hc0cv?=
 =?utf-8?B?blZDVVRQajc5cERpQnhjTFB3bTUvVUpUNDEybmh6ajhJRUU5WEs2M2I5SjZ2?=
 =?utf-8?B?YWxoQ0ZxdWZJb2xNWURYVXQ4YnVGcEtKSncveEJ6K2ZVZTlUSzdoYzZ5ZW9z?=
 =?utf-8?B?UWtsakhwV01jVnIzUTI4U2YwQmZ6SURoN3IyZnFNeG92VmZsNEtQUkhIM25W?=
 =?utf-8?B?QS92R21oa1VlSVFrRVJVUmk5L2N2eUJia281RlgxK3NFRk5ZMEM5RURidXJI?=
 =?utf-8?B?U2cwK0xTL3pobXg2MmhWN0c1ZCsyb2llMjlCWldVSkVUenJqbk5jN1VMMURo?=
 =?utf-8?B?UHJuMklJb0NrRytnT1hET1dEaDB4cHVvT0sxQ1Bpb1B0Nnh3Ly9hellqaHZT?=
 =?utf-8?B?MFVUUHJyd1FtcDNPQ00vc2FBNnZ1RzhUbGlpcXRZR3g2ZHl3aXpYc1VUZDVh?=
 =?utf-8?B?bE5NazNUK0VkamhvQ2pPY3g0bTE5ZUhIWUcwTW1tYndHTHhjY1FVNjdjUXFV?=
 =?utf-8?B?WXpadTFoODRkZEdZSGN6ZkRMSjJGU0x3ZDVtcFJhd1VlUnFQRkltWmVvYWpR?=
 =?utf-8?B?VHdxemlJREdiaW5GVGx6Q21EalFRUGM3dC9GandVclpsVGhIUkpDMWlLNXl0?=
 =?utf-8?B?OWU1ZXM2TVp3eFJUVWlMSzU2b2ZrZUhuRVVNMFJCUFUzNWFJMzZiTFRJcFlt?=
 =?utf-8?B?TDI0WjVSRHIxdUd1bndKbzErMkx2WitZY2FYTHBPalEvNjJlNTVrbi9RcTdq?=
 =?utf-8?B?Q05tQTRpVFZtaWw3OHNUMDNPMXBUemluQ1RyTlJPUmpVNG9KTUR1aTROSkJT?=
 =?utf-8?B?MXlQTjdCc3g0U1dXWnlwc1JoY0I3djB2MmtBeTJDU0lFQlpFOGNUNGJJMmVX?=
 =?utf-8?B?LzFOdmlDaHc3SzJIdHVHZTdCZTg2Yk1JNmxrZ1I3bHFCTGRTV0J0dERzaENu?=
 =?utf-8?B?ZEZYcmxvTnY0S0hvMk1EWUFPOHdzSjUyRVN2S3lzelF4bkMxY3hFQmlKRnQ2?=
 =?utf-8?B?L0c0M2FoQTZaYXYrU25DS2xjcnFoQXpLNmRNWkE0clpHZ2NET3N6clJsNWk0?=
 =?utf-8?B?ZlBjTEZhNHpCcUVGOHp5RFgvbjErcGlndjZIbXZuR3BOYmxsV0hvTzY4Q1g3?=
 =?utf-8?B?U3BrbURwQm00YkE9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TWxMcGNNMUFxM09ZQUV5ZnYrY1NSQldScE1OeUl3azlQc2t0QVNGU3Fod01Y?=
 =?utf-8?B?OW9jdFg1MEo3blN3bTFFb05XSUdSUUhsT2ZuTHNWd0hlcGVyak42NHRnOGRD?=
 =?utf-8?B?dFlLL1ZXekRacmdteVZUTzRVdEU3dDkzVUlSUE9nZUFDMVpzZS9YbDJpQnZI?=
 =?utf-8?B?eGE4T0cxdEptUXV4QW1KOEtabnBIWmFNMk9zMUtDdGgrM3Z5VExNS2xtTmox?=
 =?utf-8?B?b3lsa3dOcWFyWllyWFlaNEZrRFQ1aFR5SGpFMXo0SHphalo5QUxnU0NWRGto?=
 =?utf-8?B?VG9tWnZ1emF6RTNQTEU1Y01CMVNMR1A2V1d0a1Z0emN1NWgwMkRTa1FneC9l?=
 =?utf-8?B?SUFEMXB5bHhxbVFrNkNOakh1dDZ4NjF0NFo0ZExvaStzZ1MxNlJYQ0lnR3Fx?=
 =?utf-8?B?Q3hZU3BhTGdaSG16aVQ3Q1h4eWJxNnh3b04xQm1RaWpHYitlU1RCc2JWN3hO?=
 =?utf-8?B?OHVmeEdNODNRZzZCaFZxYWlzbHdsUm5lU1N5SlNnelE4WjhWdVdISUF0Mk93?=
 =?utf-8?B?VGxFUG1ITEtxQldQOXRxNkl0UUx6d1lIcW9MWStGbC8vV01vbm1JQklZVzNl?=
 =?utf-8?B?ZWhRZlh2S0NadmdYK3BsTlIwWTNiMExwdDZyeXg3NnJxaHlvM0RQdE1RWTQ3?=
 =?utf-8?B?QmtUaDBqQ2VWeDhtaFV4UmV4dHlJUHB6MHhLMlpQS1BsNFRIS2dGNyswcC9R?=
 =?utf-8?B?MThlUWRpQldXQTY1RmRLYStkcStKTDBlS1NkWjQvUE5WM0RKWFQ0RkMzMXly?=
 =?utf-8?B?SUJyd2lLVUltTUJjTmF5Tjh5bG53OVhmWEt1OE01ZmNucmZXb091cVh3cWNy?=
 =?utf-8?B?VGF1clUwYW1MT3NWL3BOZlBpSzJOQ2N1SVpKMzBsSkRGTTA4MmQyLzZaNkxx?=
 =?utf-8?B?Z1ZXWGVRTVlRNFZiWVliLzNUcXZYa3J1RmpKT0VQMytORThtblVKV1VuajQx?=
 =?utf-8?B?WnZEMUpTTXRYUWNyV1dGS092S3prSzl1Wk9ZNUpXMXJYbGZGS0Irb3ZsVG5M?=
 =?utf-8?B?VVd6cjlzazhOQVYyT0Fud2tQZnpZdmxBdmR6c2wyZERJZkRSRXVoT21OTkVX?=
 =?utf-8?B?RkNWMDBmcVRRYUdpeHZ0YXkvSFE1cE9mdUtTeDA5NTZFSlNYcU95WDFWQ0RP?=
 =?utf-8?B?N0duWHRnZFZFVkREK0d5MlZIenFYVzR1RWF5OWp6WXhOMjNyUWk1YlZDZ0h1?=
 =?utf-8?B?NjBOVTY2MFZ3K1VkekVQYkkyY0VLT3NpTWNVOHpBODRjR1VXNkc2Qi9qQWFL?=
 =?utf-8?B?ckdLUm55VDRaNmVOMDBwN2tpM01vb2Z3WkFCUVErM0pIcHkyR1dXOXV1ZWhx?=
 =?utf-8?B?dmZXMHlEU1V0NW4zRGpvQUowZ3RmZHExQ2NzYnFKZDRYd2VZOWR0eFBWekM1?=
 =?utf-8?B?eGZYb3AwRzRicEJNVGlJYUxZamMxRnc3NVZBRk5FTHMxTTNJV2orMVNPMGhO?=
 =?utf-8?B?M21YemZ3N01QRlQ5amI0YzdnczdNMmR5UTJ6YTdBUmEvMDVZTStQQ2l6V0Ur?=
 =?utf-8?B?cjBuUXBISVBrODk1UTRzaTNqWEVFaFNqRHpTV0NpUTBwNEMycldmRWlsejhS?=
 =?utf-8?B?VFVZKzh4bkdZMEQvdE5Bdjc1cmp4VmlpU0dWVXZHdFVRNFl2aXF6NGJrcEtp?=
 =?utf-8?B?TzY4bWtvZmszR2drOGJScU40bXUwMTJQMTBmTnlyVjVuSWZrSnJZbEFhaEdY?=
 =?utf-8?B?Q3gza2lCVTV5enpSaWFtN2RaVFdLLy9xVUdDWDdUVHdCdm9YTFJmNGUyRzc2?=
 =?utf-8?B?ZUJid0swV2tvcTRQTkU2RzdDRmNRdWJkRmJFbW5xeTA0dDZnNTVORnA4N1U4?=
 =?utf-8?Q?XFyMS1epoHKJ+tW523TOcd3xWEIKCq8BKqPrs=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8A7BAEC0C249124189952571A2C9DCAF@jpnprd01.prod.outlook.com>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 99e2bbed-9288-4da4-2088-08df64c371a0
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 09:17:49.7486
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYKPR01MB731858

SGkgSmFtZXMsCgpPbiBXZWQsIERlYyAyMywgMjAyNiBhdCAxMjowMzoyMVBNICswMDAwLCBKYW1l
cyBTYXd5ZXIgd3JvdGU6Cj4gY29uZmlnZnMgZGlyZWN0b3JpZXMgYXJlIDA3NTUsIHNvIGFueSBs
b2NhbCB1c2VyIGNhbiByZXdyaXRlIHRoZQo+IGRlc2NyaXB0b3JzIG9mIGEgVVZDIGZ1bmN0aW9u
IHRoYXQgcm9vdCBoYXMgc2V0IHVwIGJ1dCBub3QgeWV0IGJvdW5kOgo+IHRoZSBjb250cm9sIGhl
YWRlciwgdGhlIHByb2Nlc3NpbmcgdW5pdCwgY2FtZXJhIGFuZCBvdXRwdXQgdGVybWluYWwKPiBm
aWVsZHMsIHRoZSBzdHJlYW1pbmcgaGVhZGVyIGFuZCB0aGUgZm9ybWF0LCBmcmFtZSBhbmQgY29s
b3IgbWF0Y2hpbmcKPiBhdHRyaWJ1dGVzLgoKT25lIHNtYWxsIGRldGFpbDogdGhlIHN0cmVhbWlu
ZyBoZWFkZXIgYXR0cmlidXRlcyB1c2UgVVZDX0FUVFJfUk8oKSwgc28KdGhleSBhcmUgbm90IGFm
ZmVjdGVkIGJ5IHRoaXMgY2hhbmdlLgoKPiAgI2RlZmluZSBVVkNfQVRUUihwcmVmaXgsIGNuYW1l
LCBhbmFtZSkgXAo+ICBzdGF0aWMgc3RydWN0IGNvbmZpZ2ZzX2F0dHJpYnV0ZSBwcmVmaXgjI2F0
dHJfIyNjbmFtZSA9IHsgXAo+ICAJLmNhX25hbWUJPSBfX3N0cmluZ2lmeShhbmFtZSksCQkJCVwK
PiAtCS5jYV9tb2RlCT0gU19JUlVHTyB8IFNfSVdVR08sCQkJCVwKPiArCS5jYV9tb2RlCT0gMDY0
NCwJCQkJCVwKCjA2NDQgbWF0Y2hlcyBDT05GSUdGU19BVFRSKCkgYW5kIGtlZXBzIG93bmVyIHdy
aXRlIGFjY2Vzcy4gVGhlCnJlYWQtb25seSBhdHRyaWJ1dGVzIHVzZSBVVkNfQVRUUl9STygpLCB3
aGljaCBpcyB1bmNoYW5nZWQuCgpJIHRlc3RlZCB1c2JfZl91dmMgbW9kdWxlcyB3aXRoIGFuZCB3
aXRob3V0IHRoZSBtb2RlIGNoYW5nZSBvbiBhClRpbmtlciBCb2FyZCAzTiAoNy40LjAtcmM1Kyks
IHdpdGhvdXQgYmluZGluZyBhIFVEQy4gQmVmb3JlIHRoZSBjaGFuZ2UsCmEgcHJvY2VzcyBydW5u
aW5nIGFzIFVJRCA2NTUzNCBjb3VsZCB3cml0ZSB0aGUgY2FtZXJhIHRlcm1pbmFsJ3MKYm1Db250
cm9sczsgYWZ0ZXJ3YXJkcywgb3BlbigpIGZhaWxlZCB3aXRoIEVBQ0NFUy4gUm9vdCBjb3VsZCBz
dGlsbAp3cml0ZSwgYW5kIHRoZSByZWFkLW9ubHkgYlRlcm1pbmFsSUQgYXR0cmlidXRlIHN0YXll
ZCAwNDQ0LgoKVGVzdGVkLWJ5OiBLZWlzdWtlIFRzdWt1ZGEgPHRrZGtlaUBvdXRsb29rLmpwPgpS
ZXZpZXdlZC1ieTogS2Vpc3VrZSBUc3VrdWRhIDx0a2RrZWlAb3V0bG9vay5qcD4KClRoYW5rcywK
S2Vpc3VrZQo=
