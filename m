Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798709295;
	b=yosQWIESWbmFRBEp4Z84HJjVYgySiS+IbHoww0/k15ziuZz6wHnNBUqt/yUbGVfZLCav
	 A3NAynyQXtefb3KCjeGEUzcucw6lPW/mq3QoxiSAsxOg12vSALS6Ank+OpDo1IZN9T6i6
	 qEDZlU0RKU2/iS+jPMBBH6A88TDdhBp2BjSIJDhb+8ptckfjaKf0ezl61ZVRJIFowINks
	 bmn9u3HUTK2YbKnIhVkMY/rRdt/Z3T/w9WXy1t7lmPaU8n7quODSD85sQSmaSztLAGDiQ
	 VbQqUew/mv+9YR/eUJiwuVhISXS43FyWL6nV76DNLKoFHsfTjileXV9dnYUELU2fAXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709295;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=hEdVkv+O9McEvYNiI9LLSuzrg7gPgGVj+ADKfVmbB5I=;
	b=lrjgD7a/80Va97qgYs7oJgdGUaVUBfiAcAxoM4Uhnd65xGADEacRmYp/7XJKGOu5fVuQ
	 6DSxLoMb2/mghi7p2m3KoDl/wSDEONnIhRonvZ4Rp4kqj2JbKgJh/HiSZ8AuHlBjQZNH3
	 Xl6lE2hTjP6o2Jae/VSmXt75xDXog+0Vhy/a9pAmqL78CkLNkmSsgjnyTI4aPLKvSLpyr
	 jy10wgc/WuDS5cXbfwh1/ho3dmL8v2R9tZBE6qUu/sEWOUpWbCfeiuue4cj6qvFZIpt5i
	 ahU+yH0WA9NJOXzIXrXjdYwuwvIPwc6rCmqxBSFHVFoILVtGQTXgFwKP3EQ1JThq8hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gG6TvxiC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.14
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012014.outbound.protection.outlook.com [52.103.32.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C495E606A31F;
	Thu, 31 Dec 2026 09:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C495E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=gG6TvxiC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xlYuE5cJoZjS2GFXdRZCGA5McgrWkQdZv5L9HASDH/LEzti1mT/qhBHwHiktBTKzauJnuskgt+o8XswX3xUCifzwYnZm6TGlPTwLhIa9pD/InGvKtWpvYmp9IdXPMnEDHGQ97T76CKEdWMy+RgKkBKpnPndCrxYmeix7hBZDGwSj+LeO0xMdZmPEJ2ApMWbpjDqSh0LX8S8xbvXBlKgE0FW34mUWrjGARBllOkiYDkinPsjzhOQ6vYehCJghDk42OPb0rMn3YAidyYX7nXmMb2HTip63R5LwVzsjOqpdgpdMrbcrNSe/KRwEoag+MZ6lNKe4aDGtD00h8BDi1GJyBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hEdVkv+O9McEvYNiI9LLSuzrg7gPgGVj+ADKfVmbB5I=;
 b=XCPW3iFIhYdzYdb0CQdwhThLrPA+jJ+5RFwW2qrkkAnrHtwI6aon50V4nBjLD92jQv9edGbMLk0qUgEc/YHTWSC6qsVMcbGmtU0QVWzMGOLuKbNsKEz8EwGqRXU6ap1jkaxUux4sg4+bbmpft/nVszHjZ/7xltZcogqve8IGh6oaHlYH86RQluSpV16hopxgir5DFO1ONUaNAfTaAK/8stXDNoHQQng/LLIIs8VN1BW8ed8fSmInL0mbDO1/ehe82FEXbM0SPdy9gMX5ubZXp5DahGim5PJ071gcs3t/qFsw1xCqkd3x+de2aAV/kaUUgYU8cBwU1yDegBUrFapGDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hEdVkv+O9McEvYNiI9LLSuzrg7gPgGVj+ADKfVmbB5I=;
 b=gG6TvxiCgfhP8lxtsDi8TWKY1+9rAjOwoFTWPQyshBi3zUmQEVBSBHFNuBTJU3Nrt/AAn7pBSNCu9ln+yOiE/07YHlsa9ec8SXduBLn+gfkGt+BRNwUlx8GIN0MPVWDErSph6x8snjQJxkBkeoWgscDLFbW9nmiDjlxEIeeZBjuAK+Z8VCZyLwnK/LVtNsxdJ6JkIr0vpKUlAjmlJq9mS57bH8xO7YT4w1ILN/pebVpk9M1cU3NHYu0XNMlW3+N0HnghiN/LfmIXulrxFyh80BR+GAR0NNUAmUtTnWwBURp9FRMqPrweXwYoCe8KbG8yl+TgGwdRNHCL/6Gv0r83mw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM7P194MB0802.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 09:28:10 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Thu, 31 Dec 2026
 09:28:10 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>, Thinh Nguyen
	<Thinh.Nguyen@synopsys.com>, Haofeng Li <lihaofeng@kylinos.cn>,
	=?utf-8?B?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
Subject: Re: Please backport 44969e9a46ff (usb: dwc2: truncate PIO RX FIFO
 reads)
Thread-Topic: Please backport 44969e9a46ff (usb: dwc2: truncate PIO RX FIFO
 reads)
Thread-Index: AQHdmQYTDanNczfoK02g9Tt1/FFmFA==
Date: Thu, 31 Dec 2026 09:28:10 +0000
Message-ID:
 <DU4P194MB29719475219F188F1726A87CA72FA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References:
 <DU4P194MB29716C3EB2234B6C052323B4A72FA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
 <2026123108-aim-chef-0334@gregkh>
In-Reply-To: <2026123108-aim-chef-0334@gregkh>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM7P194MB0802:EE_
x-ms-publictraffictype: Email
client-request-id: 4ad6046c-d461-4944-8909-88167e13664b
request-id: a806286f-15ea-4d35-0c65-08df672062ec
x-ms-office365-filtering-correlation-id: a806286f-15ea-4d35-0c65-08df672062ec
x-microsoft-antispam:
 BCL:0;ARA:14566002|15080799012|25010399006|51005399006|12121999013|38102599003|261223233016899003|8060799015|25031999004|24121999003|37011999003|19110799012|31061999003|8062599012|22091999003|24021099003|55001999006|40105399003|102099032|3412199025|440099028;
x-microsoft-antispam-message-info:
 =?utf-8?B?Y0VqTmFwVTlKTk04VTE5S2hzdjZlMjFzTnppSENteXpyeVVTQmVXeWtSZGpL?=
 =?utf-8?B?enVnWDVic2pteVMyZFd6dCthakhQNmVHNVBqZnYwY0xZQlpzemJncFdNampR?=
 =?utf-8?B?VFdVTmpmR05NRmF6TndSWXdaODNQcmsrS0dkRkZwcVM1cHJoRThoaGpnTDRx?=
 =?utf-8?B?RmovRDlYQ3JWeEFjdWxENGZwRGVzajVZdDV3WVpjbkZ0bTFPUUFvQThLVnB5?=
 =?utf-8?B?b1ZLVUFjcUVaMTRQdW9zUTFnUzNJZWFOa3grTlBycFZYTXR4M2ZxWUFHRjVt?=
 =?utf-8?B?bW52cVNjSnNJMlFFdEMwKzVuZ3BzdUlCdTRxaThsZWxSN3Y3Z0NpN1Z5QmxU?=
 =?utf-8?B?bG5YOXRWZzRDVWcreWh2U05UWGtwckt4MkZzWDZIRGptSS8yN3RRMEtaSUV3?=
 =?utf-8?B?U3QwM1JCUXZXdXhPa3FyblVZbldmOUVvalF5NTNuOUl1L1FJZ05WS2Z4TWc1?=
 =?utf-8?B?TlVVWTBHa0RHcWx2OVFhdThwMDhJZTVwek1LcDBZMEZuRGxlQ0NFRldZb0Rh?=
 =?utf-8?B?WkMwRzJNOGYrRWNjT2swY3I1MllqRUxoaXdvSjhadDY3MnhuK0wwc0p6bmt4?=
 =?utf-8?B?NGVndGpMV2FwcUg1N1RQYzNzSHhUSm5qQkkzM0JXUVpxeCtSMExKZmZIVCt4?=
 =?utf-8?B?cFFHZWRSeHlKdVlJQmpaMllaUmpMQ0dCeVdnNklyaFhjTWZQN2tUNEZVQXFZ?=
 =?utf-8?B?NW5JTkVhdFpQR1l5NGNwRnorREp2aHpkSlNHRFFJWmhzemJreGlWMWVCT1dP?=
 =?utf-8?B?a0lUZnp3UkFpQ3BTaVhyNzBFQ0pjUzJEQjBqQVVBQmhvSmZDSUJJQWQwNjB6?=
 =?utf-8?B?NWpxWjRZb0g4cjdKNVZQOStEODZZRkpGVnVacmNMTmNKZFNuTkhXNVVDbHBz?=
 =?utf-8?B?dDhSQ0JYVTRPNUtaanBhd3dyeHhxYnNaUTFrK3FUa2xCU1Zqdk1oU0RTRzRF?=
 =?utf-8?B?VWVxamszRTlrcFNDOWtXdWx4VFpJSVhmUVhlcU1ISHYyV2w5V1AveHREREl2?=
 =?utf-8?B?aXYzak1rR1NTU2xLQUxpZDRjVllOd2kxb1VLbm5iWFdmTE0wd3Z3clo4eXFm?=
 =?utf-8?B?ZHJTSWx3NEkxR291NjBiNk9SWWJ0bWgxcEcwL1dxYUIrNWxYcXFJYnJUQXJQ?=
 =?utf-8?B?WkJNSXAvcjZuc2ZNcU1La3FFL2thMm94K2ZDa0RHdWs5Zzd2YXBSV3hXNVp5?=
 =?utf-8?B?eUZpWVMyUmJ6b1krL1A0SXlqK25QSWVWR0U1L3NTT1RuZlZMV3lPUVFEbExV?=
 =?utf-8?B?VU1oN1lMejRZN2xJT3ZwcVdneDBLYlRXa3hVK0ZoZlJ3MmZuVXc3NjRHY1N3?=
 =?utf-8?B?QjR4V2VOS1hQa2JzaUw1VE9pOUxWMXltaFgvWVRnQ29lTmMwUGdjcEhDVDBM?=
 =?utf-8?B?U2N3NVN6bW50RDBVSGs0Sks2VlE2aFl5OW85NmpBTS9uK1Jia2MxVjFxUzFz?=
 =?utf-8?B?ays5RGwvVGhyY1VmeTdCZTNqY3NoMTJLNm1vTGh2K3MzT1ZXbmU1TXUyeFE4?=
 =?utf-8?B?QnhOMkxvMXFPa2pqT2l5RHZkTG16ZVJ2UHRtRnZlTnRMUGZ1WVNXRW9NcGhD?=
 =?utf-8?Q?ncoLExN8QPI2o3lU1vpm9fTVQ=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NTY3NSsxamNXc3NmQTA3aTVwYzVROGRFaHJOcXQ1MkFjYjJ1MTN4LzkwN0JI?=
 =?utf-8?B?N01aVFlYdHRNaVFnVjdaZU9PWlZYYlpHUEJTVXlKYjhzem5KbDNGZDd5aDJn?=
 =?utf-8?B?cjNObWJWK05xSXQ1MjdmR2gxYlcwOStZQjZOcXd4a1V2dllxOGZsZmdJQlJY?=
 =?utf-8?B?UWZHYzNTZFlURTVGOFpzQlFHMGQ3dVpOM2pLcU90bnQ1Nmdwb1VGMFVtb1E3?=
 =?utf-8?B?MDNrZ1kyVnVneUlLckFXOTIwTEJDTEJZR2c0dWdzR0cxK2xFL3N3UUNlcUNV?=
 =?utf-8?B?UzQyTFRCMkJSU1I3NTdlb2VIWDJ0SkEzZzVQWWNIaHg0Z2NnajBvUWxIRUgy?=
 =?utf-8?B?UU4vR2xkdW5ndkdsNHFmQXdTdHFQdXZUNWtrdXVyMHovMUp0bWJMQzlzbnRu?=
 =?utf-8?B?N3ZmNG05RTVlSExWUExQak44U0wvajhPVWFUWHd3WGZoVEhKUGN5c3NaSnFS?=
 =?utf-8?B?emRxSERuMndROG9jWHlnNUpmcEtHZFU1VDIzUHVqOEg5b291YmZsRjdlUlda?=
 =?utf-8?B?TDFoNkNqTzViY1o0UldiUTQ3MmZ4SzQ0ZUJGbTF1TVZESlNLaEJ2SGNDM2dh?=
 =?utf-8?B?eDk3NWJ2WS9zNUVWQTBoZmg2cCt5WUlFZUxHYWlrWHJNZW56WjdXRHlQeFB5?=
 =?utf-8?B?NlM0S1pYaHJ0OC9qcTg1djhqU2pNc1NMWmFwWFNmc3RlVlFRT3d1NUJVQmYv?=
 =?utf-8?B?a2VGWmJ4cDF5NW5hUXltOE9ocE1qZDVvcFpxTDFLSWlSbExmWXY0WEdhZUR5?=
 =?utf-8?B?VFZ6TjNqMlBVWmMvSUNPdWFOMkRSVS9DTGVCVWZaa3p5NHpjeTdnaVRVbmFv?=
 =?utf-8?B?ZFFOYjcxOW5GamxqYjk5UlpZbjBjUTBxTytkRE9uMDRIRHk5Ymh0L2xPSnJG?=
 =?utf-8?B?Ymd2RVBlYUtVN09Cd25pVHJJeUFpcHZjWmdaM2lGemdrV1RybDRmVGVGaFhR?=
 =?utf-8?B?WmtLVFpUUVh0T2NhTDMyeWdHMGZHOWlYZmdhMTBtMmFPWkZ2a2QybDZMVDVQ?=
 =?utf-8?B?OU0zV1FZZ08zK05oYWJ5RlVpUmlad3N6RHo4ZXVkZW8yY0V6b0liK3Y1K1Mz?=
 =?utf-8?B?LzJ5RWdsR08rbnkyYktzMmRtODFnbWxmbHgrVEwxWWFITG9SZUdsaU8vZXZu?=
 =?utf-8?B?VWhBZ2FtRmFtTnZ5MWp4VU9HdU1uRjUxZEhVcEkzQnNqMjNtQXdORFBNZ3J0?=
 =?utf-8?B?Si9mWk00M2tGdncwOEd2SStHOVo2a1dyK0VybjkrVVZtdzY2RURSYkFEbi9J?=
 =?utf-8?B?YmJxMlNWZzZkdGtwbTdLK1Q4ZlBVekFPWG9kazBQQ3I2UWNldkMyWWs5dmdU?=
 =?utf-8?B?YTJPNTQvdENsa2RyaEsyWXE4MlVWWEhkNnVMS3RKck5LeUlUeDIrWXhGNnlO?=
 =?utf-8?B?Rm1CWnVwRUo0RlFGYXhVZ29kMXRGUXNYNDlLekxnYzBCTGVDVVkyRVpTd0ZL?=
 =?utf-8?B?bkp1WVFPV1ozTDBFdDZPNGRBeU9iWndyUXcvWGROaCtadGFrSFMxd3cxSzZu?=
 =?utf-8?B?SGZNSU03V1hHUnpxbkVjWXBSMm1oRjU5QWJPY3htcjZHWE5EL1J5eGVzSzdn?=
 =?utf-8?B?S2hFdEMxbkZzTDVNMTV5bndHQUxHMlVTT1BGU01VZEVlMU5LVXlVeVlyblcr?=
 =?utf-8?B?VzlCa08xK29ldFJIZHZaVzRBcWlJclVSbVlpc1FtOHozajdoVTErWkpWSS81?=
 =?utf-8?B?WWhjZ051eGNoU1pTNGF4ZzVxVTVyR1hFUkpMMG9iaC9hRC9FZmdXVWZTQzNt?=
 =?utf-8?B?QXV6NjhIODV2b0gvQU9UUWVCN21wVk5jRmJxcFNrejZlaDAxZHd6WDYzOU02?=
 =?utf-8?B?bVd3QWV4UVR2RGlXaGtESFZVZW1zOHUzdFAwOGZWTDVhdjVOc0plR3k3TVNG?=
 =?utf-8?Q?Ogay+gKWnGM0e?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0046BD2B4927EB498C524CCDC73E4893@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: a806286f-15ea-4d35-0c65-08df672062ec
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 09:28:10.5770
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P194MB0802

T24gVGh1LCBEZWMgMzEsIDIwMjYgYXQgMTA6MTI6MjJBTSArMDEwMCwgR3JlZyBLcm9haC1IYXJ0
bWFuIHdyb3RlOg0KPiBXaHkgaXNuJ3QgdGhpcyBjb21taXQgYWxzbyB0YWdnZWQgZm9yIHN0YWJs
ZSBpbmNsdXNpb24/DQoNCkkgZG9uJ3Qga25vdywgSSBkaWRuJ3Qgd3JpdGUgZWl0aGVyIHBhdGNo
LiBJIGZvdW5kIG5vIGRpc2N1c3Npb24gb2YNCnN0YWJsZSBpbiBlaXRoZXIgdGhyZWFkLg0KDQpP
cmt1bidzIHBhdGNoIGhhcyBhIEZpeGVzIHRhZyBmb3IgNDQ5NjllOWE0NmZmIGJ1dCBubyBDYzog
c3RhYmxlLiBJdCBpcw0Kb25seSBuZWVkZWQgd2hlcmUgNDQ5NjllOWE0NmZmIGlzLiBJZiB5b3Ug
dGFrZSBpdCB0aHJvdWdoIHlvdXIgdHJlZSwNCmNvdWxkIHlvdSBhZGQgdGhpcyB3aGVuIHlvdSBh
cHBseSBpdD8NCg0KICBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KDQo0NDk2OWU5YTQ2ZmYg
aGFzIG5laXRoZXIgdGFnLiBUaGUgbWlzc2luZyBjaGVjayBoYXMgYmVlbiB0aGVyZSBzaW5jZSB0
aGUNCmRyaXZlciB3YXMgYWRkZWQgaW4gNWI3ZDcwYzZkYmYyICgiVVNCOiBHYWRnZXQgZHJpdmVy
IGZvciBTYW1zdW5nIEhTL090Rw0KYmxvY2siKSwgc28gYWxsIHRoZSBzdGFibGUgYnJhbmNoZXMg
SSBsaXN0ZWQgbmVlZCBpdC4NCg0KSWYgeW91IHdvdWxkIHJhdGhlciBoYXZlIGJvdGggdG9nZXRo
ZXIsIEkgY2FuIGFzayBhZ2FpbiBvbmNlIE9ya3VuJ3MNCnBhdGNoIGlzIG1lcmdlZC4NCg0KVGhh
bmtzLA0KSmFtZXMNCg==
