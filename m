Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805998;
	b=eAfn6Z9Z+WmJNdgn12Fr1ZrgxKjpK/pYbqscsJGj+3RyGk5cpFc8dGC4yP5urGQryAFy
	 gZqcn9PWzRrpd7bN4AHaTXbvLgizObhD2blZo8hNg3eJOFMo1nKXC1zgDqSH571SKhPK1
	 JlWGdF/oe6f/qvwg5DKglJEmCAl9yFJJ2tNotG6Qn0JTeRvCdHztdRVs5d9xPM/+k+fAn
	 r/LKLJjbMqTUkuSfyMApl6Mp+hZp8Q+Y5H3rJR7a5dhfk+0LJPqYD4cM6YbrsPGji1QkN
	 1rkd7x+h8IlBGyMhvpOX+O2q1fzIgLVv5rHkWsARMeUp655a0XVwGVsC1uSkLmhA7gQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805998;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-office365-filtering-correlation-id:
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
	bh=n5phuoIAyTebqIIWvl0cdZDhhk647yqLkc4SMENMIfQ=;
	b=KzeWheXcdQlywXW5PcZK/riSpWg+eLy+rphF4E8XWZP38qm5nAKeZDohOiWW/fGnWsx9
	 DmvRTLw3kXsWSQQ91EO9xg08e7GswVHui7nW5Rjx/7aWgonicfzs0BWg/j6Km5SwP1ADJ
	 trihVuDnbf9K+rFiRgkFLjcmXQiVM8qAx7S7pClCFYG/xWeJKaFaRC1XbiEiEuhMnviS4
	 zv4DBXE6fql8jWwNtr+qqJbdM4luGvgrRFPqKXVzKQ4woBgVUAkCXuDWI85bWPJNqiWuL
	 +LhaTLMngzpk7m1M6DNfxr8jnmFwIRfCC6ookFB+VF5M43/H4E+DiB9W50gQFDtht7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=siemens.com;
	spf=pass smtp.mailfrom=siemens.com;
	dkim=pass header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=la7FlW1+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.56
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011056.outbound.protection.outlook.com [52.101.70.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A51606A31D;
	Wed,  9 Dec 2026 08:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=siemens.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=siemens.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=siemens.com header.i=@siemens.com header.a=rsa-sha256 header.s=selector2 header.b=la7FlW1+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U2C80C8lzSwyUgmRkElaQV6Ah+Ie1dbb1iBwtAvMMOrTMInJKtKqzk3KlLf10HMpmlUrP5rY6vyNzSwi9tSVSk5jWk+c6BBwNjqsdv07FYNfneBcw6LK4A7hMhKSCitp1/w7wvm7T6JSZ4u1C4ibbu4fNYv/lv6/s+XPno5xQJyqS9EWrBOf9UHLmAy3pdixLaj3+cPmTrwT9T9+3PFabK7SszXikubxCDHD04v9J7nTLBNRTa5LG2XHUuihmhAvqEnMMaTkF6BKzaxqSvuqZ3pI1CTr619mV57Qv0mNFvmWK4B/4KGQlb7kAjQf9msBvWdt6UZOmMU37PXqW5MYiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n5phuoIAyTebqIIWvl0cdZDhhk647yqLkc4SMENMIfQ=;
 b=AknlPi5FBMFqrSAfZY+7OFuqzJJG/sptc99L1hftCWJgdlsxZEU5T9mYuvofSXThiafTf9kU1ZgPu/jQkk0PCHRhzYu1z9pEolsjXpyQMdhos4+Kaw8JSYL1748jCm1EuD0n4BxL+G8uVM0Nkh0J1srfuQuK9QYGHPMdhvXjcyrg+DZiFr0nlj1c6th4xV/M8oOPE/4hP/lxNTEVQtizBITYDkj5bk7v8D0p7FBUdsgIApSh0ayNVVmedapUuvijgAj6caH1IClx6n4TVqygLl8xBHWPjcPo3k/fuxhPIy50vdxw9L5jhlMfoPbXflcZmSsY9THs8RiASW26F3+tOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=siemens.com; dmarc=pass action=none header.from=siemens.com;
 dkim=pass header.d=siemens.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=siemens.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n5phuoIAyTebqIIWvl0cdZDhhk647yqLkc4SMENMIfQ=;
 b=la7FlW1+eOF0fiz3xNNRm2OJWuoS82qVJOb7ZN6nN+f7z970ps6XQNqh8Ucg4USboVessgn/u4p0zkEWT6yRNJ4U6qMBNDrtyU7U3aSBiTNBMfU9abqaf/dy/4zT2hnwvV33yYXD5elaDu0aeGPdutkgddhTb83BXdccJSChwLQlTYgEayrT6MHbW53yKiOWcupQlfqMZPhkXNMGM6YN1Mr/0lbD7unuku/NwEaNLaSqgvMgbQtG75FZdRgQkTvSipi+Dr9qNS6N6XFJrMAk0G2qMUEAm8dwv+9isS1xUAMHOUErEFjV2u2Yj4AbUV1hNPV+nUas+2xmBRHgP00Mmw==
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:5b6::22)
 by MIWPR10MB992150.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec
 2026 08:46:34 +0000
