Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615011;
	b=WZ3+2W3EPtGpxjV11hn7PkP3zJZLRUvVLXFNtZxi8Xu2hMRI8xq+LwhoLOtxvihINjM8
	 Xtl0ZYuvzwRUN/XwKeIKyBn0L7xB0Ui0IzwKBiE3XLFZfk3azxgXNfZeeoU803Z4fthbj
	 N66X+PQhqwYAh3drZa1/QNnl+n2I2NA1xIi2w/lZZkuEF+yMZ6RDtYtYAASWNhOtQsbJ4
	 cjsVpP86M04n9wWZLDaowvJGnP0H33Jblf0FybKBPYfQbZZFI0Al513A6TUroft2evi7X
	 bGSsfJ03z669WbPtJP8rZxhnTqpAUDBMMQS2xUXkAg/wA3tnfrOUHZHSOBceadizQYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GHMwqr7dj8LqGk25vGRC19HRn1nL0TPlMz+NH2ss6G8=;
	b=RYYzmOIk66fDSjjlM6LQIewAIhuRi4Uy+LO7K3R4uivqAaJIwqNEiBG8N5rI/M6ycjHK
	 2dwzuYdsFBJzZqYl4wAOBp0RHUlbu/AWX8N+P5Yoat5u/fZaILl6W/LAObl2yGTlLO/hf
	 00w2BOP7tgAOVlDt7xVGnG2Ntk1qHESJEsK4gJOVra/1rYIsxLvffVac/jdrzGX2Nb2DE
	 Sr+xkpfxgXiX91dllnrbqSLromNn5AopPfm8N6jrS24+Rgldm+U9YUu9Y3MykTP6ZI2Pw
	 bf5Yulj+Ah0pFdR93ePbkztPxcnSR25BpVVQn8MNjIgeZS8WRWVxyF4VkbqRbnZH/yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=UT5kYFXh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66E6606A32D;
	Fri, 18 Dec 2026 17:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66E6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=UT5kYFXh
Received: from pps.filterd (m0150242.ppops.net [127.0.0.1])
	by mx0a-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFvwoA2317709;
	Fri, 18 Dec 2026 17:29:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps0720; bh=GH
	Mwqr7dj8LqGk25vGRC19HRn1nL0TPlMz+NH2ss6G8=; b=UT5kYFXheKQ6/vYOHT
	2QWj7FYyV1RB+3SDPXAZKROf/uC845Bud8WozTPY63Ln6hRHTOY7DAUUAkvEiQka
	CxXykCDY0KrcRt7qmEJB7iYxlXi1G5e0avQX1tBvE+zz+EoF42fCa/lIEHB5oX3R
	btTteZmPXbhKy+aIVtqkN4w17f0SxwBi8N5i4sBM9KvIhE16p0ImESueWnisD6Wo
	+gmt8uP17lUrz92Z9uafBGDqglbLFK3GNj05p5/R0lx1f3sw2d3TJEw0v5fQDv0z
	M9kj5Ql537xy/AATKKm8QAVWMGT67RwzIKeDGvSsyqhfAXX55wk9/1VhsSiNy4OP
	cHiQ==
Received: from p1lg14881.it.hpe.com (p1lg14881.it.hpe.com [16.230.97.202])
	by mx0a-002e3701.pphosted.com (PPS) with ESMTPS id 4jn395ch26-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 17:29:03 +0000 (GMT)
Received: from p1wg14925.americas.hpqcorp.net (unknown [10.119.18.114])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14881.it.hpe.com (Postfix) with ESMTPS id 20E25805E97;
	Fri, 18 Dec 2026 17:29:03 +0000 (UTC)
