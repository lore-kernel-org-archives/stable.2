Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=91.207.212.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515301;
	b=0wqaF283kU3B484IJdVWKMNUTSkbJ173l1DcOfhPorZqKijblw7zpeqfgvqNl49xvwsc
	 4+oDphLd1Gwrv7305eDFgk91blnOn6tUjDZhVmlNUqhlDL3mJsBcFn8kruqoik0SnmZ2F
	 7NYrS5hRkViy3mBILGmy+Sjz6/W/YrPkA3jXWQrInfQmmpNPGTLm8O8pOmLqdY2LVr8tW
	 JxW5Tu3lNImcLo6EaNX3kJpQP5gnHgDfmTN8XK2O6v9m03UurtYfE4jhh52iT4hrAKOsk
	 i1FEvwwYqwjlCqPpmsPzJdJvKmHo50Ftr4R7yGhb9JjCLtf2RJOsvjj4wYisObbXehw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info;
	bh=xANMURnZJRem8PAEHax5Bm/zbK2Re9jHJX+vWJq29Lc=;
	b=wj5CkNyA7dnJJ5Ryeb33tzoy/Dwo2tfRgyg8y8hs4FLkzW/uOtckTJ/scN8Gj3yBo36R
	 UXqWGhyE3tCkzxmc9vJZijpjP+5Q6D7eyFJ9rfeICvRfrnBxHtVsevQPbWlHp9wt/y3WB
	 OSQdeSn39izhJLiWYF+UvFLxLkt5o+5I5mpnKR8lZskaYCELI5X050LlsEwx3TQWXmbh4
	 cmPskLKFMPUDSLOWHR2CuJTsW0StVX8fWxTBuUvMfd/12gpTycKiUdZPrvywTl3dSgR1a
	 xZl9QBO8rJKy+nDgLvMnQ5eAroiBNpm7Ek7i7oGk1yuPHktwUgq+DCeiw8TaX9C4GNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=imgtec.com;
	spf=pass smtp.mailfrom=imgtec.com;
	dkim=pass header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=R7z6fHUT;
	dkim=pass header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=nZFrGq3Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=91.207.212.86
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com [91.207.212.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF0A2606A31D;
	Thu, 17 Dec 2026 13:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF0A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=imgtec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=imgtec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=R7z6fHUT;
	dkim=pass (1024-bit key, unprotected) header.d=IMGTecCRM.onmicrosoft.com header.i=@IMGTecCRM.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-IMGTecCRM-onmicrosoft-com header.b=nZFrGq3Y
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
	by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id 6BHCg2Bp1791693;
	Thu, 17 Dec 2026 13:47:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
	:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	dk201812; bh=xANMURnZJRem8PAEHax5Bm/zbK2Re9jHJX+vWJq29Lc=; b=R7z
	6fHUTbXEWPQLmROov95Kg+VUsW49eD9s77hVHVyjxHF6kP9KS6MaDD3xZ6Bwg0IL
	LUwzeeM36krufuxidnDdojnd7fKJM3PcnW6xfPkuIQllUKRKq0FsMVCBm8ZFx85O
	Jt7gwGArkU0OZlmt/2HVN9rTaylWX0GSac7VD6m1W3wXIUii8Wxp2SVEzCa21ius
	lfEX2j1Yn/pHuEl+jQR+m/zt8XdH4/wVvMuIne2AK2crQkcPjdeB+ICrrgtwgH7f
	BiaA/FujMfIpPRYrS4jqkzSlxGvWrRsBPB2RjWtJ+GO7RLaiw4HSaBRJ1nQMZAyj
	rri4Obq0jv58rQ3DVqw==
Received: from lo3p265cu004.outbound.protection.outlook.com (mail-uksouthazon11020091.outbound.protection.outlook.com [52.101.196.91])
	by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jgwdwm83k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT key_exchange=secp256r1);
	Thu, 17 Dec 2026 13:47:54 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ydqUMhPVTa45CLbBqdFVHqp/It8JR0/TTCSLBwWyvBSfjCGsjSrVvWPPB7ZmPn3Q7F9Mc1auY3mJi7ErlnnbFSl0HrX6X27WP3+ciGqkl+sUtMpyuTbFJIJ7OljNPYbZpvudDGg6bG20blkZ+xMssNi/LwDQjP2B5teahVftp8r7y4umv6BtBFw9Isut5bpyOjcXxbbPjXCvzsFB4kYhOH/iuvhrYJj3esUzqCgthxM745EwZvE8rOD4sLF2vtdN7WHV/ZTHJD1hS0b1C/xEyhtPZAIftA8FXPXusg8Gdyk+7ybAVipY2BE8Lkf2NuzlHD7UghTosYgeqRy4V1C0tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xANMURnZJRem8PAEHax5Bm/zbK2Re9jHJX+vWJq29Lc=;
 b=w0TmHmbdNAGkXWlRPiy0g9ISLrXWUA+eSOi/314s15ioPVD74l3IPtGBYb25ZroAI+UvCbO6mo8WkkI1Z0lyIyBmomIbir8gkqelErnoBa962IvCasfgRlcQhMZxOt8XpJrDMOAuf2NhxaCajm6FkcqHLc7nnguWphB6XjwY1FcnwwnISwOsybCraMqLIAD8usJ/VuImA2pFohsTRVKHuyC6eQ/aRjQ8GQUUvUAsOcu9XMA3VKU7SIxQ9do7M/gM1OD/d7Yar8aJ040nrliEA+FbravqqYO0aUajjXiGn/NR82AfSs5sMRm6NEGxILEUPoQ+eqQHQq19o8TqImwUfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=imgtec.com; dmarc=pass action=none header.from=imgtec.com;
 dkim=pass header.d=imgtec.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=IMGTecCRM.onmicrosoft.com; s=selector2-IMGTecCRM-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xANMURnZJRem8PAEHax5Bm/zbK2Re9jHJX+vWJq29Lc=;
 b=nZFrGq3YzSK2huroSUX1jxLn3b2OYj0DobDAWSzEezIjHNjhHedbE+T5VsVHnL9m38w9NZwKspDhm5h0AFcyHwveQBP5By6hInsOVRgEaZs0Vfmr8ZGy3kF4cfv+N/nF5jJzYDujJ9WMhZtHWV7dFf8exKwfKmjT9VZnP6mB4OQ=
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM (2603:10a6:600:4b5::14)
 by CWLP265MB5163.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:15f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 13:47:51 +0000
