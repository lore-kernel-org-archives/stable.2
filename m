Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055942;
	b=OuFprVS3vELWI88xIyHhf+eCF5dILUTr+7nsjLSvIXMif75TyDzz50OUTBxNeedmdrbZ
	 /XvzczTuLH6HaSOXZDELkkeDqAVfpfbH6p5rCJF56uEKbajskXPD0CH9S2vJozhaeFMxc
	 BB4MFvHFaPWoEtWNLI+0n9tIGjJmbM1naUc+bQbYvA2/5hwj6uBPnWzY3m4WpnEo6DhID
	 wkfEynmzNzfj64wmbbwXOqp9DeGyydoYyLMeRtVKNLnhkXw5VDhHWch31UsFcBTiNGIMn
	 EOlJgS/rou4gN1v3wIFLC2jK+xmtKO6MsYKnI/DeOJ8fK2EukKRDec26R+VBI58kXhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055942;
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QBPzkrPBlWsdVAOWnBXz9LjdcMum/QPAH51sGVKIwVg=;
	b=5qqVmkw1Jie1vPVI23KabpOWCxPv+whWZx2FEPI5DiyP8+Hi+c+MSJzQYgkaXxa3ehxs
	 Xm7JLnpiulC3WQZiM0hwpEWI5BuANbD0tnNwHXweZY7KW32+f8DJ2n7hn6vWi7n3oH4Xi
	 lEAujd0rvW/i8Rv0i+LGOhYcxsZsn4GpsA6XT+a4s44CwKT2+AG9Z1kbTh1Px5MdjnEhX
	 Cmy7S0dwQB/C3LNfPtH40a815QzSj005MtVD8KjNl3WDsnLcJ65WzZIDWPX2dHqYVoWWQ
	 kkciBxvJpNJGYxpXZyWUlt+S1LUKjQr0sReNcAsqaavZ/+Km6qRLjPGrHLsmjy1o7mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=RzdG0zXl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1455606A32E;
	Mon, 30 Nov 2026 16:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1455606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=RzdG0zXl