Received: from AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f]) by AS8PR10MB6867.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::9126:d21d:31c4:1b9f%3]) with mapi id 15.21.0731.000; Wed, 9 Dec 2026
 08:46:34 +0000
From: "Sverdlin, Alexander" <alexander.sverdlin@siemens.com>
To: "lee@kernel.org" <lee@kernel.org>, "linux-gpio@vger.kernel.org"
	<linux-gpio@vger.kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 09/11] pinctrl: ti: iodelay: Protect generic group
 addition with pctldev->mutex
Thread-Topic: [PATCH v2 09/11] pinctrl: ti: iodelay: Protect generic group
 addition with pctldev->mutex
Thread-Index: AQHdh7HT9io9qU5StUKpZbITo11DnLdUZDAA
Date: Wed, 9 Dec 2026 08:46:34 +0000
Message-ID: <3feff088b281356f4f7cea28b25a43793eada48e.camel@siemens.com>
References: <20261208153145.1241156-1-lee@kernel.org>
	 <20261208153145.1241156-10-lee@kernel.org>
In-Reply-To: <20261208153145.1241156-10-lee@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.60.2 (3.60.2-3.1.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=siemens.com;
x-ms-traffictypediagnostic: AS8PR10MB6867:EE_|MIWPR10MB992150:EE_
x-ms-publictraffictype: Email
client-request-id: 29cf1dc7-3723-4688-923c-fead6f316c6b
request-id: e9aa941f-64bf-4f63-a237-08df55d0eddd
x-ms-office365-filtering-correlation-id: e9aa941f-64bf-4f63-a237-08df55d0eddd
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|55112099003|18002099003|22082099003|10067099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 FrprxTyDowN9TaGzWsAhB96qpQbgKWGKyJHBFQ43Z41odlZQ4tNf0REgXG0maPyHUs9Ecy4i3+cfKHJ/oXlAFycM1VVHfhIwelrfikezwsmL44RvlH8juEiDEFhGy5Ezqhto78vbttDeH5r8WE45uj/bnRFbabiBdIkaDTq6ysSnWxDXEOiPIS+99x4hzikw19XeI9p2bYnLVbJRIvnL5UxZNsaoKYFcNVGNRT/BQCF8gbT3RHquzsAQgFfU0bMqfBIoBndNQ1EbJD6FPr0C144U9tLKP9hTUOj6zz/6Lr+EjnfaTwcWzWP5OJiqqiBqGFm9qv7fgTbjGSEzNisga+oJYAKSnv2ptE/Jw4l8b8mEI8ExFHK4Vw5o/JKOmGHpAT1DogN90dnunXwKRA67noiE3Duasp6RuLjm0k9+3OoxwsFQj+7LqCS3I9c4SJVyoltAkZXmxLQKGBclhNGeaqcv92/DtNFlw/ORvr3ycUlxJ62wa1OLIwL5UnGcsAWB4EXWFgUIs9ZvlbbBDk1RfvqRUqsJnrlOucQO+zzTzeBm2fCm6fWSJRmLcng0LJRn21lqZ3WPSh19Kw8JYAMBu/AGDhfQkjKHZW4YkGvf82CK4dw1vIquvOjz03an8x5+WQ6S8LMmwW8XVI7ZSja2OGbrVJ/jZwHp9LnyGQJNZCY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(55112099003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?Z3FFL2lmZWFVUkh4a3F0SGFNZXBZd0lQb2Q0WGxkbGRnU0N5WHovMHFWVHdZ?=
 =?utf-8?B?ZDJPYmM4QkRSZ3l3T01RdXJGSmZGSktLTGJoczNCeXA3YXVyOVk0clRKVlZJ?=
 =?utf-8?B?NXpyYU4yZ2JrWXYzQ1JoUEViVnlIK1JQWXZXZWcxZjA4MEJRK0w0MHpIMG9T?=
 =?utf-8?B?QWRLY3kzZkM0SVZJNE5TdlNlWXRRV3hLU3JxanExTG9QTUxPVng3ZjdEMkV1?=
 =?utf-8?B?NXBjZDBMUVdOZVFWbWJXSkF1eGNrTlprdGpjSlFQbWJSelRNMzdmSlBZRVlw?=
 =?utf-8?B?QjIrZUl1QmdmZi81NUNuRGxJR0RVeDg5VG0rVmFFUGovaStSaFpxWFZiZ0Z0?=
 =?utf-8?B?ZHlhN0JIQzJRcGNKd1N2em44S0ZvRE51L1h0emdSOTIyMHRpaDJRYktoVGE2?=
 =?utf-8?B?czIxWEFlZnkyT1czc2w5WlY5eDBWdnIyWkdPTlpVRGRBdC9ZdkNiZlk0K004?=
 =?utf-8?B?aDJTYXdyWkhyR2V3YzRxODhZclBXQ1ovWWJvakgwbkFiYlV6eDFQQ1YxTUhv?=
 =?utf-8?B?MHFoVlY3eEV3YUVTaFhPLzkyZU5qUnpiTDZtdTlQbmFlZ05kamVKeG1KZElv?=
 =?utf-8?B?SFNyU3JPUzZVYzRNSUNsWFA5WTBhQlJFbXQ3dG9Yejk4aFZuZEtFa2xldk5H?=
 =?utf-8?B?Q0hpSHB0dlVmdGF6L1ViWExlc2FYcW0rdUlFWmhNQS8yVWNOOTZxamMvbStw?=
 =?utf-8?B?djdzaE5YS1RmLzNrMnF0cTNkc1V3bDFpWEkzWkVkbDdVaWlsUkp5YmJmMUly?=
 =?utf-8?B?OU0vT1ozMFh4aTA1ZFpBVzVXalFMSjI0WVJlMWRmSmJRcVQyUWNxRUUvaktW?=
 =?utf-8?B?WVNtN3lVdTREYWl4NzhFc25TTkM4REJCQ0dWUmk3UHdiUUNlWEt2S1lJRU1y?=
 =?utf-8?B?R0MycnhBbXI1d2VZenUzeHdrZHlyek1hZCtnK1Z2YnFIQlY1djlsQ3B5Y0Rr?=
 =?utf-8?B?bmNySXgxSXVSaXAvdksrZnkyeDlIc1F5UzFod3loVGI0YzhlMnZjbkxIODVS?=
 =?utf-8?B?NHpsYXNPc2tLVktyVVdvcCtkWVdJMTJWZEZ4RjVXTFFqN0t6NjR0a0xDUFhx?=
 =?utf-8?B?UEhTS2Yyek5jOWFIZ3cxTGNyeDJZL1c5NjAydmY5cHdCNHRIcHo1NENJU0lX?=
 =?utf-8?B?Y29MMkpGQTNaQzdHRVBJTDRWbUIwbUpsYU8waWZvKzd6YVBMVHA1QlZscTZ3?=
 =?utf-8?B?L3FRUEVCRHphblBCTDRpRWxmdTRhS3VhNHRkL3NXSkFRRFJpWk1nWVNhWlg1?=
 =?utf-8?B?MDdlbXA4aDhVYW5zaFJnbkdjcnhGM0UyVzlRdEQ1dER0ZHRtV21BTDUwVXUy?=
 =?utf-8?B?aHNNc2NYTUFFUEhtNXBxMGtQaC9tK2VXdGMrOHo5NmQ0cHptTStKdjFkV0JL?=
 =?utf-8?B?VzVRUG5sOGVzcUh2eGRBYkF1YkxpUVpEMEZSY1VZQXRuUGNyQWJZOWN3ZWRH?=
 =?utf-8?B?REMwNDhRclNCNzVINENhM3p2cVVaMFovUEpwbDk0Ri8zNld6YTZsYmZIT0hw?=
 =?utf-8?B?QXovWFFjRzBrZ2ZJY00rUlZMSnp4eDZ4Y2NFYmlDZHFnWlJCYkxnZUpGaGlV?=
 =?utf-8?B?d2ZTVTlSR2xwUDNvU2ZpYmgrcnpNeUw1VWhobEs1ZWFPRno1cWJ6bC9yWkF1?=
 =?utf-8?B?Q2kyR3NocFpIYVdyVzUwbVNYMXV5b1lXRlNySkRFYy9tRFVNdFprK1RnQm9J?=
 =?utf-8?B?a0oxdUQ3SDB4ejFOMU93M1k4QWlXNnBrZUt4L1ppSUZpYWpnMGIxeElmWHFG?=
 =?utf-8?B?NXJld0dhYkpKeFRCU2dTd2ovZ1dOdXhrS3M1NXEwZUl5U0JBanFGQnZrcmNM?=
 =?utf-8?B?OUFxWTF4b0pMRERxNFRsa3ZjMzdXMjZoMm5NK055akcvSTh0dXhNcGtjWkFo?=
 =?utf-8?B?a2IzZnpia25ieXZmZ3RhcTRqWU9KR1dtOEtTYng1Rk5EVE5IaEFHNHV2Z3BG?=
 =?utf-8?B?WEZlc1p1MEs4eE1Kblo3bGRJVldSNFpxRTA2RytEa3BNRlI1Q3NJK2wxN2Vz?=
 =?utf-8?B?MEZrY0s2WGgydVBESDk5V2g2TE1iTk1teVRSL2NuWi93cllSUHhMbGRsZHJE?=
 =?utf-8?B?VWVhSXFMMkx3NUxWbmdyQXY3bmNCTUUwMHAzeWo0MTFIQ0ZCYmpmUUdSVlBN?=
 =?utf-8?B?WmhMcWZ3RFBKUkFtblpkd1YwaGpWUUFXNDkvbXBJUkhoeWVGeXFmYUVFbDk0?=
 =?utf-8?B?cWF1Tjh0MTNMWlJlTmluUEF6RlY0T01XSDhhQWl1TEtRcytTNU9YMkJ3WGpF?=
 =?utf-8?B?ZDQxV0RRcDFWbFc4c01GdXMvY2FLZ1EvNTZIam5qMXAxbXExVTkvdDVRUWda?=
 =?utf-8?B?cnQrZlMyaHBFREtLdm82NHZsV01sRlpZMEpKZm5sWldpaUFEdmlsQjkzcUZ6?=
 =?utf-8?Q?VJxi3/ylwDOEUDfk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <268A95ECFC460F4FB2FA5CC3DAA88AC9@EURPRD10.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: e9aa941f-64bf-4f63-a237-08df55d0eddd
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 08:46:34.1437
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 38ae3bcd-9579-4fd4-adda-b42e1495d55a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jyFhH+w3CGQfm+Jp1QoHrp4t7DKMRjaLKUuGEe8WCQ6Jv+HTHAlCYEmJ6zbmyMNv8CkrKLTjQiEcIIpZpCqvqkZWGgmO3WmWxMS1Npp+9Y8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR10MB992150

SGkgTGVlLA0KDQpPbiBUdWUsIDIwMjYtMTItMDggYXQgMTU6MzAgKzAwMDAsIExlZSBKb25lcyB3
cm90ZToNCj4gdGlfaW9kZWxheV9kdF9ub2RlX3RvX21hcCgpIGNhbGxzIHBpbmN0cmxfZ2VuZXJp
Y19hZGRfZ3JvdXAoKSBhbmQNCj4gcGluY3RybF9nZW5lcmljX2dldF9ncm91cCgpIHdpdGhvdXQg
aG9sZGluZyBpb2QtPnBjdGwtPm11dGV4LsKgIEJvdGgNCj4gaGVscGVycyBleHBlY3QgdGhlIGNh
bGxlciB0byBob2xkIHBjdGxkZXYtPm11dGV4IHRvIHNlcmlhbGlzZSByYWRpeA0KPiB0cmVlIG11
dGF0aW9ucyBhZ2FpbnN0IGNvbmN1cnJlbnQgY29uc3VtZXIgcHJvYmVzIGFuZCBwaW5jdHJsIGNv
cmUNCj4gZGVidWdmcyByZWFkZXJzLg0KPiANCj4gQWNxdWlyZSBpb2QtPnBjdGwtPm11dGV4IGFy
b3VuZCBwaW5jdHJsX2dlbmVyaWNfYWRkX2dyb3VwKCkgYW5kIHRoZQ0KPiBzdWJzZXF1ZW50IHBp
bmN0cmxfZ2VuZXJpY19nZXRfZ3JvdXAoKSBkZWR1cGxpY2F0aW9uIGNoZWNrLg0KPiANCj4gRml4
ZXM6IDAwMzkxMGViYzgzYiAoInBpbmN0cmw6IEludHJvZHVjZSBUSSBJT2RlbGF5IGNvbmZpZ3Vy
YXRpb24gZHJpdmVyIikNCj4gQ2xvc2VzOiBodHRwczovL3Nhc2hpa28uZGV2LyMvYnVnL2xpbnV4
LTNhYWVlNGMxLTZiZjgtNDdmMC1iNTkwLWZiMzM2MzcyYzI0Nw0KPiBDYzogc3RhYmxlQHZnZXIu
a2VybmVsLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPg0K
DQpSZXZpZXdlZC1ieTogQWxleGFuZGVyIFN2ZXJkbGluIDxhbGV4YW5kZXIuc3ZlcmRsaW5Ac2ll
bWVucy5jb20+DQoNCj4gLS0tDQo+IA0KPiB2MSA9PiB2MjoNCj4gwqAtIFJlYmFzZSBvbnRvIG5l
eHQtMjAyNjEyMDcgKG5vIGZ1bmN0aW9uYWwgY2hhbmdlKQ0KPiANCj4gwqBkcml2ZXJzL3BpbmN0
cmwvdGkvcGluY3RybC10aS1pb2RlbGF5LmMgfCA3ICsrKysrKy0NCj4gwqAxIGZpbGUgY2hhbmdl
ZCwgNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9waW5jdHJsL3RpL3BpbmN0cmwtdGktaW9kZWxheS5jIGIvZHJpdmVycy9waW5jdHJsL3Rp
L3BpbmN0cmwtdGktaW9kZWxheS5jDQo+IGluZGV4IDRhNDhjZWJiZjJiMy4uZjUyZDBhZjA3OTRk
IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL3BpbmN0cmwvdGkvcGluY3RybC10aS1pb2RlbGF5LmMN
Cj4gKysrIGIvZHJpdmVycy9waW5jdHJsL3RpL3BpbmN0cmwtdGktaW9kZWxheS5jDQo+IEBAIC0x
Myw2ICsxMyw3IEBADQo+IMKgI2luY2x1ZGUgPGxpbnV4L2luaXQuaD4NCj4gwqAjaW5jbHVkZSA8
bGludXgvaW8uaD4NCj4gwqAjaW5jbHVkZSA8bGludXgvbW9kdWxlLmg+DQo+ICsjaW5jbHVkZSA8
bGludXgvbXV0ZXguaD4NCj4gwqAjaW5jbHVkZSA8bGludXgvb2YuaD4NCj4gwqAjaW5jbHVkZSA8
bGludXgvcGxhdGZvcm1fZGV2aWNlLmg+DQo+IMKgI2luY2x1ZGUgPGxpbnV4L3Byb3BlcnR5Lmg+
DQo+IEBAIC01NTAsOSArNTUxLDEyIEBAIHN0YXRpYyBpbnQgdGlfaW9kZWxheV9kdF9ub2RlX3Rv
X21hcChzdHJ1Y3QgcGluY3RybF9kZXYgKnBjdGxkZXYsDQo+IMKgCWctPm5jZmcgPSBpOw0KPiDC
oAlnLT5jb25maWcgPSBQSU5fQ09ORklHX0VORDsNCj4gwqANCj4gKwltdXRleF9sb2NrKCZpb2Qt
PnBjdGwtPm11dGV4KTsNCj4gwqAJZXJyb3IgPSBwaW5jdHJsX2dlbmVyaWNfYWRkX2dyb3VwKGlv
ZC0+cGN0bCwgbnAtPm5hbWUsIHBpbnMsIGksIGcpOw0KPiAtCWlmIChlcnJvciA8IDApDQo+ICsJ
aWYgKGVycm9yIDwgMCkgew0KPiArCQltdXRleF91bmxvY2soJmlvZC0+cGN0bC0+bXV0ZXgpOw0K
PiDCoAkJZ290byBmcmVlX2RhdGE7DQo+ICsJfQ0KPiDCoA0KPiDCoAkvKg0KPiDCoAkgKiBUaGUg
Y29yZSBkZWR1cGxpY2F0ZXMgZ3JvdXBzIGJ5IG5hbWUgYW5kIGtlZXBzIHRoZSBmaXJzdCBmb3Ig
dGhlDQo+IEBAIC01NjYsNiArNTcwLDcgQEAgc3RhdGljIGludCB0aV9pb2RlbGF5X2R0X25vZGVf
dG9fbWFwKHN0cnVjdCBwaW5jdHJsX2RldiAqcGN0bGRldiwNCj4gwqAJCWRldm1fa2ZyZWUoaW9k
LT5kZXYsIGcpOw0KPiDCoAkJZyA9IGdycC0+ZGF0YTsNCj4gwqAJfQ0KPiArCW11dGV4X3VubG9j
aygmaW9kLT5wY3RsLT5tdXRleCk7DQo+IMKgDQo+IMKgCSgqbWFwKS0+dHlwZSA9IFBJTl9NQVBf
VFlQRV9DT05GSUdTX0dST1VQOw0KPiDCoAkoKm1hcCktPmRhdGEuY29uZmlncy5ncm91cF9vcl9w
aW4gPSBucC0+bmFtZTsNCg0KLS0gDQpBbGV4YW5kZXIgU3ZlcmRsaW4NClNpZW1lbnMgQUcNCnd3
dy5zaWVtZW5zLmNvbQ0K
