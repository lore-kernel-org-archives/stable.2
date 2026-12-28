Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450613;
	b=efCgvgx+zDinsIevRNi2hbKmqNuCdpef+eyrc5eJkpR+GCh5nkwwbnJyCBA/CCil+NgD
	 CSrj9XL3u3yJQwfcSeniotMTUgsDp4yt5lXnB+L29IdSA9/C5XHSBHrfSQLjyYd35Mk/E
	 FizANRyijcWy8h4TXKjirxdGzLys/5Tmgc3Jfi3+g6mQt9DrAxKgpo5hUef7PAzQ30mCv
	 nd93ZrSLaByLdgw3r3oYp8+oPlpkCg8m7bHX0gwG50cxJJXZQ0zR8l3d7ZkbZkxAjUEvq
	 lIlDMV6QKWPybNPeI8HF1esHhxnLxcGnJGDSpWM7j/Ez1/Unc6JnrxItMi2owRJqxow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450613;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-dg-rorf:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9nOiGrpFTA/U3cXw7+KGcf6Gbc3xP5QkjA2eou3aPF4=;
	b=m3R7BLl3Q9JksVOYWFpZQbVTMIrMcoya/PZKpXR1WMj5w+x4Wus5eV12veSlhwmmWuzK
	 R/0Ngf3Nxy8g/e2BaRzcduyfieOgZYaa75QJauNQpxfipbOfg/e7CiykShIYHofXZS6xU
	 B7qVZDJ/Al7UoH3xDeE+CPctUeCoGZ+Om3H88kwgNwpJOUF4J7yrJt7aduCalT1OmwOi6
	 11Kj+FLF1kXbQzXYqVwmtC+SqRNTv8E2Oakt9vUwulHEkfNWlbz01W6LKuF6TEvv2e9l2
	 iAy6bMTOdC6FMuJgOeoi1xOV7+dUwTRSaW6WjaIZUIDqVenRmjZpxN3HlxgiPzN+P5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cadence.com;
	spf=pass smtp.mailfrom=cadence.com;
	dkim=pass header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=DCelbI7F;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=mAOneMHy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=208.84.65.235
Received: from mx0a-0014ca01.pphosted.com (mx0a-0014ca01.pphosted.com [208.84.65.235])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F64606A31F;
	Mon, 28 Dec 2026 09:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cadence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cadence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=proofpoint header.b=DCelbI7F;
	dkim=temperror header.d=cadence.com header.i=@cadence.com header.a=rsa-sha256 header.s=selector2 header.b=mAOneMHy
Received: from pps.filterd (m0042385.ppops.net [127.0.0.1])
	by mx0a-0014ca01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7p7e72641458;
	Mon, 28 Dec 2026 01:36:48 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=proofpoint;
	 bh=9nOiGrpFTA/U3cXw7+KGcf6Gbc3xP5QkjA2eou3aPF4=; b=DCelbI7FzOvt
	2BZp0efuEpt2i/KlCG4tpCauYyd0iYgSe1sNuj0VMaj74ut1qpyruSc+oGXTqJTQ
	GktnEbTi0NTlHPsCbSKmfRfnek37LkT4fZmT5LZgRaMr9V0obTYAjGvrNXoMBQiI
	hCJ3iSN3tH/WcF56OwULj4/iZgt5/jTsmSiFVJrZi87ICsd2p63KIh1D/YqALZuW
	9FAQGv4ube3JFDwBrd+AZwbqgQgBUQ0ZDE3KWk0iuI7OlOup6+MoVqb8v4fDcZiL
	S8IZyLnSLuW2AsQrPHWHxcssI/xJcRTQY9/zjaCApBr1A3+NCAiY7dSGvw1SaDKA
	7Uq6QZMnJw==