Received: from pps.filterd (m0134425.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFixCo825356;
	Mon, 30 Nov 2026 16:25:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps0720; bh=QB
	PzkrPBlWsdVAOWnBXz9LjdcMum/QPAH51sGVKIwVg=; b=RzdG0zXlHhCw/b/Rml
	//cL/kGhtUT3uc8VG1z5ZaJxvHmC8YiXKOTnOMz2AyGVjw+Pt8daRNgh+N/QM6hx
	2Fue+zjZd42HRvU9z0kA7kFHauLkqn2Cos52acCazqUQDMG2XFjAXJsBCg/7uDpG
	SMLPtNlPBbJU+UoiIx0XJIUP2GFEH1N8sTXVLD4yjx1U8vveUdHPKMU/dwJeujUz
	cSDMFwC+hXYpEhL0H27SW2qarLM1KXunvz9Ml2xHIT2Wg2Ri6UsWRCyOSrMqTtEV
	sk5N53hJZAkV1QqD8gOj+fYaAMk0c1/bhWg0OweQNxPk6DnmrNvHMk6kfaBcI+Pm
	Ts6Q==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4j9c2cgkm6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 16:25:10 +0000 (GMT)
Received: from p1wg14926.americas.hpqcorp.net (unknown [10.119.18.115])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 08FD780045A;
	Mon, 30 Nov 2026 16:25:10 +0000 (UTC)
Received: from p1wg14928.americas.hpqcorp.net (10.119.18.116) by
 p1wg14926.americas.hpqcorp.net (10.119.18.115) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Mon, 30 Nov 2026 04:25:09 -1200
Received: from p1wg14927.americas.hpqcorp.net (10.119.18.117) by
 p1wg14928.americas.hpqcorp.net (10.119.18.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Mon, 30 Nov 2026 04:25:09 -1200
Received: from P1WG14918.americas.hpqcorp.net (16.230.19.121) by
 p1wg14927.americas.hpqcorp.net (10.119.18.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Mon, 30 Nov 2026 04:25:09 -1200
Received: from BN1PR07CU003.outbound.protection.outlook.com (192.58.206.35) by
 edge.it.hpe.com (16.230.19.121) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Mon, 30 Nov
 2026 16:25:09 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tWq40yk4/9DtODFkYiiIZFlF8PVkG5U73e3EHCFoJW8eUa8yhZxVYTvSO4zBMzH9cMK/78eDX6AyWGstA/+XiQQZbvvEBBXcrdjeGpFRJdk8YitsJwCSYroV0aP6bsjDucJef76EXzTeFJ81Jgwk4YQtmCZr7k7QBxBu0KEYUYGa2tfkO4YjDMbOV+lvUvQBTblxunQFxwUKhnHQGKJDNfKjUe3OA3QYJTfxfS5j+iVB7ZKOO1veHwae2xp0v2wmG0xt8szu0GIY7UwLAylQWWi7EdHSvqDSTtEDanzZTDOivgbn51wX/iVKnDKavVTJIXRfXEv+WJ7Flo2U08jUFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QBPzkrPBlWsdVAOWnBXz9LjdcMum/QPAH51sGVKIwVg=;
 b=xgCxd1okXCZoPs0o2O6jf6OkItpVvkpk9ObHfJJ2OCMy4JVrq7X7vVezbrtepQssMvDyOsp5iAspKDzFDhVkeVIKYziypSa0cdXX85sldk0Pp0tEfsDb3TaJYYgPHmQ/oh1MU/FUFCDpNPLC+vndo+hV2dWV51uvsgQaS/CHkw3vyl+Igprwc7DiBeKTOQTJKmnvXo2kOVTs5dUIDaSdYv9soIgajuDo++Uy1niSfkSaULTw1ZA5IyYvul/Tayenr7NniroBQhoK+bjLay1tAUAdbfrEulPId8d86V/dtT/hUQKn9U0bOQnt7qDpCMUBSBD3jACjwZmVDLPHh1SYcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by LV8PR84MB3769.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:1bc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:25:07 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:25:07 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Srinivas Kandagatla <srini@kernel.org>, Orson Zhai <orsonzhai@gmail.com>,
        Baolin Wang <baolin.wang@linux.alibaba.com>
CC: Chunyan Zhang <zhang.lyra@gmail.com>,
        Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>,
        Freeman Liu <freeman.liu@unisoc.com>,
        "Maxime
 Ripard" <mripard@kernel.org>,
        James Hilliard <james.hilliard1@gmail.com>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        Sanman Pradhan
	<psanman@juniper.net>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v3 1/2] nvmem: core: reject reads and writes beyond the device
 size
Thread-Topic: [PATCH v3 1/2] nvmem: core: reject reads and writes beyond the
 device size
Thread-Index: AQHdgOdcp0sw/8zHNEue6I3VQEi6BA==
Date: Mon, 30 Nov 2026 16:25:07 +0000
Message-ID: <20261130162451.341453-2-sanman.pradhan@hpe.com>
References: <20261130162451.341453-1-sanman.pradhan@hpe.com>
In-Reply-To: <20261130162451.341453-1-sanman.pradhan@hpe.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|LV8PR84MB3769:EE_
x-ms-office365-filtering-correlation-id: ef9b7424-6c28-4bc1-075f-08df4efe7f34
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|6133799003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026130827099003|261026140227099003|261022113327099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261022115727099003|261021135927099003|261021130227099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: uAXd4UiEyNSM9OAkvd9U+o0O/uQh5OwmZMFPRHaXD6KChT1Uz6EdZvAYEe4EKDJcjZ4zb5hiLCByKdrgpQFvH7cSPI0wMO1y92yQFCATRcrKWe27cWQnLqeEbswpevKerkZCudmmgVhOiuu5f9dzX5KrTplQm5ofanlO71A7YjYKX+d8m+dS/s3nj1i/jj502fQunmVFK7hnaduWy2R66FRRN3Dsi/wF64BHGl2mqnpVYZC4YbiaOXdOXNSAW00j2T4C/wPpI0Vn0cDg6SOi19WE/vtzBGf70L7BV7GEqa3FHKuDNVqXuMOw9B0Acsimfb+Zv7zs94BhbcYMFG2DtL+UNEXI88D2U8Bo6MUo64GieTP7rj48fhLV32Vw5Ot2lNYiHQUoep0nPAr/MW2YUz5ZDluD+xedD7mvadW9STYo8MyRVzxYh0UFKMmtlmfphVP1uy9gxEDb/n08n9rhJe+/J5V066U02ZBBfppbE9cVB7PctDrlcaahBvuSj64s9C/KfR8Z1o0/2YHbSf77QQkYOXu+jsvDSjoG/tc9gybJ/6AMKiENVKxmiqc4/gjX9bcx9NysBxNRhIDn7S6MDnxO82oGbBG5czI2TTStr+TGAo5qXr+Y38xcdWv25ZWt8LJia930+HulgHp4axBmSRZphhKxFrvYaC0Jkl3UH2NrrWKXXXnLu2kI2kZPGrXyetnJL+zxwHXSrM79zfmMlRo3+TlKgxoYYge/PJaTUAU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(6133799003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026130827099003)(261026140227099003)(261022113327099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022115727099003)(261021135927099003)(261021130227099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cVp3azBtVyttT25OcjZEcUtrNTBicHl6WUVVOHF4cDQ3UVhlZS9aV3FFU25E?=
 =?utf-8?B?bGd3NkZhTExoSjlRNFRkTUJDYStzWTExcjhXSzFoSElsTjRkZ0d5WjkwUTVn?=
 =?utf-8?B?YkdDS1lPQllCd1VLSlNpaTBscnZvUTNMLys4SWx1SEVYZTFEUTR1OGhzYzBM?=
 =?utf-8?B?bERITGRIeUtraHpKL3YrMzRqNHJVY2E4NVJtNzdVNzRId095OEZLSi9xU1NN?=
 =?utf-8?B?aFJJaFdRNmFqNkZJcTJZaGhiazBTazVyOTBsRXBhM0NyZXBoWnorSGFNUlV4?=
 =?utf-8?B?OE9PM0ZUc1BmZXBrY0xLaGRTUnduaWFSOEU1em9RQWdrU1d4b2FQaG5XR0xu?=
 =?utf-8?B?SEl1elk1S09GY0ErOUxEZ252K2JKKzVqQVZsNlBoSElFMytiZURkUnNtN1pO?=
 =?utf-8?B?VU90VEs2ZDFjaWl2dDJhWWljTDE2YXZqNm15UkhDMWJuTG9rVjA3bW1DcnhS?=
 =?utf-8?B?QkxNVENONXluQWZTNU9BWkJQNTk3NWFYbmdLVGtXUloyRllEamh0VXFhZm9R?=
 =?utf-8?B?TUY0R2FrOGMrb2NoNWkvMFM1OVhsVjJ3SDJnWnd1eGxnK1JJcEFqK3oyQS9R?=
 =?utf-8?B?NkJlZUlERWVpY0drUWFJSGxzUTNub0wwMlBmMmoyc0VRZFlIMW1rK09kMFlM?=
 =?utf-8?B?YkVkTUhheERRZGdFVXFHUWJjN2FFbWFyTGFqdG03Um1TdXVTTXRaM1djV21D?=
 =?utf-8?B?S0VNWlhPMEFrdUdzSEM0dUdyNGpZZXVrZWFrQkt4YnJsNThyaWJPZ2pmcEtz?=
 =?utf-8?B?TEtBNDBjanhKQTZ2OTI5NW5xL3pmeGlET2QyQ0lXVlVKWVdTWTdNeCtpOUJP?=
 =?utf-8?B?S3RObHhXOE1DR2JxZ1ZjRkN2ZjlmRFFERm9BTHJ6a2NKa1V0N3FQQW5NRGdj?=
 =?utf-8?B?M3N4ZW5tK0VBVUpEaTUrOXg4ZVJLMUVxUTRoWUZLT1QwN0NVcGg5LzBFVnNj?=
 =?utf-8?B?SjQxWGhkUi8rNDdxSWphZUVlWHFQd1AxbVRyTEJUMWtPamcwaXBFKytDY3I2?=
 =?utf-8?B?UjlZVDFwTkYwZnQ4QWVCSlE0WmNIRzFMWnVxdEJvZ1BMSzdTYUFBS2R3TWR5?=
 =?utf-8?B?c0dNb252QUxJa2EvM2cwOHJZZGEzWGp1bE5pVWh0ZDZkNTl2NkI4bkg2SHkz?=
 =?utf-8?B?YUNqUnhwZSthQ3ZrNzl2UEZzVnNVeURTTG4wT29ZeWNhWkd1QUJFZlBOTjVa?=
 =?utf-8?B?NGdYQUpnM1NUSFZPUUZXTCtDcVlSUENQWnNlcU9ZS0x6bnpvL0pYQmluVGJC?=
 =?utf-8?B?eHYzcy9PZm44NjlTdmpUby9yajh4eUtreFpjaXh5eUtFWGx0TU9yWW8reEp4?=
 =?utf-8?B?QTFNOEFwOWJHYmNvSUViTHhhcSsrYm42QzE1Q3RSRk5kNEx4TytZN21pT0RT?=
 =?utf-8?B?UkdmZUtKQjJhandWZ3RaNlIxaWN0NW1aNktvbDBJUlJja21DOXJqSFhaUk5F?=
 =?utf-8?B?TGhQclBLRVRWTUJlMjJUSFFqNUhERkluUEFUczJIK2Z1c1VERER2R1plL2Zy?=
 =?utf-8?B?OC9tOXRNaVprbXFYRkJxbGtlY25MTjdKempjdlVaN2d4aUlOQkJ1YktUK0o0?=
 =?utf-8?B?eGovb0lLaEd1UzFza1FESEdsYWdNT3lQSFI0ZnJTWHlkY1pQMDZLaWlXckVj?=
 =?utf-8?B?LzZCZXVUeVJ4MFdUVXRkZHpHSmEwNFpJZlJBQm9KdW41Q0d3YXdPbDBJdmcv?=
 =?utf-8?B?aVpFMU9VcmFlYU4yWk5ZY2U4VUQ1QzQ0eWw1VjdmTjFhNytqRzJCL0VEM2V5?=
 =?utf-8?B?ay9Td1pVaVpQbUloRWZFYkdXU0wrUUY0K1BRRDl2N1RKdWxHaG9VcmJxcVA3?=
 =?utf-8?B?dEJaUTg3djZCN2Z0Yk5zM3pjaTJPRGNlN0RVeStxeDN4cHVrcWRCWnBJU1hm?=
 =?utf-8?B?clRtUGJ6dVFDYUViOHRFWDU0MEo0UWJ2a2xLL2xwL01yTGI1ZFl5c0tIVC93?=
 =?utf-8?B?SXcyc0d2Z29pYzZKSDhPdk5EU1I5WWRaZXZtWjZHRzBsa1NoeWVIVFFZM29H?=
 =?utf-8?B?MkhMMWY2YW9CckRFQWNYcVdZNndURDY4N2syc3c3VzhMajdBamZvaGlsZys0?=
 =?utf-8?B?QzFlV2Q0WXpCUDdFVS81SlRDeU05eXVLcHkvemhIWURMMjhHdnBCUmJMVmpm?=
 =?utf-8?B?TE9FdnhhR2xkR2pxWFZ2SE5pSGRYeDl2UmQ1UWpQcUtZSnNHZTVMODNYUEZC?=
 =?utf-8?B?NGpYUU9BQzE5UmJLMHB4a2hQUU1qZ2lJVHVoV1B4QTQ1eGFyZnFqU2JxaWlx?=
 =?utf-8?B?Um9EYVEwSTNDMUxNRjVCYjJjVXgxbkpnbmJ4ck1tdGtRZFdjTVowaEsrMWhI?=
 =?utf-8?B?TkpHTDdHMk8vVm9tQitweWVCdHpKRzJ4R0RFNmI2VER3V1VVdVN4QT09?=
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
X-Exchange-RoutingPolicyChecked: aKe941KG0oulY/AFpYNaIqoOrvY+Mif6c9VMAPeJKdmgI1E5yMQanX5eSErkDviwbndFZPrgZYenDaEMv6jljovxSuwm2fsQxpMA5Xlj74mT2R2UfpOEoRh19r6Nn+UO4LLcQ8lVNZs+j3w6/2wIG13xDm8siT0AWkVNQ7LCG/Lq/LygVSmR+WhB1esfRYw6nTidYar2Kjm/QuZtaYJ9U1j/djL0SfFmOkkEgLmhyGAk5+Ai3X4B/8C4vMF7RxAlepersH5cY1KkvjgKWszIUBvTWw9V7LeSX655lZBCNPhrd7ZAsp95KNg+ItNLrBCPGyXnuLxw3MVMKWM+nLtkhg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: ef9b7424-6c28-4bc1-075f-08df4efe7f34
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:25:07.2344
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yRwH+6hpLEHnGh/bEOYQgx8bl5kki67EkT8OyoN0vlY2e7pvGYPwCssz4krUSN3Z2LVWDt5h6CP0hpd6foNgmA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR84MB3769
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX/1U0x31CTXOt
 AatsnIYhyFloEysZzE+zQQjJL3d/d4RpKm7aRTNHMAUdOUZ68SFSaAhjAmZlAOcYdJIMuFOx9Nk
 6cYxJbfehY7trBlcGVkxxSEpomiZthA=
X-Proofpoint-GUID: DqsWiQqQx1s3VoUuPiTyFe1gm3cprlik
X-Authority-Analysis: v=2.4 cv=BoIIUoX5 c=1 sm=1 tr=0 ts=6b0da367 cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=ZSrvDirOKP4VPF05hnFf:22
 a=OUXY8nFuAAAA:8 a=VwQbUJbxAAAA:8 a=33Pbe6X3Mi-oXVZ_iAsA:9 a=QEXdDO2ut3YA:10
 a=cAcMbU7R10T-QSRYIcO_:22
X-Proofpoint-ORIG-GUID: mYkn285uoOpCwl2Kguxk8f1r3QgWqwPP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfXyVYbld/g6xc3
 mrni4BUXcqRwf76JHkglT52HsAraBAoMD2R8+Rx4fFVTtlcKwj1hv6PgBmSD49cr4XlomO17w/w
 9EeSRyotun14bLMBN+EqdQjEN7YIKo3Z12rUK2grBHjGREjbNaeEfFzTlEaAaWGXuEKYnU0Y3uy
 iOvNl8+CKiGnb5ptG6LePYjt68laRfL9zeC/ha/936FZsrZLZSGN7U9OC47UQXVowR1jGonMvW5
 aWwMPR8eaKgMJgDeW/0b9Iaxsuo16fB6m1JXLv6raBmM7OzDz3AhWD6iYHWX8RXLOfH0rYqCpN0
 y/h2H/jpY4kXFb3PDJNVwuaaxuzulInUsl+O+L+l4Q94IuQh12IPxDU97Y3TyI6LI/62v4wHRnN
 zWonzUABheEurL59myTQ3toPubK21Q6L8sdapMUI1nGZfXOeOv9PRfgX8/PQEyidIawVwUEo+nt
 gu+IKmOU7hOYyWGVoAw==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 clxscore=1011 adultscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300065

RnJvbTogU2FubWFuIFByYWRoYW4gPHBzYW5tYW5AanVuaXBlci5uZXQ+CgpUaGUgbnZtZW0gY29y
ZSBwYXNzZXMgdGhlIHJlcXVlc3RlZCBvZmZzZXQgYW5kIGxlbmd0aCB0byB0aGUgcHJvdmlkZXIK
Y2FsbGJhY2tzIHdpdGhvdXQgY2hlY2tpbmcgdGhlbSBhZ2FpbnN0IHRoZSBkZXZpY2Ugc2l6ZS4g
VGhlIHN5c2ZzCmJpbmFyeSBhdHRyaWJ1dGUgaXMgYm91bmRlZCBieSBpdHMgc2l6ZSwgYnV0IHRo
ZSBpbi1rZXJuZWwgZGV2aWNlIGFuZApjZWxsIEFQSXMgYXJlIG5vdCwgc28gYSBjYWxsZXIgY2Fu
IHJlcXVlc3QgYSByYW5nZSB0aGF0IGV4dGVuZHMgcGFzdAp0aGUgZW5kIG9mIHRoZSBkZXZpY2Uu
CgpBZGQgYSBib3VuZHMgY2hlY2sgdG8gbnZtZW1fYWNjZXNzX2xvY2tlZCgpLCB0aGUgY29tbW9u
IGVudHJ5IHBvaW50IGZvcgpkZXZpY2UgYW5kIGNlbGwgcmVhZHMgYW5kIHdyaXRlcywgc28gb3V0
LW9mLXJhbmdlIHJlcXVlc3RzIGFyZSByZWplY3RlZApiZWZvcmUga2VlcG91dCBwcm9jZXNzaW5n
IG9yIHByb3ZpZGVyIGFjY2VzcywgcmF0aGVyIHRoYW4gcmVseWluZyBvbgplYWNoIHByb3ZpZGVy
IHRvIHZhbGlkYXRlLiBUaGUgc3VidHJhY3Rpb24tYmFzZWQgdGVzdCBhdm9pZHMgYW4Kb2Zmc2V0
ICsgYnl0ZXMgb3ZlcmZsb3cuCgpGaXhlczogNjlhYmE3OTQ4Y2JlICgibnZtZW06IEFkZCBhIHNp
bXBsZSBOVk1FTSBmcmFtZXdvcmsgZm9yIGNvbnN1bWVycyIpClN1Z2dlc3RlZC1ieTogU3Jpbml2
YXMgS2FuZGFnYXRsYSA8c3JpbmlAa2VybmVsLm9yZz4KQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmcKU2lnbmVkLW9mZi1ieTogU2FubWFuIFByYWRoYW4gPHBzYW5tYW5AanVuaXBlci5uZXQ+Ci0t
LQoKQ2hhbmdlcyBpbiB2MzoKLSBSZWJhc2Ugb250byBudm1lbS1uZXh0LiBDZWxsIHJlYWRzIGFu
ZCB3cml0ZXMgdGhlcmUgbm8gbG9uZ2VyIGdvCiAgdGhyb3VnaCBudm1lbV9yZWdfcmVhZCgpL252
bWVtX3JlZ193cml0ZSgpLCBzbyBtb3ZlIHRoZSBjaGVjayBpbnRvCiAgbnZtZW1fYWNjZXNzX2xv
Y2tlZCgpLCB3aGljaCBhbGwgZGV2aWNlIGFuZCBjZWxsIGFjY2Vzc2VzIHNoYXJlLgogIENvdmVy
YWdlIGlzIHVuY2hhbmdlZCBmcm9tIHYyLgoKQ2hhbmdlcyBpbiB2MjoKLSBOZXcgcGF0Y2g6IGFk
ZCB0aGUgcmFuZ2UgY2hlY2sgaW4gdGhlIG52bWVtIGNvcmUgaW5zdGVhZCBvZiB0aGUgc3ByZAog
IHByb3ZpZGVyLgoKQ29tcGlsZS10ZXN0ZWQgb25seS4KCk5vdGUgZm9yIHN0YWJsZTogdHJlZXMg
d2l0aG91dCAibnZtZW06IGRyYWluIGtlZXBvdXQgYW5kIGNlbGwKcG9zdC1wcm9jZXNzaW5nIGFj
Y2Vzc2VzIiBkbyBub3QgaGF2ZSBudm1lbV9hY2Nlc3NfbG9ja2VkKCkuIFRoZSB2Mgp2ZXJzaW9u
IG9mIHRoaXMgcGF0Y2gsIHdoaWNoIGFkZHMgdGhlIGNoZWNrIHRvIG52bWVtX3JlZ19yZWFkKCkg
YW5kCm52bWVtX3JlZ193cml0ZSgpLCBzdGlsbCBhcHBsaWVzIHRoZXJlIChjaGVja2VkIG9uIGxp
bnV4LTYuMTIueSkuCgogZHJpdmVycy9udm1lbS9jb3JlLmMgfCAzICsrKwogMSBmaWxlIGNoYW5n
ZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbnZtZW0vY29yZS5jIGIv
ZHJpdmVycy9udm1lbS9jb3JlLmMKaW5kZXggNmY0NTEyOTNiMjgyLi5jZjI2MzYzM2E0YTIgMTAw
NjQ0Ci0tLSBhL2RyaXZlcnMvbnZtZW0vY29yZS5jCisrKyBiL2RyaXZlcnMvbnZtZW0vY29yZS5j
CkBAIC05Myw2ICs5Myw5IEBAIHN0YXRpYyBpbnQgbnZtZW1fYWNjZXNzX2xvY2tlZChzdHJ1Y3Qg
bnZtZW1fZGV2aWNlICpudm1lbSwKIAljb25zdCBzdHJ1Y3QgbnZtZW1fa2VlcG91dCAqa2VlcG91
dGVuZDsKIAlpbnQgcmM7CiAKKwlpZiAob2Zmc2V0ID4gbnZtZW0tPnNpemUgfHwgYnl0ZXMgPiBu
dm1lbS0+c2l6ZSAtIG9mZnNldCkKKwkJcmV0dXJuIC1FUkFOR0U7CisKIAlpZiAoIW52bWVtLT5u
a2VlcG91dCkKIAkJcmV0dXJuIG52bWVtX2FjY2Vzc19jaHVuayhudm1lbSwgb3BzLCBvZmZzZXQs
IHZhbCwgYnl0ZXMsIHdyaXRlKTsKIAotLSAKMi4zNC4xCgo=
