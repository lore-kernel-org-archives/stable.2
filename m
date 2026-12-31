Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798733189;
	b=b1FU5MSz0IBoyOWMDgggtG/fk8qa+dAagsGdcMdD6kdi6tus6nPTI4+mTPv7dmEkzeC4
	 XBVT1uBuNwt7Ny6yX+rkFUxsG9/SscKjlOn5mdRstjHC1teb/BZp82hXS66OmJ+V2GU/s
	 Q/hI72XlA5ymV6dSMxIvsUt4dN2uNAEA7LBKvQr7aopfBeHFQ6bgLzQ/k2uQUq+A0cmVN
	 cTSuyl+VtB1V17x8KsWWq1QfVqtgZlBNVX9OsSfXg3ceEjpWyINjK7VJGBXuAKnHSWWe1
	 ODwZB235FGXrHBX0aEaW3wXvX9z/0SKkUKEWnTlMg1/7qbpdTcam904AcQRRC3VsVZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733189;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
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
	bh=6DiDX5Gu3Quq9oXXjSqHRf/dtXFkEuylAE38JmLXQjQ=;
	b=BcUw9qclSXAgt7fZnRHK6UZu6WRdqZ68SA5giKfqNSipBi50aXAma5bo7jSEVBXmuKit
	 sUX3y73pxUO/5ZJ3MzSKddPjHYq69ad5tLAlKsPudAz0wc0UwmqUt7wrkyF1Z01mhj2Z1
	 ESrG22X5FFQ60jscUxsbx+Xl2VpxcYjlCSlJ86FPIsxEpjZJzopJGajeE18cvmmSp+OSf
	 BSuDXY8dTiy3yvU8S0SF8LU4VoQGCy1hHNB2axtqVZrUNEJl1NnV7PJH4Exsfd3m4frr+
	 auvaSnUaPN93tAvSQuEaUT5ZZbAzJm8m53Ym96/aIvwFHRQ9BmNgEY81R/zVfOiNS9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=UrebSd4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.73
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazolkn19013073.outbound.protection.outlook.com [52.103.51.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060EF606A31F;
	Thu, 31 Dec 2026 16:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=UrebSd4+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hctBtXe22PmR3zENgcmfd+o2gZgLzpw+9mOEv5r1Q+0A+UmFnnNtukuZmuxhYbHAFKIixxbA8DwxB7YEIJ8m3p3XO5ajRC6rK/5hjh/ewtCuFjQFvk4CdixXhSy550t49L/Sg/FZ4wcxUVUPxDjdb1ozeZXiBFRk1N9LTKOJnaEIDa0oxXa+w/Q9zBHV3I70/A91d3X1IoZqGWkjWfBvwULGd8356NImE0W85Hyi96T9pf5qht9dfkNzqE0p4v1Ie8wHK+X0i51N29WzyDg/kUFhvVFCkpR8/QsayTns2G4LbUCU30KxaxvEqFMQuZ6QkjkFZE8Y60ppI7090jEgCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6DiDX5Gu3Quq9oXXjSqHRf/dtXFkEuylAE38JmLXQjQ=;
 b=dhlpSKlRJ1jHaMQKBuIveVlvuvO7bi6G+xoEZA8w0vL7VFTUl3syDyNCEzMwmPi8o6EVBIUnxUoYrkbI9OM0T1LOtXqEsuAZPXILlZkS8AlqXj/3KTcymIKq1SDyv35qeZ6xxM7sh+k1I/bSRehf2fGGenf8PeiSJthFMNAoXeHB4AAn5wOlYbts2MUPnodc4iv/O40gVRMqVdAvau8rMEXnet4LoPEE8dONlfIbvRnFFsxLpEuaxV4mOlKSPka6lzVnAkjpSDQRXMDdTjBP3yZC1KlaJc/HzA6dBxlQsx2SlYA0LVuAF8MbYvrfGJNH5L7kIBJ1tv6aW4M2AGT7OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6DiDX5Gu3Quq9oXXjSqHRf/dtXFkEuylAE38JmLXQjQ=;
 b=UrebSd4+J0nM92/jA9+PKaryjoHdxLIsed8Ml6uWpRFy1JjYshyd+olawVKtlQp8d8S/x2OqDDau0hBwkkiD2YAdu5RWtBXKtwVjD2z09Z7P/r8bBaVEEk67fmdeYg6gQyl6baJc6647kIz2o2of5nu0tcBpVnjB43kgYwBaHeiK7gQpi5GWlYXz3ttlOeZTFuBpAp32jtyKMY8fpMyc5lSRCva8b2SS6SpdRIEM2j21t3b2ZCHqXlhG8y0OlE1kY2vs3+d3f1hsS2y9OHmPLkhGgkK+YUr8FwaeVd7GgMr2Fi14dr+tEuxLuP1s+VPTPT2KJY8Hjy7JtpyHUHnmpw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PAWP194MB2320.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 16:06:24 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 16:06:23 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Stephen Hemminger
	<stephen@networkplumber.org>, Vineet Thakran <vineet789thakran@gmail.com>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH net 1/2] net/sched: em_meta: do not read the VLAN tag from
 the network header