Received: from ph0pr06cu001.outbound.protection.outlook.com (mail-westus3azon11011067.outbound.protection.outlook.com [40.107.208.67])
	by mx0a-0014ca01.pphosted.com (PPS) with ESMTPS id 4jtb0ydfkt-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 28 Dec 2026 01:36:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YH06uZeH7F+O86L5YkP+CfgVqeIlAfOzg30hmw2fOf24snVJJin0aArGThETg7tFA/1z/ekn4S9hULpVEgiedbeLtbS8ylaUPwOi8v+hatXFDfv3ZoODDA5WD69XNEbhmAid4ba+fAgvC50IfK+MnmtCPxQ9yYat3yvmt8u6Qxw0F3grSF589Er5MacR6NaAzxyHXoz2pztRLvd5B0RGVLIyJHx2pGAUVHuE6PxRE1/aQXjbiYjSOw/YoFXEXhJzn/6IwvG6CPJqqNXFvwjAJ4krHAMVl4p6zdktUF0gREEG3luCuCuGBCL4xk34ZLxHhQpMN5OHVDklWtSd+xQB5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9nOiGrpFTA/U3cXw7+KGcf6Gbc3xP5QkjA2eou3aPF4=;
 b=g62ZoT/XhTsvtdx1dfyrHHeQ9Ho5nrklA29riTpHPL0IFUyHvtmzifbc4BVA0fX+cIVrGGL5oLNXS12MvfYQy8taLWGXtCoty+1RHG+eJ7ljDhsW0qMbAIgMtoHsAboVggwwLSnx+b+ahXMfXSrGZqILWu7lyzHehn01z6wQMMeK8X8siPNuIpf8dbFtMaQ7qF+eOhWvDb1NXAFvlOcxnrOj10i4/rXPH4JSwXAivSP4WlhwpT3qYL1pc0+qvzvgi8JLxz7Zy9K8t2LSSLyk8JbyhbBZ7CHwR5t28kA3zSVYOjVyM3/psf0yHCFFSAS4bVUTXDErWPW6PlsNC0NdYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cadence.com; dmarc=pass action=none header.from=cadence.com;
 dkim=pass header.d=cadence.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cadence.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9nOiGrpFTA/U3cXw7+KGcf6Gbc3xP5QkjA2eou3aPF4=;
 b=mAOneMHyOzCEFMcotxGLOJK4sMhpaQRoMvTQzSSiWv1XMZfLA+zc2D22ah3XYzzbBK92loyW9LWV2/B7FL/aC/8veFRaZGMl5SDSXvIrMpqm7xmW+AFJaWI53hfQsQAfC7RWzLjEw3ReQIzIQ4ez8Hn5uEOfthve0feJL7YxPKc8m1+iG57WcvcjFKx3+0Ttflg5/Ih162232WLNOnALFNF17REIy+ubupSiztU6kFis5nnTs+qwDNXeJ11PCTJ73H2cbSlaaXGysNFLLgU3QQDIbx41Vn8MOEiZAVcR+pjYcxtNw+cGmG9btaHjvG52L74ohye9orgiaKvpP8SLKQ==
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 (2603:10b6:408:301::11) by DSVPR07MB859516.namprd07.prod.outlook.com
 (2603:10b6:8:4fd::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 09:36:44 +0000
Received: from LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881]) by LV5PR07MB11354.namprd07.prod.outlook.com
 ([fe80::f029:abb:79aa:d881%7]) with mapi id 15.21.0755.012; Mon, 28 Dec 2026
 09:36:44 +0000
From: Pawel Laszczak <pawell@cadence.com>
To: Yangxi Xiang <xyangxi5@gmail.com>, Peter Chen <peter.chen@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Roger Quadros <rogerq@ti.com>,
        "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>,
        "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>,
        "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] usb: cdns3: call cdns_resume() outside cdns->lock
Thread-Topic: [PATCH] usb: cdns3: call cdns_resume() outside cdns->lock
Thread-Index: AQHdjqQXiBhF1nqXdUm5w4tivXczqLdyQDng
Date: Mon, 28 Dec 2026 09:36:44 +0000
Message-ID:
 <LV5PR07MB113546A3266EAF2563C685601DD22A@LV5PR07MB11354.namprd07.prod.outlook.com>
