Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797613174;
	b=J7WNa9Oq7Q8L2ohLpanN+NmM/3xtIBtjjXDJViFAH5WPG0UtuuFaQvGQC/NHMn1l9cX7
	 AetkCC0Z4Zj4rxthFZztF+s575oLA02G2yfdZDJeJIol3YG0fOZmQA/xMJRhj88ZkTgX+
	 v9gAhSwsxubQxnFS44B1hU38PxHwZzlsdBjOTmcStkjVvQIs5kdwdMwVMMMn1YcFPeHV0
	 QAOZ/Un0tz+9N+7XCyGjyZI/0l6PCLOgP/CfEv0Sam3XTSpmMCnGR7/0gS3T7HvMg+pY1
	 P9h56ozjl86rKepik/wPTIpA6v8RDnlQdHmO7So9Lg+97lEGXtKSXWqNZDteFP2G5Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uKgz7bmhLoZYN/p1qTfFCNct1j7i4hMX1sRfJUHmP8c=;
	b=o4pi9YtYIA8WcfPFU5ndFD0GhAHXhQZHgEQWm/+JeEEmIZaQ27TSFQZ/5lw/b8EALU2f
	 daW1s3ATMdaIMmdeqeL14WTxfIA5jxAUfs25NrQ+aMy54pcfVRPWcDV8tlOrCEjBljLOB
	 qYl7Jl43S8aF7aAImUuG6XVcvQyUxh+7k842/uQvAaqTXgZJoq22dhmBMAMwQRXV8uuXX
	 tSkeJLRzZbe0cNKTKuoC2hjaEuO23f65jgM0YKCeOhXglMYGYX/POc5RTXWBHhW/bGlho
	 PtD1hlfUPGOmd3nwxYg7xRGkR7H3/2yu3q6Dy16qxso66U1WF1osquoPEOewJ+jxTYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=MvPRgkI+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714A9606A32D;
	Fri, 18 Dec 2026 16:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 714A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=MvPRgkI+