Thread-Topic: [PATCH net 1/2] net/sched: em_meta: do not read the VLAN tag
 from the network header
Thread-Index: AQHdmUDhltZG2HSmk0eAEHNo1qZwuw==
Date: Thu, 31 Dec 2026 16:06:23 +0000
Message-ID:
 <DU4P194MB2971C1F13D15BC3D3A719B03A72FA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261230-tc-vlan-ingress-v1-0-80bb9c34e2b4@jamessawyer.co.uk>
 <20261230-tc-vlan-ingress-v1-1-80bb9c34e2b4@jamessawyer.co.uk>
 <179873149148.2435140.8798696780403407074@kernel.org>
In-Reply-To: <179873149148.2435140.8798696780403407074@kernel.org>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PAWP194MB2320:EE_
x-ms-publictraffictype: Email
client-request-id: ec2993a3-6346-44f4-a84c-d755fbde63b2
request-id: 10154da4-a75d-4472-a14c-08df67580476
x-ms-office365-filtering-correlation-id: 10154da4-a75d-4472-a14c-08df67580476
x-ms-exchange-slblob-mailprops:
 JXe7TI5Vt+wYF1Du72KGLTOOts9Bq9cVTOIADIa0/e/2szoHsJyP6+VQOwAkG3VSUPMu5PJXlEFRFbMqdvtVKFcvieRpd8yJZ6QbB+60SU6aVn/zynb+6g9uI/YH6EiYCt+r1575Dvry7uVUdDvLCU0XVdb05ZZHFg2QjHKxa8Mt+OYOn3wBM95eO1AqUKtZNLQ+wUS2sSv54rXFL3XLqMPyHf6ymTLyEoQMz8Q8t66Gdv0FV9Aaa8R+dgKJJT6D7n5y8Z9owKu3eh3EymOlT7yRfgbBUN32eEWmUOhijB5kqa5qTXL4b47/LsTQm5yyOb7GRTJlwJ+JhLhG0ghFTFvW+Jr9JYvmdlM9m64YKiPpugegYpUb5wIp0GwV8SRKOtXU45T/gB5IjACyixhF79zgRMbQpZjw3+stExlerzOxor7tDiCp5z3/xbOt1IA6RCZb2z65T1eZ98rfuOmKP/fZs8k1odztmEVkvI0dv4HdAGmKe1aP+4bLQoARKV6BKYWFFv3Gl1Ta95mmVrqJEiqdH8mvhl6KhOWrvdVVWWTDg3UP2G0eNKHCMFRjTqjBDVP8p7SKyzAY1HfNBoJJ9uowNWJqLKIHUvAxnyRCxmrHToXnbBqnKroZ74WGU+WasS5pJBWRUJxjbqwagswzu+2liOmtgEkNiWq3bn56Ft447F0F1ltYtTh8cFLASV2+yQTqfkjc6bDneLM1WfDdETieW3lFyVNVhhkGby/D1ow=