Received: from p1wg14923.americas.hpqcorp.net (10.119.18.111) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 18 Dec 2026 05:28:52 -1200
Received: from P1WG14918.americas.hpqcorp.net (16.230.19.121) by
 p1wg14923.americas.hpqcorp.net (10.119.18.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Fri, 18 Dec 2026 05:28:52 -1200
Received: from PH0PR07CU006.outbound.protection.outlook.com (192.58.206.38) by
 edge.it.hpe.com (16.230.19.121) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Fri, 18 Dec
 2026 17:28:51 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MaaWYPD9MGm7zUwhkI8VuzIOIf2aLJAkt+/FZXuCKyn7QF5FhyH81TwV3JcN7crLFsGaHel/y5rD2USCWmTDIIczm1Xs0E7sUNb9S9DzlG/XuaN2ClwO9Y+3ZyKg0MzkmwbKEDdWDPWGEZXYBg6pDSED05+9S4AbU/NNeBMflBqKJXXe6gcx9VgSKCZej9k8a17VG8DA3BhN07qDtSQRT29fU10TfZuum0ExW0fzxZYhHZPr15FT2Blx687IlAsd6sfKeH8qxt0rTQ/RQqYlEDcP57ugmXt0ncelbgzu15RGjkFF5qQMUEya+3AIXOIdHh8KDUTRKaq+/+lVEpcA4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GHMwqr7dj8LqGk25vGRC19HRn1nL0TPlMz+NH2ss6G8=;
 b=AMZE1pu/clE9Td1A3KcQeBgFATwOp7oVeIE/rwFiX+oIkgJVnMNyP5GEhjw7TiI6kytahqdPgzLaSQnNiiw8zhU5yEhvZaxHdxaZJlrVXLZM4aA4Ycex62zGWkFG3inmC2n0c5Dm77GqvbJhBQCivlza/tCYfL7MrsolUppfb/RzK6xZMcBl0J7hzEX7ZoUlR5VK06ydeOBWDa/roD9F4br1O9frG9Odc7nHj3VyL4SabHgsgq2elcu1oSzWNSsK0yrMAJerOJKLoWqj6YyFBKOCJwGEt70zfDyAdalsvsOGUlBa4x57XfdofIryagZKGSqOHQjq8DK7E7RlhUOoVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by SN7PR84MB3135.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:806:26d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 17:28:49 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:28:49 +0000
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
Thread-Index: AQHdjwosEkpnyCkEHke7QyKhdciAerdjAs2AgAABGoCAAAQ+AIAABDwA
Date: Fri, 18 Dec 2026 17:28:49 +0000
Message-ID: <20261218172844.1144832-1-sanman.pradhan@hpe.com>
References: <20261218160926.1140775-1-sanman.pradhan@hpe.com>
 <a6cfbd99-fcba-45fd-9e96-1be8d53a00dd@roeck-us.net>
 <20261218165823.1142800-1-sanman.pradhan@hpe.com>
 <463f9cdc-de25-4bf5-b03a-53d2ab91639c@roeck-us.net>
In-Reply-To: <463f9cdc-de25-4bf5-b03a-53d2ab91639c@roeck-us.net>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|SN7PR84MB3135:EE_
x-ms-office365-filtering-correlation-id: e6f8b8e1-307b-4bf8-fb1e-08df5d2c6106
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|22082099003|38070700021|10067099003|18002099003|261026121527099003|261021123027099003|261022075727099003|56012099006|4143699003;
x-microsoft-antispam-message-info: FNXne5f3tohkl4AJpU2MRtASzTRcBpDvT1zd4x7fpq6aBOlJcehvsoNBZC95/Onb0SPK+LMAJoXSkIXW/mDhGkcX2iOhAPI+5tVjp3ZsZScxiXHdVR6U+PIYU46vg7O2CtLB74Pq60QQYR9oMkDgKpbgpifaAHb8BbhV5JDnT14r6Pw6tipsdNzh3K23F0vnX0beM2sZukG4VdaLZColxVf7tMduVwLkltGR9tBZTJ9Cc5aPZZumzFR9uyG92w557S2SiQGU8WolSb4yCniu+SGhCK5Hdgz5R1KBAHTf+62OpZu1f8cSF7nFuWYsUJYl1sRir/9HH2U7cFTCa2HYClTmjBPs8Yx7YALk/fArXHEHL2JBZsxEpNaYeziUXXcjaDAT2JGj3p+PlEXJ3aNFb7klxHGMCOTHzJLYW1t4RiwibRx1sIY2HFA12bsloU0G83+S4FF1DPsTpGhnWe4IyQu0PYcQN0YknNZhoBtEjfIoA5XihSQ7M1OYEmyCFmq7a+uPM5BEqFX6qRUfdPT6+f1qW2DWS12FTKjnTua9QSohVtCB+RjApMvMULIL2pl2Ypx4hc00JjEoPCLD31CGUsFPb5EV90jHzCaMkMyLnLW59BZzxpLff5ShvX1CKmtj0oKgJYNOsXwJJWm54M9q3EPwQ5MrjIR0uIHfQm/cgIGe/nGoyRFnOk30tCR5b75OFAm6ujKDR68dQWbNus/tueTEWdSoT9Dm7ja1k6+X1ns=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(38070700021)(10067099003)(18002099003)(261026121527099003)(261021123027099003)(261022075727099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K2daV2prYWZRTk92ZXdTMEVjZlFXdXozTFh1b1hoNHNWY1c1S1lqMFJ2cnhp?=
 =?utf-8?B?NC9tZ05IQTgxTHR0M1dmSW1PYmZLRC9EUStIdE9XR3dPcmlrbStMOSs4VG13?=
 =?utf-8?B?RU5IZ0hEaUl2dTNCUnlUZE9hUnh0RmdSbWFjMTB4TGZIbUNkSWFadlZXT2Z4?=
 =?utf-8?B?UWdFa01nWDBuK1FqekRKYktheHpkRU1jOG9SekRnSkM0Y1lWUUp3NGs5MnVk?=
 =?utf-8?B?dlgyaFppTVZQNFljQUZOUDlYa3QzSjl6QWZvYms2UEdIelQvbmozaEM2ODJB?=
 =?utf-8?B?M1IzVmRkbDFFVUVSeHliSG8rMUY5R2VqOGN4Zkk4TG5kOGhCRDlRMVpSd0E5?=
 =?utf-8?B?VWl5M1dCdHArdkx2cnYxTElzck90NTJWSzhaWFdRdW14MXM1NVpFSWdVN2J2?=
 =?utf-8?B?NXB0Y25zcmVwU01lNzBraUhJTEhKeVlFZm90eWpvRVloTVFsNHZKRGpaMXY0?=
 =?utf-8?B?VFA3bkRuS090clozTUlwaXJzb2FKWWNXaVJFMXh3QnJGb2MvcHU3cGtTaFlI?=
 =?utf-8?B?UzlHWkdTS21WTVQvbzhrT1NXNlpGYkczdmxKMTFWYkNZYXJXdVcraGswbFBQ?=
 =?utf-8?B?a2JMQ3NTVHlwekpBd3RDMk1Yb0tUMGxMQ3lTbjlPaDRMQVBxUHd0Y2xXYlhH?=
 =?utf-8?B?eG9zcjVGQlQwN25hbWJMalViMlEraTlwcnVCN1ZTbStmNFM5ZVlNNEtsUXF1?=
 =?utf-8?B?Uk9aWXd0VkdrbFdnRnd2V0VkUldnRmhsYllqWTJYWUtjZmRjS2JKb3RIWnI3?=
 =?utf-8?B?RlJsZGl6c0lJY1I0ejBHTUZpTkZ6VEkyNUNhWEV1MnZVMFdWNUg5djFzSkZ2?=
 =?utf-8?B?U0tNeUZ6TmRXY1VuV0k5MlRxMGs0TjNkQ25kSmsyTTAvaTl1Mm1Sczd0UE92?=
 =?utf-8?B?dHA5NDVDZGErWEdHcEVrOHBwODR1bUJrdFBKZGVIWWNOWGc3cDlGREtycTFK?=
 =?utf-8?B?a0UyNmNpQUNxcUxyRlVHQm9TSnFEdGEzM1BXU2ZOeVkyZGNqNGJkeDFYaFpo?=
 =?utf-8?B?Z0sybGVCYnZsdDROcWU0bEdncGwyaUJMMDVvY3V2ZWFOSlI2alNKa1h0cTVY?=
 =?utf-8?B?UThxZ1h4YnlRdG9VQXdKYktlQkZYR3hTc2pmOVg0M2F3RHhXY1NRT2ZIUHBV?=
 =?utf-8?B?Q21SQWJRdmx2M2NhS2hnT0hRdC9zbDNWNkpteUZnKytZUnFkajdZUDZQZlNi?=
 =?utf-8?B?UXhEZFozUUNwcWo4UnY5TjgrWHVaMlBpNmdIRjVHZFFQNkFnNk8rcG1XeGRs?=
 =?utf-8?B?V3hIalVOT25IdnFjU3RPRFVBSCs0ZGdzSEI1Y0RaNzNYZHN3aVg4VVF4c2p2?=
 =?utf-8?B?MElUTnAxcU5Mc2lNYWRkenl4L29UNUwrQWRveVlRZmNqdkVZcmxUQmZUMkVl?=
 =?utf-8?B?ZHlrUmk3cTVOL2tqOEljK0p1bHFRbDZIRmFreG1HQWNOYk82SDNqSjNWSHRl?=
 =?utf-8?B?WG1oV2ZheWIrUmkxcmNabUhWcTB2SVI0UVkxWDB4eFpjSS9DT0ZWenhlei8v?=
 =?utf-8?B?ZGdUaDE5elI4aCtOYndjYTBpUThJQndQR2dWNW5wc1h2YWFjRDBMU1FwNGha?=
 =?utf-8?B?WCs1NE1MR0JMckJrTEFmMHQ3Tmgwb21xS0tYU2VObmNCYzcwdnJEMHEvYzBI?=
 =?utf-8?B?SEhLdEo2OEFCODhIQm1VenlxWGtKTU14aWxNeUhqRGtxRU5UZUYvRWFob094?=
 =?utf-8?B?TkFqMXJtL1JDUU95bWVHT0ZUUTNySkhKRmJpTTEwekk3V3FpTnpOWHNrb1JH?=
 =?utf-8?B?YWRJQ0RGbDRNTmY5VHpyTEU2TFl4NkIraXFlR2RXd0tSOUs3TTQwMkg4c2hD?=
 =?utf-8?B?b3dFREtVUWs4aTZ6ZkRQRlI2Zy9FekxJQ1VVM1NsOUkwazFFY2VhcC94d093?=
 =?utf-8?B?bjl6bWYzSVBHdnVVM1laTXFranBWVjBFV0lLMFd3RDBXbmNYcE1sdlJOWGN6?=
 =?utf-8?B?bytLU0V3b0tFd2tnOHdvYWNwSVVQN0hSMDRna3h5WDdLTEZBcHZJeXhqTHVn?=
 =?utf-8?B?WnVWcVlnZ1NyT2xHenMvSWEwV3FFK2VCT0JRMWUvTXUySllZVU82UHRCQ2hM?=
 =?utf-8?B?NVErUThMaDc5ZndFQ0ZDVjJGSXZGazZKQzRncTRiMDI1aWNLay8yb1gxcHB4?=
 =?utf-8?B?U2ZOVjZTQzhvbTFNWjFPbDNoSnhVaGUzSjBWSEtReGMrNGxpRWJ2R2s4ZVpZ?=
 =?utf-8?B?UUFHSXV4a1hLRUtZaXVKcFNXMU1PR1R6ZEpJMlFpN0w3Z04vL2xXTzdVOUhR?=
 =?utf-8?B?QXR0WDZCK09wNDUvSkVNT0QzeXZscTNHSVlzbzlxUllVZFppMnJBOGZYQWZs?=
 =?utf-8?B?cHJoVVRRcHYxWTBGaWo1SW41NENTZTlRN3FuWTFPc0M3d1Z6YmZnUT09?=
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
X-Exchange-RoutingPolicyChecked: JFuAeOn7LikliE9Wi+xxrN0HNPAUO0pXNx2VWJUdakK0bzMaPFpRwvoXRmC3UxaZUSt/poKIWYmkMFQgKfNM0X9lX5JoAg3zSBj3g80CY2HmX5K7Mx3O2s8K6pzxsUvyrIK16Zu916ZMPDyF5dIHl5lhUhvnr9/Qu08y7ujGPQF2yXEcvJ+L+44VfRcVSX3S7ck8REv/7c/W5G4TPoEe8ccLoYBhSoz7lFEer34uFG7q+W7vahf+VHHw3z+csvHlZJeQgBIwfkF3XxriicH+pN7oGCw0jS5t8CklFifHw16vOI7dHw6UV9DLNJa4PnSdGBlT34XEoWFoWD9tzyZJ8w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: e6f8b8e1-307b-4bf8-fb1e-08df5d2c6106
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 17:28:49.7177
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2NnwFIxlljv2BJzjWBQDizFhoULQ/6IFbFSGoeEE1bxPrNXUoekeZGwmXcBp3CtI+msN5kPm6EryJXQsumRmLQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR84MB3135
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX5p0EKx7OboMk
 84b94KIPeqS0IFzfA393w4c95AvUEZjdhv+sUd0VmwwLGh6Why9LeeNJEomDk1jJflvLFQE+7l5
 a5ytezwG7p66y0QqhK6mT0Hby4UylwKbHrjtBlyTxFNDkGuV8x4O0YrTi66AVmvXviETgeKhyT1
 QSGlIHuFZHMmDHQzL4GbmOWqpl9rAy1d6bCpC714pD/+NGW1jxEOYsLMnbCsAGSP3B9+bCl9iuk
 VvqAjsXchGyaRfhqdDA9zTvf4SlV2GDraNqTaRJVBMP1o6f+EG/cYHZL+fUWtFi5fYOv0n0TpwX
 aSvdT3M95Uqt1gfCzLBep8cCiDkNUSyzVYiUKnuIIYvCl0SHjIJIF+U2JuT6jVNXf+kawFkCQhj
 t5kx1kpJWCH45MV9oqVEfYnGlWv9TWqKU2I1oA4cT4ArYxd8uKMwtRlVPWyNdf6OkohOvCnzQ0w
 hrD8nI6yjKpyOQ2oeBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX7EgeMc0o1Zme
 LaUX5hX9jV2wzvvLLyrjmWqQf9GygAITv3BMqvB0g4243O28CSNdEjckTF5NRpBPcz+8UJef/qW
 1tAqwItjUm9DuRvTI6qQCgPbZLy/QSQ=
X-Authority-Analysis: v=2.4 cv=d/xgWhjE c=1 sm=1 tr=0 ts=6b256d60 cx=c_pps
 a=FAnPgvRYq/vnBSvlTDCQOQ==:117 a=FAnPgvRYq/vnBSvlTDCQOQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=J0OTuHAx6l5K1fCpvPfz:22
 a=PexhPl4aZSy7ZUmHHJoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: eGPfeRovz3_nIReCAHV4nrJxeIVK5bbW
X-Proofpoint-GUID: 0ff0eWti5HAbfCGx_WDMMq_gLybTkvcX
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180069

T24gMTIvMTgvMjYgMDk6MTMsIEd1ZW50ZXIgUm9lY2sgd3JvdGU6Cj4gT24gMTIvMTgvMjYgMDg6
NTgsIFByYWRoYW4sIFNhbm1hbiB3cm90ZToKPj4gT24gMTIvMTgvMjYgMDg6NTQsIEd1ZW50ZXIg
Um9lY2sgd3JvdGU6Cj4+PiBPbiAxMi8xOC8yNiAwODowOSwgUHJhZGhhbiwgU2FubWFuIHdyb3Rl
Ogo+Pj4+IHYyOgo+Pj4+IC0gQ29tbWl0IG1lc3NhZ2U6IHBvd2VyMV9jcml0IGluc3RlYWQgb2Yg
cG93ZXIxX21heCwgYW5kIG1lbnRpb24gdGhhdCBhCj4+Pj4gICAgIHZhbHVlIHdyaXR0ZW4gdG8g
cG93ZXIxX2NyaXQgc2V0cyBhbiBhbGVydCBsaW1pdCAxNiB0aW1lcyB0b28gbG93Lgo+Pj4+IC0g
Q29tbWl0IG1lc3NhZ2U6ICJub3cgcmVwb3J0cyIgLT4gImN1cnJlbnRseSByZXBvcnRzIi4KPj4+
Cj4+PiBTb3JyeSwgSSBzZWVtIHRvIGJlIG1pc3Npbmcgc29tZXRoaW5nLiBEb2VzIHRoYXQgc2F5
ICJJIGFtIGRlbGliZXJhdGVseSBub3QKPj4+IGZpeGluZyBhIGJ1ZyAvIGludHJvZHVjaW5nIGEg
YnVnIHdoZW4gd3JpdGluZyB0aGUgcG93ZXIxX2NyaXQgbGltaXQiID8KPj4+Cj4+Pj4gLSBObyBj
b2RlIGNoYW5nZS4KPj4KPj4gTm8sIHNvcnJ5IGZvciB0aGUgY29uZnVzaW5nIHdvcmRpbmcuIFRo
ZSBhbGVydCBsaW1pdCBiZWluZyAxNiB0aW1lcyB0b28KPj4gbG93IGlzIHRoZSBleGlzdGluZyBi
dWcsIGFuZCB0aGlzIHBhdGNoIGZpeGVzIGl0LiAiTm8gY29kZSBjaGFuZ2UiIG9ubHkKPj4gbWVh
bnQgdGhhdCB0aGUgY29kZSBpcyB0aGUgc2FtZSBhcyBpbiB2MS4KPj4KPj4gV3JpdGluZyBwb3dl
cjFfY3JpdCBnb2VzIHRocm91Z2ggaW5hMjI2X2FsZXJ0X3RvX3JlZygpLCB3aGljaCBkaXZpZGVz
IGJ5Cj4+IHBvd2VyX2xzYl91Vywgc28gdGhlIHNhbWUgcG93ZXJfbHNiX2ZhY3RvciBjaGFuZ2Ug
Zml4ZXMgYm90aCByZWFkaW5nIGFuZAo+PiB3cml0aW5nLiBXaXRoIHRoZSBzZXR1cCBmcm9tIHRh
YmxlIDctNCwgd3JpdGluZyAxMDAgVyB0byBwb3dlcjFfY3JpdAo+PiBjdXJyZW50bHkgcHJvZ3Jh
bXMgNjI1IGludG8gdGhlIGFsZXJ0IGxpbWl0IHJlZ2lzdGVyLCB3aGljaCB0aGUgY2hpcAo+PiB0
cmVhdHMgYXMgNi4yNSBXLiBXaXRoIHRoaXMgcGF0Y2ggaXQgcHJvZ3JhbXMgMTAwMDAsIHdoaWNo
IGlzIDEwMCBXLgo+Pgo+PiBJIGNhbiBzZW5kIGEgdjMgdGhhdCBzYXlzIHRoaXMgaW4gdGhlIGNv
bW1pdCBtZXNzYWdlIGlmIHlvdSBwcmVmZXIuCj4+Cj4KPiBQbGVhc2UgZG8uIE1heWJlIHNvbWV0
aGluZyBsaWtlICJTZXQgcG93ZXJfbHNiX2ZhY3RvciB0byAyIHRvIGZpeCBib3RoCj4gcHJvYmxl
bXMiLCBhbmQgY2xhcmlmeSBpbiB0aGUgdmVyc2lvbiBsb2cgdGhhdCB0aGUgY3VycmVudCBjb2Rl
IHdyaXRlcwo+IHRoZSBhbGVydCBsaW1pdCAxNiB0aW1lcyB0b28gbG93LCBub3QgdGhlIG5ldyBj
b2RlLgoKRG9uZSwgSSBzdWJtaXR0ZWQgdjMgd2l0aCB0aGUgcmVxdWVzdGVkIGNoYW5nZXMuCgpU
aGFuayB5b3UuCgpSZWdhcmRzLApTYW5tYW4gUHJhZGhhbgo=