Received: from LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722]) by LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
 ([fe80::6b99:94f7:a14f:a722%4]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 13:47:51 +0000
From: Brajesh Gupta <Brajesh.Gupta@imgtec.com>
To: Luigi Santivetti <Luigi.Santivetti@imgtec.com>,
        "opensource@mtcoster.net"
	<opensource@mtcoster.net>,
        "tzimmermann@suse.de" <tzimmermann@suse.de>,
        "simona@ffwll.ch" <simona@ffwll.ch>,
        "airlied@gmail.com" <airlied@gmail.com>,
        Frank Binns <Frank.Binns@imgtec.com>,
        Alessio Belle
	<Alessio.Belle@imgtec.com>,
        "maarten.lankhorst@linux.intel.com"
	<maarten.lankhorst@linux.intel.com>,
        "mripard@kernel.org"
	<mripard@kernel.org>
CC: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>,
        "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v3 0/2] drm/imagination: Zero padding field check for GPU
 info in dev_query IOCTL
Thread-Topic: [PATCH v3 0/2] drm/imagination: Zero padding field check for GPU
 info in dev_query IOCTL
Thread-Index: AQHdhuYd5wlMH0GW1EyBqk0f11/L/LddmMwAgAOz0IA=
Date: Thu, 17 Dec 2026 13:47:51 +0000
Message-ID: <ccdd9e236bb5223d0f568f217f322fd4f813a8bd.camel@imgtec.com>
References: <20261208-dev_query_ioctl_fix-v3-0-faf5c5fa4cde@imgtec.com>
	 <a2f9ad51ab3fb9f8829cd72ba549b690d30dc281.camel@imgtec.com>
In-Reply-To: <a2f9ad51ab3fb9f8829cd72ba549b690d30dc281.camel@imgtec.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=imgtec.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LOCP265MB8661:EE_|CWLP265MB5163:EE_
x-ms-office365-filtering-correlation-id: 416426b1-f841-4976-77a1-08df5c4457d9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|376014|7416014|366016|1800799024|23010399003|4143699003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|3023799007|261022115727099003|38070700021|18002099003|22082099003|56012099006|261028144727099003|261102123227099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 iBqzwRnF+7YiznYcp50i1BjDn4y7xf/zDO3FphKroGFPqOarwmwSIGockTdBL6VGawRWZLSoFR7tQTe+9eUI70u4WMDhflNXZLVgGZDDReiX0w+SOkIOlyZV+PxwB8f00zoRWbu6aQcEjoDop7F5K/pYDC3nP32zpKaBtKJYycnNikY21YREQX3TbTljmX3FXYLlkP6VTSNyWumPnP8DgyfZiq40vD/Uka9fIl10sY7H9S4EuNca/5Po3pI2ot30z6UIC+ebw2YL4KZ4oSqsPcVOkk78i5S2opjBw3AmeDFM34JQKfZxGC53jcksWrLEtQmbU5ClaDV1ctm9FPbj3tVyGQ2WG3pWyOTYVw4q+kjGLfMqQ3l74e085nAZcT7eQxLvM663pT9gdf+FJKsA1/ZjGZ4FhmOs2gPdgpVRR2kRxxBhfuQDI3R2GGWS/+nEBk0FqUbn8SipyYOa/xrcPbMBkaNqmT2qgj+pUFvhmWgOCvl2WCRO2Q4Qhp1igMrOJua78wQ51HJNLgQBxwODmCB0CGDEiYs2yK3mAZnYEaiVPx/77sQgh9znJiC/itUjzMfRwohL9vCL8ODfmrbv3DKmcjB7GJ02v8KTr9R6q4u2ZyWYIRYwspbBo1ylIRF0+9Nn7J2GMALZn5BoEdVcDz/hXVrRAlSQxSfTM2GGSaI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(7416014)(366016)(1800799024)(23010399003)(4143699003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(3023799007)(261022115727099003)(38070700021)(18002099003)(22082099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b2NHRzJGMCtmdzE5WHd0c2J4dXRNYkQ4YTJXZkdCeHl1OWRWZ3pVM0Z4ZzlQ?=
 =?utf-8?B?TVpqeWNHUEhwaW9meUFwY0NzMXpxWm1KSGNROW0xQ2M2UkhGRS9NVEYyZmNQ?=
 =?utf-8?B?VU5yQk5RbnFjT1oxTXJlS2hVUXF2QUhtRkNyNC94MHNUODVQY1JTYlUxdzA2?=
 =?utf-8?B?bFJBYTM2N3ZLUExndE5WazFONTZnNkVMYmVoSnk1V3daQm11TjFaS3ZBNVB0?=
 =?utf-8?B?c2FCM01melpOamxQckNiNFBqZmhuUHVrWk5lTGpHbmNHN0x6RGJEVDNwUmpU?=
 =?utf-8?B?TnVwdXNQUEtLQlM1U1lnWVVFQm1ySHBmQURETnZyVEdMUDdaRWFwR0Vndm1S?=
 =?utf-8?B?S3NzdW9SUTBQRTlJMWgvQjA2R3JaWFc5bFdObEpldFljeHVSazNia1V5SW11?=
 =?utf-8?B?ODVzZ3N1bkRSRi8zcGF3MW8rN010ajhvek1HK3FTVnNiZzd1RUR5NXlSY0c0?=
 =?utf-8?B?Zkt3dWovMElkUkVYWlJwSWh4WEhVaE9raGVqMjFtMzVlMDhkKzcvVHpOSUdh?=
 =?utf-8?B?TU9xSzYxcHJHWG4ySzYrZTVhb3NDODJCSElFajg0dFFJNkVCSzFxNkdNNk5K?=
 =?utf-8?B?SnErL29DU09lNWpJN3hBaUtkRysrVEhtZ3ZRdUhJYlo3K1h0K1p1L1FQTU93?=
 =?utf-8?B?dFgvVFpSd2plWW9iS0hxdHRyYWt0dXZCWnZQSjFoM1p4ejZmcmtRS0VCZEJF?=
 =?utf-8?B?K0pQNVM5aWNldVNRbmpsKzltcUIvWFBBaklaWTNRSkxsQzRCUkZ5Tmh2Zkgz?=
 =?utf-8?B?Q1dpUWE3KzhBZEMrcWRvZ2Q5Q2R4YkNxbkJXVHVjQzd6TTUrdUt5M2U5UUVa?=
 =?utf-8?B?OCtiSlhiY0hzcGxiQVltVVhWZCthWGgyRmNYQ05uQXdNNktwY0R0Y2t2Umxs?=
 =?utf-8?B?aEpuQ0IyK3ZaVVF0Y1lleUZrVWV3aDBTTmdKR1ZJaU1LV2dpQnVZakgyRzgz?=
 =?utf-8?B?YU1XZTB2aExha1pibGVRWnh6OWVPSUI3ZUcyRVZXeXBmYm9mRDFPMm14SXlM?=
 =?utf-8?B?MmZyUUZHQnI1Wm5uWXZRMW9tcUt4bDBNZHZsSTRXSTJ2QVkzcmRUSXlqcUoz?=
 =?utf-8?B?a0M2SXk4Z0hGR0ExOWhCeHcvdTRiaGI2T2xWVmQyRUhWb1F3TTVPZGJUYXlt?=
 =?utf-8?B?enZQcGJPWVMwRnROdFJwSmNmTWkwa0o4Q1JOZDROSGVQVWlXRU9adWYrdUxC?=
 =?utf-8?B?MjJkUlUvNldWeDNOQmpQKzZHYTZvN1UwV3BhS0NGNTVXMGFuSlJkTHYxYktP?=
 =?utf-8?B?V3h6d3ZOVTZYcnNIMHRiYjVyOUpiOEI4elNiZ2t1Nnh1aElib0NzenQyUm4w?=
 =?utf-8?B?ZGFjcG9HNG1uMGNSTXFJUWdNVjRDS0dxT0lGdm5JSlRNTEZBYkVwWlZZdllO?=
 =?utf-8?B?UTFXR1F3V1VkZEtyODJmT2szelI4SGQ4SnF6d2lYZlYxZVhiamVZMXBQdk9n?=
 =?utf-8?B?emJ1NGFpOGNXWHhLd25YKzdiUCtmL09Ea0g2YVp3VTNkOG1Kbzl4NUVNR0lK?=
 =?utf-8?B?aGtlWS82OVNyOStOa1plb1FPZ3F1OFB4QmVBWUg4Y3EzRDlxZnhTU3JWRVI4?=
 =?utf-8?B?V2dQQlJCbEhHbG02NlhvQjFQdFBJTDdTZUVwZ3FBRUxvc2hMMUVkM0dlbG9H?=
 =?utf-8?B?WjBNWDUrQTkrUTNya1pMbjh2N2hGUTRTY0lETEhLRHllbEdtbENPNkRHSUor?=
 =?utf-8?B?TFA1OUxlWFFKMituSXFqT3dMMDRPRmRxanFSbnRVZ2ZuWlZjTGcxUlRyNlNa?=
 =?utf-8?B?cmtOYmJETUZ3NFJON3hBVFBlNXNOQk02OGp6TmVzelNhMjhudklLejRETENP?=
 =?utf-8?B?ZDBuUXdjc2NwdHpNN3pjNnVWOHZLaytjMkFBaWttVUdFc2dFTTZOMk9ORGtB?=
 =?utf-8?B?NUxXVFdRbkxhNjBEQytMSlNoR253a3FPTG1OY3lNdXN6djZCU3BFdjFGY3Bp?=
 =?utf-8?B?RXcwdHd3b2dsWG1yc0ljNkFoRVJIMEpsTW1laGFuYWdYL1VHeno3NXJsdktM?=
 =?utf-8?B?dG0zbmRBU2VnbndYTjhSUFFpdFZsYWJZdVA1VmhVRlpJbkdYbTBzdnQ0SnZS?=
 =?utf-8?B?bC9RZU9QM3lVanZaS1pLRFozdGp6c0NiWGVpSnR4eEF4bmhoenI0OHJjSFZo?=
 =?utf-8?B?SktmT3FOT2FNRXRjRWN1ZVFUbGVHMWpnUjlmMWtxRXBKd1M0VjJ5TUZTTUsz?=
 =?utf-8?B?dGVqVDdyMlRpS0xwajg4RUdCU0MxcWZuMGI0ZlkyeWlQblpXU2ZTZ2xNdURG?=
 =?utf-8?B?MnpQRUUvblRJOE4rUjZMdG5HV0VVMWdVZnlsM0Y4QjFVaVJxcVVzQk0wa2tr?=
 =?utf-8?B?cHI3M2lFVkdWRzdrWllTNjZjakNENzBEelhVTklTOHJUN29mdnJSUUR0TVAz?=
 =?utf-8?Q?sGu2fpofwPpMWvd+Ox5c+zXWsoK6+zouV21gBPf3o+Ph/?=
x-ms-exchange-antispam-messagedata-1: ioAQOafEZMzGRC398eCOu/rcQsKp6MChR3Y=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7E378595CFA9DC47B58ABFEAE04ED0A8@GBRP265.PROD.OUTLOOK.COM>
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
X-Exchange-RoutingPolicyChecked:
	OrrzIVaERLRWpgC2P9x4ziccTCe4yA4A5t80IN71QFoB5Az/Lf61xnuPu2opuTZbarjqoc5h5Evuf0tRTRZVb7FI++oDpNBzHrs5b1dyNsb6CBoMMeHGG/lN3ksowWntDZ6XwjSseSeF8ufLjP4vfvN5rtQx9ytZ/lJEl6mWCoX+fh6ipRM1aauZ+3wrtCXM0hnJJKHs7fvTNVYgmavfUrsygZYRbYIOFYAZ1IWtsIMZxdNZnhQWAWKS+FQecbsIN89KtnDvReXRbutZfuL8eZZSc0/MhAfS4eqaQGCHO/ZhmZx288TZ/4YxJLCARBM/lOXErHbYlL+6P2sAY/mZOw==
X-OriginatorOrg: imgtec.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LOCP265MB8661.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 416426b1-f841-4976-77a1-08df5c4457d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 13:47:51.0959
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0d5fd8bb-e8c2-4e0a-8dd5-2c264f7140fe
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 51esoSjWN4WseIFC26x4lCHI5ks8IjA7GrtpakA+QS7uNI++8zMiFYZM3V5Yf6AT9XQGu/LsWCG0NkXRXKsrl/FyKbkTokeAAfHK1I1EuN0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP265MB5163
X-Authority-Analysis: v=2.4 cv=W6+txhWk c=1 sm=1 tr=0 ts=6b23e80a cx=c_pps
 a=DQ4dKxg0ONJ0l4AD5Jg6qw==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=NgoYpvdbvlAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22 a=bC-a23v3AAAA:8
 a=r_1tXGB3AAAA:8 a=A0W95TzRR-tK1P6Jy7QA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-ORIG-GUID: U_UW7moeDhFFbcjFTUOq-2eydKUBcl_h
X-Proofpoint-GUID: U_UW7moeDhFFbcjFTUOq-2eydKUBcl_h
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX90A6pUHZLeqV
 vQYm10PKhJSsKqpBMW7jvnPiU4xEkcXVKex+AarRRX0iS8GkA/wtRwmH1HQkAvATZ9mLvbmTfZO
 /vwJrThwUl49VNhp6d9wAykM6vtaHvJ8OjPKssPKOyI1vthgLrgv/MjU/2R23wSuTjDVpbUt971
 JAKnKpKYBJmNClewqsfbvIvLu8614xDcBgfR6O+Ff0as7jh8QgCdOW0nbNL8QVy8nuT1ctMnMVe
 QOzP3ETgtZtTeRdAQQujLFNcRcKdO+6QU0BsbDQM+FhZiTZOsgpmEtJnx68S63dj66T/8TxN8Sb
 SaH24jsbl26itg2dz1CwWulfl0xoQfTQ3w+y8aw/inOU6WEPvWRUyeDg3TjKgI9N8Qm/VIm8OPl
 /dIsrWpgulhNvM7ZkeVuQCnXEGeXpMDwrictXh6PyXmogIW/PffPlj0/xYIe+q9srTxzK5ymapU
 z4PzvKwihDctUBXf3WQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX0eCBSxLq2/4m
 94lILT2tL4mcmXlCINmVD4dyFE1+WoLLqt/CH9bKrTGF2DaUm4bADfNKcm9ptbtY4rucS7Qtznv
 9YDo54K34PoLoDj5XMZTNkCcPuJv5Jo=

T24gVHVlLCAyMDI2LTEyLTE1IGF0IDA1OjE1ICswMDAwLCBCcmFqZXNoIEd1cHRhIHdyb3RlOg0K
SGksDQpBZnRlciBmdXJ0aGVyIGludGVybmFsIGRpc2N1c3Npb24sIHdlIGFncmVlZCB0byBlbmZv
cmNlIHBhZGRpbmcgcmVxdWlyZW1lbnRzDQpjb25zaXN0ZW50bHkgcmF0aGVyIHRoYW4gcmVsYXgg
dGhlbSBmb3Igc3BlY2lmaWMgSU9DVExzLiBXZSB3aWxsIHVwZGF0ZSB0aGUNCmtlcm5lbCB0byB2
YWxpZGF0ZSBwYWRkaW5nIGZpZWxkcyBpbiB0aGUgR1BVIGluZm8gREVWX1FVRVJZIElPQ1RMLg0K
DQpUaGFua3MsDQpCcmFqZXNoDQo+IE9uIFR1ZSwgMjAyNi0xMi0wOCBhdCAxMzowMCArMDUzMCwg
QnJhamVzaCBHdXB0YSB3cm90ZToNCj4gSGkgQWxsLA0KPiANCj4gSSBhbSByZWplY3RpbmcgdGhp
cyBzZXJpZXMgYW5kIHdpbGwgcmFpc2UgYSBuZXcgTVIgZm9yIHVwZGF0aW5nIGV4cGVjdGF0aW9u
IG9uIA0KPiB6ZXJvIHBhZGRpbmcgZmllbGQgcmVxdWlyZW1lbnQgb24gaW5wdXQgcGFyYW1zIGZv
ciBvdXRwdXQgb25seSBJT0NUTHMuDQo+IA0KPiBUaGFua3MsDQo+IEJyYWplc2gNCj4gDQo+ID4g
VXBkYXRlIEdQVSBpbmZvIHR5cGUgaGFuZGxpbmcgdW5kZXIgZGV2X3F1ZXJ5IElPQ1RMIHRvIGVu
Zm9yY2UNCj4gPiB6ZXJvIHBhZGRpbmcgZmllbGQgZXhwZWN0YXRpb24uDQo+ID4gDQo+ID4gU2ln
bmVkLW9mZi1ieTogQnJhamVzaCBHdXB0YSA8YnJhamVzaC5ndXB0YUBpbWd0ZWMuY29tPg0KPiA+
IC0tLQ0KPiA+IENoYW5nZXMgaW4gdjM6DQo+ID4gLSBGaXggd3JvbmcgY29tbWl0IG1lc3NhZ2Ug
Zm9yIHRoZSBjb21taXQgYWRkZWQgaW4gdjIuDQo+ID4gLSBMaW5rIHRvIHYyOiBodHRwczovL3Bh
dGNoLm1zZ2lkLmxpbmsvMjAyNjEyMDgtZGV2X3F1ZXJ5X2lvY3RsX2ZpeC12Mi0wLTdhODc4MzIz
YzE4OUBpbWd0ZWMuY29tDQo+ID4gDQo+ID4gQ2hhbmdlcyBpbiB2MjoNCj4gPiAtIFJlc29sdmVk
IHRoZSBpc3N1ZSByYWlzZWQgYnkgU2FzaGlrbyByZWxhdGVkIHRvIEdQVSBpbmZvIGlucHV0IHJl
YWRpbmcuDQo+ID4gLSBMaW5rIHRvIHYxOiBodHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEy
MDItZGV2X3F1ZXJ5X2lvY3RsX2ZpeC12MS0xLTg1M2NjMDM4NzRiN0BpbWd0ZWMuY29tDQo+ID4g
DQo+ID4gLS0tDQo+ID4gQnJhamVzaCBHdXB0YSAoMik6DQo+ID4gICAgICAgZHJtL2ltYWdpbmF0
aW9uOiBSZWFkIGNvbXBsZXRlIGlucHV0IHN0cnVjdCBmb3IgR1BVIGluZm8gcXVlcnkNCj4gPiAg
ICAgICBkcm0vaW1hZ2luYXRpb246IEFkZCBwYWRkaW5nIGZpZWxkIGNoZWNrIGZvciBHUFUgaW5m
byBxdWVyeQ0KPiA+IA0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vaW1hZ2luYXRpb24vcHZyX2Rydi5j
IHwgNiArKysrKysNCj4gPiAgZHJpdmVycy9ncHUvZHJtL2ltYWdpbmF0aW9uL3B2cl9kcnYuaCB8
IDIgKy0NCj4gPiAgMiBmaWxlcyBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24o
LSkNCj4gPiAtLS0NCj4gPiBiYXNlLWNvbW1pdDogYzg4MDg0MDI3ZDBlOTIyZGQ5MjViOTZlNWEw
ZDE4NGJhMDRhOGY0Mw0KPiA+IGNoYW5nZS1pZDogMjAyNjEyMDItZGV2X3F1ZXJ5X2lvY3RsX2Zp
eC0wOGM5MjlhNTE2NDQNCj4gPiANCj4gPiBCZXN0IHJlZ2FyZHMsDQo+ID4gLS0gIA0KPiA+IEJy
YWplc2ggR3VwdGEgPGJyYWplc2guZ3VwdGFAaW1ndGVjLmNvbT4NCj4gPiANCj4gDQoNCg==