x-microsoft-antispam:
 BCL:0;ARA:14566002|8062599012|8060799015|19110799012|31061999003|261223233016899003|51005399006|38102599003|55001999006|24121999003|24021099003|25031999004|12121999013|37011999003|15080799012|22091999003|25010399006|440099028|3412199025|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?Rm05blAvbjgxVTRySkNqQTJ1VFZTUWUydmZSMVNKQUYyN2srWjVhemNyQXZG?=
 =?utf-8?B?cEhYSVpGUWh0QVJqSEI0OVVScTRTb0R5Unl4N0ZRaUJLM05EbzBiZDVzcjNY?=
 =?utf-8?B?L3plcWtUUEtaTEljM2EwbHNDYVZ1MG1hQ1UzZk5mek5rQ1R2bzZmOFVQYk82?=
 =?utf-8?B?WDVQL1p3eGxoU1haV2VqaEFSS09jVVoyUXFwbmpFN1NHR2k2NHFZMXJFMDFz?=
 =?utf-8?B?Z1dOeHZRWTZ2WkR5TEZLRVVrY29HUURUQ0xYT1VvWEI5UU44eXBGMnJSSG1q?=
 =?utf-8?B?RXJWMENWekh2L0tyaDhVNTY3NEV5MnRYWC9wRnEwcGF6VXJQYjU0MXp0NGJM?=
 =?utf-8?B?NDhmNGpSZlRuc3JKN3pIVmNPYnVxbzgrUjRvQzQ0S29mKzJpRDZ2K1BOUEhP?=
 =?utf-8?B?Y2Z4RFRlaENUMjB2MnZCc21DenNmQUJsV2daejBaYmhBTDd5UWlTbHBUU3Rw?=
 =?utf-8?B?dEFMY3VWTWlCa25LclRBRE1rZWdpUWtXNHRuMVlPNXdtR3lvSzNGN3BXajZG?=
 =?utf-8?B?SE9SSHQwTzZKcnVpb0djRmtkTGN4Ym5sOVdWS1IvMjBLSEMweVdxSVFBaFJB?=
 =?utf-8?B?c1ZLc3Z5YzVORDhVd2xVbmVybEx2UEJ4RmlEL1pjSndkOFIzRW1FUmVvS3pn?=
 =?utf-8?B?MzNZMTBrN0RXaTZzYWRyNFJaS0xUd1ZpcCtDK1g5ejNZaHhFakFYNVFlbzls?=
 =?utf-8?B?R0pJNy8wdXlEVVVXSnhZK2l2T3lCbVFHY0U0V3UrT1Q3czRJeVFYZ2REVU85?=
 =?utf-8?B?bERJeFV1akpWQ3FFb2tMakZaNEE1aC9rcUx2d3krYVlMTTloTmNXb3U2bkgv?=
 =?utf-8?B?aVdCaUsrZTBCcjFuZ1ErdlhqSkt0RnYySDhCN2htM3VzaE1zK3pqVjBpd3ZH?=
 =?utf-8?B?Z2hYdndyaEkvUTVMR0htTFp3bnlGZGgvUWV0WU9KUXVKaStvY2I0SFNXOURs?=
 =?utf-8?B?TndYeXhCWmtrd3ZkSThDd0JHaEtVWXE5aVUyZHdSOHMxdG5ybEhvYjFjayth?=
 =?utf-8?B?VkJZaVNoMURNWGlNK3ZubWZDUkorNFJlZVNzd1l1TU5IVVFaTEYyRGRNbnox?=
 =?utf-8?B?bUhNOWN4Wi9QSlQ3Q1YrUXZsaTlpaEc2aElndDMrMC9pcG8wbGZSeURmZGp5?=
 =?utf-8?B?eHZMUzE3TzJtTEZRby8rV2xjQVBoWWZ2MmtuMHhLOGhHczBnWWp3VEg1Vk96?=
 =?utf-8?B?aXl3SGtTM2lEVURYTFhSKzhCNHlLYkNmUzZWSTArR2haQnUxYmlWYk5QWGFi?=
 =?utf-8?B?bmI3eC80aDBjQlpMeEZDaHN2MzJOQXNJMitoL0NxSS8zUVJEQlQwb04rNDRX?=
 =?utf-8?B?Q0JuVTBiYlVIMEdyQ1FNVEhHeWpPN0xEVmV5T1c0NHk3MnR1UUR6K1U2Qm82?=
 =?utf-8?B?MnZQWWNMcFVsMEtVbHdJUUJvUnpSZFc5V05kWHp0dnhQMlBodzAySmx1dUQv?=
 =?utf-8?B?SjNYU0wrL2d3cWxVUWo4TERTazFTVVhITVNYc0ZGWFNFaFBCejVFbEQ2Y3JU?=
 =?utf-8?B?bmdIakZPY3BrOEpOSU00N0hyQm1qMFBWSDE4Yk4xTFpXSzZYY040NUtrM3Fp?=
 =?utf-8?B?MHZ4dz09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S0FuMldrZVF2aFpWRlZXcEhCY013Q243VUYvcVFpYmNRSkZ3anV6bkpXajBk?=
 =?utf-8?B?NGJuTE9MbEFYcHphdnF6VXIyZmo0UUU4NzZkSU5HNDAydFQyVU43TGVBcHI5?=
 =?utf-8?B?ZVpGUFA1UFA3VlRZbEZIeE9IYmpuSWl5am1mOXZiZWdLYVlvVGh6bmhhaVpQ?=
 =?utf-8?B?MDFuS3p4MGZBY2JBTlRVYWpJZ3RGdUNZZDdrdFFhbis5VmJQdGNkeDBJNHhv?=
 =?utf-8?B?TTR4THJKK01CSkkxbkNIQzRxS0YwZ09NYzYyamZCeEhLYTh1WjMzQ01ydHFt?=
 =?utf-8?B?aldHemFncVZ4YUJGYmd5YlJramVOSFd5d2JqdFpBVmVEeWRJVGlwUWwyY3Vu?=
 =?utf-8?B?MkQ3di9yTVRSTkNrNjRmRzdQRnR6L00vTXNvNWRzN0wvMGRKV1BLWXFoOG1k?=
 =?utf-8?B?UmJHU1ppbStLK3JvQmpRRFFML081UFR0K3VGVkFvN3FnamFKeXZMOHdwWEV2?=
 =?utf-8?B?Und1UGlGMnNmelhJNDNCQjlpSU91OHRMVFhpN2l5b2lmYnRRMi91RUlJNlNx?=
 =?utf-8?B?L251U0VrNnp6OGJpMFlmNE1FOW9JcEtvQlF5UVNabWRxdklXTTVTSW5ka3I2?=
 =?utf-8?B?UzBmcTNpUGk5N0lSKzhtbmVqZVhKWjdCckZUTHBCNGh6OWM5M1dQR1NDWTFD?=
 =?utf-8?B?eHE3Z21pWCtkU1hCK0dIcXV0ZTI2WE15TGE4QzhWOFl0UyswZ3NpbjViT2Fy?=
 =?utf-8?B?SnVhNm5aY25KVlVLRDFaUnhGUnhmeU41QW1nWG1mZXBuY0k5Z3B3aTFNa2FM?=
 =?utf-8?B?LzcyMEJzMHVzYTU1MTQxUVFhMmI0NSt4QVoxUjNoak41enhnRnNsTzFxc1NV?=
 =?utf-8?B?MHBsc1BYQ2J5RFc4dTR1SWFTTnJiQVlLZDR2Z2lrTmY3M2YzbCtmV1c5TEJJ?=
 =?utf-8?B?eFRGWStuN1ZqM3RaSHd6WVhnOXhNNmxxanpOMTdMMlRFdW80cU1aVjFsenht?=
 =?utf-8?B?M3cwaVlUSFE3OTB1dkNqcVZ0bGxCak5mR2FMbEpteGxBNEppTjBPTXNhS0tX?=
 =?utf-8?B?dzdvbjhTTFY4c1FReTY3WFVYQ3cxV29Sck8wSjNNUnN0SUZTQVpWMURYbWRn?=
 =?utf-8?B?azVydjhDZVNoSzBKODIzVnBlY05kNDRERzRXYzRhVUFHNit6ZkgrYWVBcVl5?=
 =?utf-8?B?bnVVeTRNUFpoZDhtQXp3cGgyRFg1cHJvTTlYQ0pMMHU5YUJraElKZkV6N0Rh?=
 =?utf-8?B?dGY1d2ZTWFBQdEdVd0JHNHFicVF3cmNqMnVMcW83bVFhWldkdkNZcDZJdDhD?=
 =?utf-8?B?T2ZxZzFVT2JSa3NQeUxoeG5hMDRBWWM4ZlcvUDhuY3g1Q2RPV3hhcDg4UHJN?=
 =?utf-8?B?WHY3RUU0eTNxbkVGYy83NzBZK084eEQyNDNYdTJMTmNtY1pkZkNzZGxKYUNz?=
 =?utf-8?B?Z01WUWdhMnFzNy9WYnEwR2p3QVNmMmNqenBCcDJnRHVCQXBMNEt6cjdOUjZQ?=
 =?utf-8?B?dS85c0Y0cjU2RWtIM0hobEJIV3JucEpHWFcveU4wVUdTUTFwUlZiaVFlNmFB?=
 =?utf-8?B?NFRKTFJNVldCd3ljNE1hUFo1MXNoOWxBSURNZ08yOG43ZEl4K2JGMVhuZEgx?=
 =?utf-8?B?WlNNVTlGSzVxRWZzQ3cxamZ4QS9BRkY0NVNUMENWRTk3TzJHM05MTEdBdTRu?=
 =?utf-8?B?ekFtTEZsNFVhMlFzc3k4NGUxb09WWHQweEFDRmhmdXROd2RsQndGeFJQb1NY?=
 =?utf-8?B?TXV2NENKNFNaKzZsSnNvYnEySDVwTk8xbWFldHlpb1hLS0UxYnBnbFJhYmVM?=
 =?utf-8?B?YURzWkRlNWhXbW1FWUpKL2VKeWswbHp1RGxScEZhUGRjUFZCaXlFY09XUDJY?=
 =?utf-8?B?QWI4MzZaMTBlRkRaMUtmWEtUVHoyNVg2aE53M09WZ2dtT1AyeTRSclRaQ2w4?=
 =?utf-8?Q?xiiNZTnnoSLe3?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3D86D17D24F59E499F3BD2F35E65C180@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 10154da4-a75d-4472-a14c-08df67580476
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 16:06:23.9139
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP194MB2320