References: <20261218035837.1345-1-xyangxi5@gmail.com>
In-Reply-To: <20261218035837.1345-1-xyangxi5@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-dg-rorf: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cadence.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV5PR07MB11354:EE_|DSVPR07MB859516:EE_
x-ms-office365-filtering-correlation-id: 8a41005a-1959-4237-edb7-08df64c6161c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|56012099006|261009223027099003|6133799003|38070700021|22082099003|18002099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 /eDiqDTIcEAnjoRcO54w6DSKVSHHprHjX2fFbU8VjAO0pAFTiIVnkFS+Dq9tqWsKkYqT+jlUGy9bXBVlj0az4Sew4GG+IiEjtz9aQ1jVvfgUCmMNjtXVs1AJFBnsX+kQrXnh/8VcKZ2x63LiKPJjmBhkx/uZqyu8e/+8Xc7E79+Da3LKuVvDMT/dqShdbOzhyP9WH5tkAXLEFNMaBc3/9Mablux/06cMdGs1MNdvGtq/IzZcgxyVuh5MRfc7ejXkYF7eFt4XBS2Pcn6W8uKLFNjSp40O+Ob/2W+Nsk0W17UC1ZcFUFCcjX4JCEb1ctbj/RNMN+YL00djeK0/B/7YN/VJhGO2ta1ZCJlgmQcuKO0KRVRXP/1Rr6KGfDnN3Avw3RVqCT6aWVPisRr1y3Hxg2mZfF6bo7kPEKTENvEc7dDJOBJb6S2DWthvUE5MZL/Iw5U/1VJn/oNmeFwBiokZ3fp50o71tebvDivDdcpnIj8WAO/CkqziPP08zLLd5AfYMm2sYkEzNbIy7soIzC7iul5K99gKFs+XpSh8ND3G/32NJ09K/+hHpnGMo41Mus4Hc7D+JVhzBKO2sWGY1BTA+sdxdbTk+E3W27FdRuBtuJptNsZVNXzstl/aT3JQrC6VusDGqO0VbND9cnVXilmi/JR4XNRExNKCu3eVLkIRNdTa8xi39MQiqUm7DUfzNGAkd1MdWwOSdalI7SRMP9SvXgjtuf9APyCxf6n7iaClUYY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV5PR07MB11354.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bDYzWDJnbDlUSkZHd0RzMEViRUhnelJhcjd0endCM3lFRk1iUDZIQlFrai9N?=
 =?utf-8?B?bXRFc2tseG1OenNGaFAxSGdEdFUvSDdRT1FXdmRKeGkvK251RlZISHM4blYv?=
 =?utf-8?B?akorMmtjV2R6V1hoOWNlQkF1bmVjd1IzVE96WHA1dURHRjRmbFRURTF1bTB5?=
 =?utf-8?B?b1lkTEVWRzZjcE5WTlN2aVRzTVcySGIyS2tyODc0QVQvNUR0RFVYM1VPSEZH?=
 =?utf-8?B?RVhDcTVXdXc3VVlIT01OM1lHYk4yRGtYL25wNW4wUFNsT2gwSDZ6bFBEOHJz?=
 =?utf-8?B?c2lrbVlQVEJrYzBrV25qSm5qNzVZclJ6dGFhQ2RqNnZXTks3b1ZDNXgvSjdM?=
 =?utf-8?B?OTZwZDhhWm03SWQ0akpWRHduVERBVmh4QXFxTkxDMC9lTjFYSzNHbWJ0c0Fu?=
 =?utf-8?B?b2pyZlcza2RkT0lNbTRzVlVvRkxtTXNhWExpZUpjK0hhRWdZUkoxSmpQRzVT?=
 =?utf-8?B?U0IzOElac1hsUC9HWm9QRHpPOTI2b3MzSVFTbE5WNmdwTDlHeWdTSXlBZjRj?=
 =?utf-8?B?TDJhQnZzS1pPR2ZqQUFBY0d4WlJnWHpnY05mamFTeFR1RE44UTEwbjRtQnRi?=
 =?utf-8?B?V1pVdkVUNm9BMktTaTFqN1FyRzJPVTlGNmxrN2ZYNFpXZWZZZTcvU3IwSFF3?=
 =?utf-8?B?UU1kS2J4dFhPdVdTN056WGtmcDhYaTZxLzMvZXE1VEdMRjczWTRUNmduMjR6?=
 =?utf-8?B?NXh2NldGcW5nQWdBOUx2NXF6T1d2S3J1U1pYNHFkYVd5cStLQmRwKy9DeFFw?=
 =?utf-8?B?VHMxdWNIc0xpdC9GYm9ZTXZWUStlaTdkNVM2dEJjTHMrYkNpSFhIbm1UTXZi?=
 =?utf-8?B?Z2dTV2cyb0tlLys2NHdHVzlUb0VvV1VMbUQ3bjk4Vnk2UjkySmIzMGh0OFhZ?=
 =?utf-8?B?OFMvQUk5WmwzVUV5SWlUR1BTbS96TXlJamM4Y2ttYk9vWnMydWpQalFhT1Zt?=
 =?utf-8?B?RGwyN2FpWmtFZjFpa2dzOVk4Y3pNaS9BMWVob3RTU1ZhZjJud2MwVGVmTWcy?=
 =?utf-8?B?enFjT1ppb3VMOWVvazJGYUc5RUhOY3BaMktoM0hqQnd4b1BteVFFRWp4WjRF?=
 =?utf-8?B?dkZUY2h0Z1U4cHhYMEJnaWVGUU9JVXBjQVhBRTNKcU5wcUJQcnN1RnZLWXNY?=
 =?utf-8?B?bW5sNFdzVzBrd29TbXdOeFFNdXpCWnVXbTk2aSs3dTV3S2k1ZnRNRXdJbGJV?=
 =?utf-8?B?Rm5JN0FQVFNIOGoyM2RiM3hTOVdjMDd5VHdDN1QxeUxHZ2MzS3RZQ3lQODI3?=
 =?utf-8?B?UFA3T0hKbWdaNHdUN1hMVUdXMUdBdXFyKzZBd2xWZnVCSVA0UlRQUlNMNXg4?=
 =?utf-8?B?YkRJVWRDaGFHL0FuZ2N5WUlaK3FPcXloS1dtc1ZmK3ZGRDZzN1pCb2p6U2Rv?=
 =?utf-8?B?ZGprcGRpYkhKMDB4aU96SVpkVTMxWi8wbldBdUtlQzhKWVdUeG5KSHEyZG1X?=
 =?utf-8?B?dmw4Q3RTcExQZHUvSjJZdk53VXNjcXc3Uk03Tm80SldiMWZxWllUM25zb1kx?=
 =?utf-8?B?d2dYQXFCV0QydmIxa1RLbitqQ2xzeFN3akViaFp5OUVkaVpQeWF5b2ZaSktK?=
 =?utf-8?B?NzUxaFdiUWNIdkt6Rjl5QmtuQmx2dHZxZDd0akJyOWpmbEo5eFRqN283Y2dU?=
 =?utf-8?B?MkZUSWFYZERxYzdJcjR1SXRTR096T1dXV1R0S3hCdWpJL2hYMzZJQzRWZXJt?=
 =?utf-8?B?bFJ5aW40RHRTQ2N6dWd4alFkU280VW0wZEFLUk1NZ1IybXJudFFaZVY2TGQ4?=
 =?utf-8?B?VitGTi9yWFZOU3E2WEVCVXEzT0MyR3Vyb2Urb1M2OXRCT01ETkZPaEpSMURM?=
 =?utf-8?B?YWVqVGRLcXpYT1kxMXlGWFdYa2F6cElpU2JsemMvTURMZ0ZzWER0eERGRUJB?=
 =?utf-8?B?ZC9iR2dsUWsyRi9Gcmk0bXY4ck4ybkNXOG5iMUF6alN4NWg0bGIzWEdvdG5H?=
 =?utf-8?B?U0N3bUdnRSt4QWNOUGNOeEluc1FYdytZb2VXVzVudzJ2aFBOdWg1K1ZQR0JP?=
 =?utf-8?B?T2VLQUxuNTAyU1p2aXdPR2NnWFFFS25TTTFBSzZLRkhNcGFxa0F3TG5ZYXpo?=
 =?utf-8?B?TmE5V0NqdW1MNkh3QXRyalQxSmRVcysyUmdSTmJVcGpuamQ5RUZRZzZ0NzRO?=
 =?utf-8?B?dWxJWWpGUUJjd2dEbzhHN1RsaUtrU2Nmbk5TN1FxZmZiOENuUUg2R0ZLN0Ur?=
 =?utf-8?B?Yk5oUyt6Z0N3cVlaUzJlc1BVNFlvM0VyZGI3MFkrSXhON3dsQWtMNnlvVSs2?=
 =?utf-8?B?VkZIZWFqUGRWVzJGemZ2KzRSb0k2RjNPUzVqNnk0U2hjaHJsR3lpd21xUHMv?=
 =?utf-8?B?Nk1pcnFSc3d6SjZWYlJUcVk1a1Y0WnFUZkR1aXVOVGxDd0w4bldxQT09?=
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
X-Exchange-RoutingPolicyChecked:
	Fr+8TDS5abjomO38nDiMph7D+DMKZqupqNadn7TNNLmD5McNzDN/ORH1j4odQTRRYcqgwsOnjYFJ9C2ZgK8zY+CiifdwoHi2P5jdajzDVci4CH/ICXM/uPqt7NMMZbBffOtSrrEpa+zeIsQuK3yeUxtEjrVKGw/5zND8kJnoyguKNuEgugSuqif/9XOhNnpzJwcM66opx5pdwTa68CUv4x3apneCSuDEXc0x5U4NAH+ZcKpoaLbIUWPLoZMLzQlzgMWpdLy8uYXgsNPkfUxj2MjshkqZywYYFpI/Dy60j0+zY2Zq+eewyIyYrSoHaYwaDPVknkOaHinMgQ9sYfS+gA==