Received: from pps.filterd (m0148663.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFwFgo3410963;
	Fri, 18 Dec 2026 16:58:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps0720; bh=uK
	gz7bmhLoZYN/p1qTfFCNct1j7i4hMX1sRfJUHmP8c=; b=MvPRgkI+LToeLR6Ygl
	bgM+Gp7nXzL8/T+AKPzDUYnV7k5+oT5X0cKG9goWZb7pRnAlIObPyYuchn2v1sSE
	VxSQE8r2RZJXEvYX7fdEdxLi9Uy+Zyp8vRMF98Dnep7duz7gHAQ2wZBfcECsF9AB
	RAhviPOhGRxbHvHoPmYHBmJWZZbrhbEtX9A7WyYdWuGaF7pV2U7Li+GSFis/I3Gw
	SpaPrlhpebPnschGLV1FagIyyh5u4RCZmEo5grjdtlR/RKWo6GHl1N3N7pbP/YY4
	z3pH5LxBHEIHFTkUyp9r1MlKM8eqlIdcYVAiMjMKfkgSp0TgUh2gqcvkL783C3by
	+HXQ==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jn3nt3x8b-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 16:58:44 +0000 (GMT)
Received: from p1wg14924.americas.hpqcorp.net (unknown [10.119.18.113])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id CAB03131A5;
	Fri, 18 Dec 2026 16:58:43 +0000 (UTC)
Received: from p1wg14927.americas.hpqcorp.net (10.119.18.117) by
 p1wg14924.americas.hpqcorp.net (10.119.18.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 18 Dec 2026 04:58:43 -1200
Received: from p1wg14927.americas.hpqcorp.net (10.119.18.117) by
 p1wg14927.americas.hpqcorp.net (10.119.18.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 18 Dec 2026 04:58:43 -1200
Received: from p1wg14919.americas.hpqcorp.net (16.230.19.122) by
 p1wg14927.americas.hpqcorp.net (10.119.18.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Fri, 18 Dec 2026 04:58:43 -1200
Received: from DM2PR0701CU001.outbound.protection.outlook.com (192.58.206.38)
 by edge.it.hpe.com (16.230.19.122) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 18 Dec 2026 04:58:42 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ca13vGsSKs/I8YdnK2B4iRQj6apT9QIXn20e/I+ESwhKwZTPrQMN9CkcRaAfGsUURBPV/xogRuly7W88Vp2wDGEBNoly5cutVeRA9pVj14oXwE6RtOkO7CG7XNV+NbGcnLRRCTevhION4mqiP06x9OA5DGcb7O5YnY+SBCxVlFGHd5nMc+zevI4nr/Q4yAqKM94KPdwHtJ0SNRav7Clllv2v00s6YWJGmPMI+q0HuGyL+ut3BnXWm7VHCMn2PLYVBcW7zPzKM+EHJ+EmYtgSmr93jxSTfBr7AMYYb1ono6XAppujwgpLhpkWmaF6qP4otZ9Msx9J7abIsDTSeUqiTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uKgz7bmhLoZYN/p1qTfFCNct1j7i4hMX1sRfJUHmP8c=;
 b=HBSITUmvWv1w8rgThpri3qhXLA4p0hrcN17j6/3Ar/Xl2eqMvsOUiW1T0MQ+5EPdEBg9JYCW1l/7vaxT2rci/pSnzMiY1rhRHUjVxStHhevEsfYBmOTfocPfVChufq471gM4rL45FVbpLWlFkcMYYQs/ManVtyMGqUnCnPHgap5jK7HZRbfRJxnmgaktwBkhmJefmeQ2TYja51iky3blzM0YALXDdj4DhianHt/prHrLycbEH0W5CV/OR86BaimIxSOCFc4VxP51iP6dLb1L0OTuIlVmiRuZYzC3In0yF1/K6vlZW1+qEp9gZzI14dXy6YLziS8L5YS/+Xk4IYCAfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by SA1PR84MB3821.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:806:3ca::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 16:58:28 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 16:58:28 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Guenter Roeck <linux@roeck-us.net>
CC: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
        Jonas Rebmann
	<jre@pengutronix.de>,
        Ian Ray <ian.ray@gehealthcare.com>,
        Sanman Pradhan
	<psanman@juniper.net>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v2] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Topic: [PATCH v2] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Index: AQHdjwosEkpnyCkEHke7QyKhdciAerdjAs2AgAABGoA=
Date: Fri, 18 Dec 2026 16:58:28 +0000
Message-ID: <20261218165823.1142800-1-sanman.pradhan@hpe.com>
References: <20261218160926.1140775-1-sanman.pradhan@hpe.com>
 <a6cfbd99-fcba-45fd-9e96-1be8d53a00dd@roeck-us.net>
In-Reply-To: <a6cfbd99-fcba-45fd-9e96-1be8d53a00dd@roeck-us.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|SA1PR84MB3821:EE_
x-ms-office365-filtering-correlation-id: 0823d6b5-ee13-4520-7164-08df5d28236c
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261021123027099003|261022075727099003|261026121527099003|56012099006|4143699003;
x-microsoft-antispam-message-info: f0LPGmzjy1MoNNSGdgMZY8fH3F731wrmNaYn5ymfiXY9DF1XaKa9Orm1Z7UXSAiPIg3expbKnRc7I3J1MUbUxB/HKv7Lqh8yvjQ+LUavzlc8JOVxqcebNZh0M98R3G9CU1qYbtAjJ/Nhf4Dh07ahQ5K3T8aju6BkcYhnID8ERiXPLMULHwWE6ti26vTHNyz2CAZH5PmOJm23iqI+PDOkAqoG3BD4WZM3/RY3DlIFi+Y1qkqH8J2C2QqxnIfXfGIOv3BU+QQUBHv58UdrqVmv00putmML5QjojM+fTHVTwp/7zHKK18fUw42kg7fOjd8A5hIM8WYRXbvXxMN1EsbrN1KXUiqJzyvb9Ca8T9NBjL+7RrmWsfZV9YEKWD9I2boRdwdr2QH6XZ4/uhoyiTBZNTI1/56Tnka4CPLH9Yp3MpYJIDLdi+IzuEAoPeM4F/FLNWyzzteQ8y4XWnyguvVtILv3UAYYH+7fakzlgFZCfMd6s0XaYQiVs+6ny0u05iTZQqwTlqkpm2pDktclZwKoQfvycYLqNaZcePZYdyciADd3eDSjjAfJc+4O853TYa/wIledZLj2grUGMA1CD9tF40+87lCnHY/sJN3RgKvELWZkd2USp520nxbR3FPSnHp21b16qNLXnt3dUmfX6iepBj5OUQrfbcgYYoRYloAm7YgePoJTuUSrlDwI1LlmQJYBXbjk56IXJMlX63ieGhO+QmOcH5tGZFHPRToQCfrDfjY=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261022075727099003)(261026121527099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZHhIVDYvd0xFY1NiZlFGRUQ3ekVPVHp3ZGhWUDYzSjZONTJXbG1Za1cvL1RD?=
 =?utf-8?B?MDY2SkU3Wjh1R0ovQURVSDl2ejArOU5sRm1GaHIyQXNxbjZCU2o1cERBVVN4?=
 =?utf-8?B?VHdMM0dNRkNNMFQ2RHJSdkpvWjhSQUY1OFZKTndGYld3WjVnZ0QxZGVlSm9E?=
 =?utf-8?B?c0lsb0FXTEVpWnhrMGNQdDlmcFJweWhxMWl3YUdrUk1HbVRNejVOUUlMRC83?=
 =?utf-8?B?eGdNZnVvUXp0aW9ld1BCcEE0SUZTTGt6KzFRQjhNVWV1UjFKY0RVQnA0cVNY?=
 =?utf-8?B?MzV5UVRuZWp2V2JkeFRsVy9oY0x1aTJoQVA4ODJWM2lUTWNzbjVZeVQvbENi?=
 =?utf-8?B?WmVzTC9hbS9WZHVzVUcrWmZZUzVXeW9iQUhBUC83WlhnbVpianpleGdRVnpo?=
 =?utf-8?B?WTFuNDYvekgrb0RTbGc1OVAyanV2djZXSmsrdlJIYUIzZEdNUmZXZFRoRTNI?=
 =?utf-8?B?bmdqNEdtZWRWV0Nvc2FkQzVEZUdONlgwOUpnazI0c0tBeW9hUTlQVG9nYXh6?=
 =?utf-8?B?ZDlsYnBVanpCNjFGL25UcEJqNCtvU1BiWThoQnRRMlpXNHllVE1VOFR2WlF1?=
 =?utf-8?B?TE83Skoyby9TVE03V3JLVE55ZlFMd1I4czg3YVVjaTFON2xsNVRNVkVPVUx2?=
 =?utf-8?B?aFB2TlJRSnMyT2oyZmQ5NitpamhZV0pPeGZDRlY5bXBjRndOd0dVTG9NUFBy?=
 =?utf-8?B?OG9ycVhLOUd4STRtdkxhOFBkalBSeVY0bUgxYUFpN3dRS2psKzIrWENhQzZ3?=
 =?utf-8?B?NE55b2F6YXhkSTFCbFZ0RlZPV3gyT3NnNFVXWkc0Q2s3aXI1d2h2WmZVOEFF?=
 =?utf-8?B?Z3dXRTdPNTBzL2I2bmhKbzFmTkpaa1JIcVc5UkFEREZ6d05RSG1yVDAyaUli?=
 =?utf-8?B?eHY5RkNlUnlydHNuWkxhZWFLcmxkR0VKMXhkWkRkQmxKNGN5SXJzVktFT1BH?=
 =?utf-8?B?R3V0UUdxV2xXNVpwQmlFUUxJZDFFbFRNR1h3VjhhT1l4b3RNV1VZeUVuaURI?=
 =?utf-8?B?Y204eDNwUWN0aHhlR3JvL0hZdXRIc0pRUFRlOEp4V2JsNmcwNjAwK2U1S2hQ?=
 =?utf-8?B?SUF1Qjg5VUdxS2ZwNTJraWRiV094Rzk3Ujc3NnZmVHYrYzRDL1NiWFd4Umt0?=
 =?utf-8?B?aXJSK2QvYkNxVklvOG1XRXkyZW9laDVwZHdxdFoxeGJ5NTErUEdyR3l0Qldw?=
 =?utf-8?B?M3ZNRWRzZW9ycHgvQ2tsQnBac0VmeXE2NHZXL2tIYzhmMlVaWHZLZmNTd2V6?=
 =?utf-8?B?c3l6enBncTJsOU1SR2JnVldyUzRXdmhkTEQ5SHpWMEE4KzlTSGJZWlU0cklV?=
 =?utf-8?B?UWpjUmRmTUNOT1VNVzZFNTVYNWxLUzR3d2ZxR0o5L3JtYkFSTUxvWktOTXZs?=
 =?utf-8?B?dGtNZWJDem13czM5d01tRTlQNENwUjgvVzd2WGYvMG9zVjhxVklVbVcxekZm?=
 =?utf-8?B?cWpSR1I1YTE5czVTSzF5M25PTEQwK1dISXFFd0ZtVWJiR0UyUURPYm9YWnd6?=
 =?utf-8?B?anpJUFg3K3lEcHpjSjJtQjlMUyttN01WdUx0bkVUd0dUQ0xFZ3dWWHBtdGJl?=
 =?utf-8?B?eWlPcGwzVDZWRFFldEJwbFVKNFBVTEtFeUNtcHdJUm5XQWhaSnpYYU5ZTjFP?=
 =?utf-8?B?VTdrYVFTL3NzMDMwVzZKcENYNDIwNlNPQ1hDSW5IMmJscEZUSGhGbXhXS2tM?=
 =?utf-8?B?MW1YaWtITGtDVFozU3RUc0QxNU1LNlhVMG1SUGxJRnZrWUZ6Umw0eDJISVp1?=
 =?utf-8?B?bG9TYVJBYTFxcmxIY3Q1RTdLN1VZLzAxNW1DY3c2WFVubjUrQzNXbkw0ZXRQ?=
 =?utf-8?B?bmRSV3l2VlU2bUhkdy9yd0ltMDB1M1Mvb2tSdjJJcEJQUkpRczc1Z3NNenV6?=
 =?utf-8?B?VWNmTU1pVkFKM2ZyVUJvOUViV0hDOE9QenhtMVkyOUU3Uk1Ea0pIbzJwcWlH?=
 =?utf-8?B?NXBPM0hJcFg4cW1haEk0WmRyRWJSUFhjbUlFRVFnZWlJY0NQc21HNjhxR2hw?=
 =?utf-8?B?bmIxNzlab1dpY1NyaUo3NlNTekVCczlJVGgwdW1TMmZIQjIrc1FjdVlHUUFB?=
 =?utf-8?B?OXJYeG5vZVVDcUdGOHQyZjdxbjkvQ3NVbFUzajFHYVVQRXo5Y3JjNXFYeDBB?=
 =?utf-8?B?cS95ZloxaUF1ZGNMQ1oxb2N1cjJTWkduYTZEWkJUSWM0akZ3NEZ1a2YxZmxR?=
 =?utf-8?B?SHI5RXhvUzZUY3BoSFBUd2hoL0RnRUR5bDFTR0hIYWRtcFd4L2s1WFh1YVp0?=
 =?utf-8?B?ZitZUkhPVXBXYk5xcnFIYysvdk9jQTJZVEFZb2haaTNqNkcrakJvRUpiRG5Q?=
 =?utf-8?B?WXRKYlIzZU9ON242YzZrazRTUkM2dExMZlV5VnJZeG92SldQZ1Bldz09?=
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
X-Exchange-RoutingPolicyChecked: R8fuAWk2A4J6Spm0Bn05bh66ijD3QP2ocLGv+5vnifbLXVChi5IxtE3+WoL7Te9M5f0i6Otg94cis+M6Hg/RxS1MXO+sXG7u9KnyOvcDtiXxFxciRo2p42gw9VAgBoLWKOyd4rbnu5tFRkvEM0IMt5LrrORuUnhk3Vgb+wsrWMdwSL6i1mI78EYyRoforeAr8d4n+fn1Yda0C+//wFuXzkMTQ92CIwbEbacHDZ7T1wIwUrqJCLoduAkwAv/dTvAmqDHsusGrGZvGNEEbw0zBUZLHKxB9k62Mx7kKnCLbJ/zsdcCemvJJ3zsmJWuktFxGXeTQSDubnGW4ZyhyudpMtA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 0823d6b5-ee13-4520-7164-08df5d28236c
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 16:58:28.3368
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ycx/6516oaqHM7fEmGWiUJQZSeV8c5e8HMm+eWufVu0nhzxC7CeqRHm52J2CuGrPMN9TFihCnhCtM8SeG1U3kA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR84MB3821
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=Z6B5j3RA c=1 sm=1 tr=0 ts=6b256644 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=6_mrDcixewTG61oOsKN3:22
 a=pB_S8k91s0K665SDOGgA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 9oIr-IJrLV6wLuGANtxE59rkA5aIuLpP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfXzjGK7UwO8KrK
 zdm17QW0bTIW8gPQggGubReR+PEWgvlBAZhisS2mixeM6TiNSFOuALbxrKDP5RHCIHVImmsJcZK
 16SoBfypgk3TDmJsdqS3XyibqRBd980=
X-Proofpoint-ORIG-GUID: XFQc55JglyFneUIEx-kXpvL4sdSySYu6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NyBTYWx0ZWRfXxK3znstpNdpg
 629rAmu0GKwyNH0Eszh0QAzUvfnPRoTELFFtm6mDeVO4xZiCmeIdk/Q2kvBYmRV4/cLUMo+Ro95
 jO6zZX6DbgK+qvBPfu303GahMvltNccvnlEmD32pVJbv5m9MmeUrvwUzcnweaELuzKTwUdA0max
 fUlSjqnDYvMNLT+4KEciwJdbrfaA31CxcF6veT6UAO3NkSXQRYCRbIcGQpT9hKB3qHrSv9jt5Ta
 pxVSvUMyFd5eLvykO1Ar996gMqmXkTNPDH5BHKLMMSO6gj+T4f0A5JM3BBEr1ZJatt29FxyLTvQ
 h7hZA5JkrQxIjsJvfaC3SPJq3jfMllfZdmM7AzSaMta6JdiTvxzv6wsSFzHLsxPKo9xllAJosxV
 E/WXy0fMKMnSIfSGbT2ND/Z6U8h2uMFDAWQn1kZwCXbah3tOjGoK7ZnzP01q+exXICXFk+YtQOM
 NDiHHeaTMLzYgyGIHYw==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0
 suspectscore=0 impostorscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180067

T24gMTIvMTgvMjYgMDg6NTQsIEd1ZW50ZXIgUm9lY2sgd3JvdGU6Cj4gT24gMTIvMTgvMjYgMDg6
MDksIFByYWRoYW4sIFNhbm1hbiB3cm90ZToKPj4gdjI6Cj4+IC0gQ29tbWl0IG1lc3NhZ2U6IHBv
d2VyMV9jcml0IGluc3RlYWQgb2YgcG93ZXIxX21heCwgYW5kIG1lbnRpb24gdGhhdCBhCj4+ICAg
IHZhbHVlIHdyaXR0ZW4gdG8gcG93ZXIxX2NyaXQgc2V0cyBhbiBhbGVydCBsaW1pdCAxNiB0aW1l
cyB0b28gbG93Lgo+PiAtIENvbW1pdCBtZXNzYWdlOiAibm93IHJlcG9ydHMiIC0+ICJjdXJyZW50
bHkgcmVwb3J0cyIuCj4KPiBTb3JyeSwgSSBzZWVtIHRvIGJlIG1pc3Npbmcgc29tZXRoaW5nLiBE
b2VzIHRoYXQgc2F5ICJJIGFtIGRlbGliZXJhdGVseSBub3QKPiBmaXhpbmcgYSBidWcgLyBpbnRy
b2R1Y2luZyBhIGJ1ZyB3aGVuIHdyaXRpbmcgdGhlIHBvd2VyMV9jcml0IGxpbWl0IiA/Cj4KPj4g
LSBObyBjb2RlIGNoYW5nZS4KCk5vLCBzb3JyeSBmb3IgdGhlIGNvbmZ1c2luZyB3b3JkaW5nLiBU
aGUgYWxlcnQgbGltaXQgYmVpbmcgMTYgdGltZXMgdG9vCmxvdyBpcyB0aGUgZXhpc3RpbmcgYnVn
LCBhbmQgdGhpcyBwYXRjaCBmaXhlcyBpdC4gIk5vIGNvZGUgY2hhbmdlIiBvbmx5Cm1lYW50IHRo
YXQgdGhlIGNvZGUgaXMgdGhlIHNhbWUgYXMgaW4gdjEuCgpXcml0aW5nIHBvd2VyMV9jcml0IGdv
ZXMgdGhyb3VnaCBpbmEyMjZfYWxlcnRfdG9fcmVnKCksIHdoaWNoIGRpdmlkZXMgYnkKcG93ZXJf
bHNiX3VXLCBzbyB0aGUgc2FtZSBwb3dlcl9sc2JfZmFjdG9yIGNoYW5nZSBmaXhlcyBib3RoIHJl
YWRpbmcgYW5kCndyaXRpbmcuIFdpdGggdGhlIHNldHVwIGZyb20gdGFibGUgNy00LCB3cml0aW5n
IDEwMCBXIHRvIHBvd2VyMV9jcml0CmN1cnJlbnRseSBwcm9ncmFtcyA2MjUgaW50byB0aGUgYWxl
cnQgbGltaXQgcmVnaXN0ZXIsIHdoaWNoIHRoZSBjaGlwCnRyZWF0cyBhcyA2LjI1IFcuIFdpdGgg
dGhpcyBwYXRjaCBpdCBwcm9ncmFtcyAxMDAwMCwgd2hpY2ggaXMgMTAwIFcuCgpJIGNhbiBzZW5k
IGEgdjMgdGhhdCBzYXlzIHRoaXMgaW4gdGhlIGNvbW1pdCBtZXNzYWdlIGlmIHlvdSBwcmVmZXIu
CgpUaGFuayB5b3UuCgpSZWdhcmRzLApTYW5tYW4gUHJhZGhhbgo=