VGhhbmtzLCB0aGUgRFNBIGNhc2UgaXMgcmlnaHQ6IGRzYV84MDIxcV94bWl0KCkgbGVhdmVzIHNr
Yi0+cHJvdG9jb2wNCnVuY2hhbmdlZCwgc28gdjEgbWlzc2VzIHRhZ3MgdGhhdCB0aGUgb2xkIGNv
ZGUgcmVhZCBvbiBlZ3Jlc3MuIFRoZSBjb21taXQNCm1lc3NhZ2UgaXMgd3JvbmcgYWJvdXQgdGhh
dCB0b28uDQoNCkknbGwgc2VuZCBhIHYyIHRoYXQgY2hlY2tzIHRoZSBFdGhlclR5cGUgYXQgdGhl
IE1BQyBoZWFkZXIgb24gRXRoZXJuZXQNCmRldmljZXMsIGFuZCBkb2Vzbid0IHJlYWQgYSBwYXls
b2FkIHRhZyBvbiBvdGhlciBkZXZpY2VzLg0KDQpUaGUgY2xzX2Zsb3cgdXNlciBuYW1lc3BhY2Ug
Y2hlY2sgaXMgYSBzZXBhcmF0ZSBidWcuIHNoYW9zIHBvc3RlZCBhIHBhdGNoDQpmb3IgaXQgb24g
MyBOb3ZlbWJlci4NCg0KcHctYm90OiBjcg0K