X-OriginatorOrg: cadence.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV5PR07MB11354.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a41005a-1959-4237-edb7-08df64c6161c
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 09:36:44.6773
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d36035c5-6ce6-4662-a3dc-e762e61ae4c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 26VasiPmv+gKQGHN10DOqNyyYpF1STsm0dmqoRJsGo6B2OV4xvHT4oA4q3uWlj2rDY8YBqV6oDoA3IbA8qesT3Ek9EPuO9aaBj73WuwN9BU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR07MB859516
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX7xeFPc3FlIiC
 0Cz4Eco+gqukeyXfKOSjQksWeIK83hrib8Pf9Hn8XcaqlATruanYEc1CQOSpAUTCOPrOi7SElXn
 mBecG8wXPYbYNQPHCMb7nQeJ/NZSL1++67yGBd5ezEFqAlRbZ0xSJqXQ77FUmWTfHK20b5z9NKu
 09fXPw0+KN9zZxAqoJGiSN4lCRWrsubU1QTpwnRJ1mIMlbdXiH1/sxfFgORgYsTNevuGufuHQvJ
 IMNFCQ3gkJxjVTb/fmbDxJRXsfkmE/WWdWXXdAsutlDllfsiPPDy0l+ITB4gH5jnCGFxwoefqrr
 +r780rDV/MI5e/1dqbSvtgkm2f32bzF6muTlYPUQWPGZGZpnHQNIaxAs1f74CGhf5QJmlmwbGxN
 rcJYvpeTFzG8KMCTFQ0mvzQxmgJ4iWwwrzYliQM+SV4cba6PQugSNA/LrcHcq40MIuchHIkYktK
 1Ld6v2Ybzfgo4Ib+G4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNyBTYWx0ZWRfX/eYJthQfZ3ye
 ZLodGHL253xDGI6S9R3m/jGtk+GJaJaEOdvu3hVSwpkm33+PV/MyF9uTkztmwExNnWF96plWIvP
 Yf47rcN4fgULdRZyeafeF0QrnppHVzkuOtik3BAAKaea1Yc7v2Sz
X-Proofpoint-ORIG-GUID: -sE0NyHnfVcEjHJr4I60Z0hSQgJ7koUg
X-Authority-Analysis: v=2.4 cv=TqdzFzXh c=1 sm=1 tr=0 ts=6b322db0 cx=c_pps
 a=hqbemJ87bpGpMWfnijcotQ==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=Zpq2whiEiuAA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=W8fx6O4W8wtO2w6lYej3:22 a=jPItpJ3sizTKmla2ehJN:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=Br2UW1UjAAAA:8 a=lHIOVnYUkVlV4Qsh3QAA:9 a=QEXdDO2ut3YA:10
 a=WmXOPjafLNExVIMTj843:22
X-Proofpoint-GUID: -sE0NyHnfVcEjHJr4I60Z0hSQgJ7koUg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_check_notspam policy=outbound_check
 score=0 clxscore=1011 malwarescore=0 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280037

DQo+IGNkbnMzX2NvbnRyb2xsZXJfcmVzdW1lKCkgY2FsbHMgY2Ruc19yZXN1bWUoY2Rucykgd2hp
bGUgaG9sZGluZw0KPiBzcGluX2xvY2tfaXJxc2F2ZSgmY2Rucy0+bG9jaywgZmxhZ3MpLiBXaGVu
IHBvd2VyIHdhcyBsb3N0IGR1cmluZyBzdXNwZW5kDQo+IGFuZCAhY2Rucy0+cm9sZV9zdywgY2Ru
c19yZXN1bWUoKSBjYW4gY2FsbCBjZG5zX2h3X3JvbGVfc3dpdGNoKCksIHdoaWNoDQo+IGNhbGxz
IHNsZWVwaW5nIGZ1bmN0aW9ucyBpbmNsdWRpbmcgcG1fcnVudGltZV9nZXRfc3luYygpLA0KPiBj
ZG5zX3JvbGVfc3RvcCgpL2NkbnNfcm9sZV9zdGFydCgpIChhY3F1aXJpbmcgY2Rucy0+bXV0ZXgp
LCBhbmQNCj4gcG1fcnVudGltZV9wdXRfc3luYygpLCB0cmlnZ2VyaW5nOg0KPiANCj4gICBCVUc6
IHNsZWVwaW5nIGZ1bmN0aW9uIGNhbGxlZCBmcm9tIGludmFsaWQgY29udGV4dCBhdA0KPiBrZXJu
ZWwvbG9ja2luZy9tdXRleC5jOjYyMw0KPiAgIGluX2F0b21pYygpOiAxLCBpcnFzX2Rpc2FibGVk
KCk6IDEsIG5vbl9ibG9jazogMCwgcGlkOiAxMDIsIG5hbWU6IGJ1c3lib3gNCj4gICBwcmVlbXB0
X2NvdW50OiAxLCBleHBlY3RlZDogMA0KPiAgIC4uLg0KPiAgICAjNjogKCZjZG5zLT5sb2NrKXsu
Li4ufS17MzozfSwgYXQ6IGNkbnMzX2NvbnRyb2xsZXJfcmVzdW1lLmlzcmEuMCsweGM0LzB4MTMw
DQo+ICAgQ2FsbCBUcmFjZToNCj4gICAgPFRBU0s+DQo+ICAgIF9fbWlnaHRfcmVzY2hlZCsweDEz
Zi8weDI1MA0KPiAgICBfX211dGV4X2xvY2srMHg2Mi8weDEwOTANCj4gICAgY2Ruc19yb2xlX3N0
b3ArMHgzZS8weDgwDQo+ICAgIGNkbnNfaHdfcm9sZV9zd2l0Y2gucGFydC4wKzB4MzIvMHhhMA0K
PiAgICBjZG5zM19jb250cm9sbGVyX3Jlc3VtZS5pc3JhLjArMHhjZi8weDEzMA0KPiAgICBkcG1f
cnVuX2NhbGxiYWNrKzB4OTIvMHgyNzANCj4gDQo+IE1vdmUgY2Ruc19yZXN1bWUoY2RucykgYmVm
b3JlIHNwaW5fbG9ja19pcnFzYXZlKCZjZG5zLT5sb2NrLCBmbGFncykgc28NCj4gb25seSB0aGUg
Y2Rucy0+aW5fbHBtIHVwZGF0ZSBydW5zIHVuZGVyIGNkbnMtPmxvY2ssIG1hdGNoaW5nDQo+IGNk
bnMzX2NvbnRyb2xsZXJfc3VzcGVuZCgpLiBOb25lIG9mIHRoZSByb2xlIHJlc3VtZSBjYWxsYmFj
a3MNCj4gKGNkbnMzX2dhZGdldF9yZXN1bWUoKSwgY2Ruc3BfZ2FkZ2V0X3Jlc3VtZSgpLCBjZG5z
X2hvc3RfcmVzdW1lKCkpDQo+IGV4cGVjdCBjZG5zLT5sb2NrIHRvIGJlIGhlbGQuDQo+IA0KPiBG
aXhlczogMmNmMjU4MWNkMjI5ICgidXNiOiBjZG5zMzogYWRkIHBvd2VyIGxvc3Qgc3VwcG9ydCBm
b3Igc3lzdGVtDQo+IHJlc3VtZSIpDQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+IFNp
Z25lZC1vZmYtYnk6IFlhbmd4aSBYaWFuZyA8eHlhbmd4aTVAZ21haWwuY29tPg0KDQpBY2tlZC1i
eTogUGF3ZWwgTGFzemN6YWsgPHBhd2VsbEBjYWRlbmNlLmNvbT4NCiANClRoYW5rcywNClBhd2Vs
DQoNCj4gLS0tDQo+ICBkcml2ZXJzL3VzYi9jZG5zMy9jZG5zMy1wbGF0LmMgfCAyICstDQo+ICAx
IGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL3VzYi9jZG5zMy9jZG5zMy1wbGF0LmMgYi9kcml2ZXJzL3VzYi9jZG5z
My9jZG5zMy1wbGF0LmMNCj4gaW5kZXggYWY2N2U4YmMxNjBjODMuLmMzM2VjODUzYTVhMDNiIDEw
MDY0NA0KPiAtLS0gYS9kcml2ZXJzL3VzYi9jZG5zMy9jZG5zMy1wbGF0LmMNCj4gKysrIGIvZHJp
dmVycy91c2IvY2RuczMvY2RuczMtcGxhdC5jDQo+IEBAIC0yOTIsOCArMjkyLDggQEAgc3RhdGlj
IGludCBjZG5zM19jb250cm9sbGVyX3Jlc3VtZShzdHJ1Y3QgZGV2aWNlDQo+ICpkZXYsIHBtX21l
c3NhZ2VfdCBtc2cpDQo+IA0KPiAgCWNkbnMzX3NldF9wbGF0Zm9ybV9zdXNwZW5kKGNkbnMtPmRl
diwgZmFsc2UsIGZhbHNlKTsNCj4gDQo+IC0Jc3Bpbl9sb2NrX2lycXNhdmUoJmNkbnMtPmxvY2ss
IGZsYWdzKTsNCj4gIAljZG5zX3Jlc3VtZShjZG5zKTsNCj4gKwlzcGluX2xvY2tfaXJxc2F2ZSgm
Y2Rucy0+bG9jaywgZmxhZ3MpOw0KPiAgCWNkbnMtPmluX2xwbSA9IGZhbHNlOw0KPiAgCXNwaW5f
dW5sb2NrX2lycXJlc3RvcmUoJmNkbnMtPmxvY2ssIGZsYWdzKTsNCj4gIAljZG5zX3NldF9hY3Rp
dmUoY2RucywgIVBNU0dfSVNfQVVUTyhtc2cpKTsNCj4gLS0NCj4gMi4zNC4xDQoNCg==
