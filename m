Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610236;
	b=Vsty5SSl6Xl90Hr8UmSWKfCQ0cWEIrEC/SVJ0CDRchWfBybeolHPtAEIN8zFluLk7ppD
	 a6jMHWhCvPrnWiTzRVI5F/JGbkthaspxtsQTL5FHJUocsxOQE0h8O9dhHeXJWN6kFffej
	 tYRjNGAc6nSRa9K2o4FcjXdlog/dJIJ36x9jDuyGDS34qlmBkDVJKO1CmHT94OnUKSF/L
	 V7mGpCaINojlJwiSXzEvSZ/nIpVkAA3KzYU0oI6OxBRXkt8rSjsXMdVoryq5RM5DVLYBX
	 ITxQYWNaMWFUhpzoDvlkEWkgdoMFFzYMw0xhSOplcScN4PKH5C9bYmjNAoapQqSngiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dn1mHSt2NvrcqBt6e1xzsHdLW2SLluGuJ0203MusX1I=;
	b=4IYUnDpvdngVxdz6hma2NQ6oZPlfwKWlQYKNArWjeeLhKHUmZ/ygrRD69UPcpF+ByKge
	 rMSjdAcAHJBDTXLsvsHPjo81NIO2xLjX8R/hMG4FxKqHkR1uc2dVunWUa9ekOLgKZwzrw
	 7FpRxjbBMxmXnaDpBxUOb6O+nJ8z8yY74OWbD9Q6lQy9cOR1SJwSTYw5mLZux58ABFl/4
	 W2bGw+BVAFYDwHc/MIC3DttclrTSTS89jEeBodFAVh8FuPBq2yHqLKwTsbvHYzrwt5rKo
	 apnnyVKAAIAfTkPqXsq48uO752FsMLo7jCWy/bu8rsWb/47ym9MhvRgoJshzaSCi+Og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=TeJKX7v7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE06606A32D;
	Fri, 18 Dec 2026 16:10:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE06606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=TeJKX7v7
Received: from pps.filterd (m0134425.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFseT43586035;
	Fri, 18 Dec 2026 16:09:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps0720; bh=Dn1mHSt2NvrcqBt6e1xzsHdL
	W2SLluGuJ0203MusX1I=; b=TeJKX7v7xxYv6A5LsxwRUhz3HFcNozxCWoOl9O71
	eXiiQH8C0bMAaiJU/c1VtJ2aG7QE/YCpOIukwt8I3NWtdvmJOBSyW21PsGEyzhp4
	yduzjAUmk4eGO/kv8gocJQxWSmUukkTV7rXTQ6SHsagOsq2SQtMKSPWKnV4HgTGE
	JkRDN9KhC1mAY/zOlnX/dnZt3deSh4G+Ah6NCLu5Vh+cGyExEv9TTU9guWUFbE93
	gN5Z7ljdDVd7V4Q1X2Og4LeJ2Qh1cxt+aWVqnBaehbphJkKWopV8SCQU217brucA
	1+q0E558p3ptVwB9Utu88b0TwoOisRut/W9HG70csJlNog==
Received: from p1lg14879.it.hpe.com (p1lg14879.it.hpe.com [16.230.97.200])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jn51jtj0c-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 16:09:40 +0000 (GMT)
Received: from p1wg14926.americas.hpqcorp.net (unknown [10.119.18.115])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14879.it.hpe.com (Postfix) with ESMTPS id 558B313141;
	Fri, 18 Dec 2026 16:09:39 +0000 (UTC)
Received: from p1wg14928.americas.hpqcorp.net (10.119.18.116) by
 p1wg14926.americas.hpqcorp.net (10.119.18.115) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 18 Dec 2026 04:09:39 -1200
Received: from p1wg14919.americas.hpqcorp.net (16.230.19.122) by
 p1wg14928.americas.hpqcorp.net (10.119.18.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Fri, 18 Dec 2026 04:09:39 -1200
Received: from CO1PR07CU001.outbound.protection.outlook.com (192.58.206.38) by
 edge.it.hpe.com (16.230.19.122) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Fri, 18 Dec
 2026 04:09:38 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BP6t2aSeOAfvdi0XseADOTZpgBvUPLYSC7BqtmAKDkC6WoQxxCPnq7xMCoueyCbFCatd2jKLpqnBOfWa1sKxnrBjLvds0lUyql4sg/YC5sfmC9TjHN8LDDuITogEsz3My15CNjPaOC6PyUkYA48oGnxcAmFBY4ZgA6etBA5jJh2wMKL6BoQr5hbOpxG2zJU/QKeJTMpoCa5GAw/B5s52zHm67FzCDwYTazACdbZgehwnRGabaS2xqEJw9ZFuf7gBungI6ipdHyj5A7RJ3r4WV3TiJyZ/wWqwRHpZzDfSGCuwaMsfTCNW9XzsLiZIyEjS48cf1nCTEc0Y5tmvlBvwIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dn1mHSt2NvrcqBt6e1xzsHdLW2SLluGuJ0203MusX1I=;
 b=CnYAfUlMUlFRzHTMCVzbRwG9lHIgRrsfmPb5rpVbAD2n4BSn+68M9EQZPFlZLQu0HvzSpiay4tO8JgYmUAbbmggU5WPd9/sylCiyZE0knYaI2WTSVZQ9/7Th1CXT4ZwbAh0RcPHjY44gcYHKkfhyjO77xP6CnHMsPA5Bc44CRp4PcV35o4I9+rzjut6fEAGDYC8NpktUm24F+yjEqWv1DJ8+KBHK+VLNjhe1x8rgRYdoMgg+agFZ+61LLQd3j1kY9Ipf4TPrnMOFMXj2GZZfu5nBZdu2YC+Tjdv2ZmowGhkoSkdNIW/hwDUR4Qkf8JveJgLy3HAvd4cH6uy4fIzYEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by MW4PR84MB1850.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1b1::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 16:09:34 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 16:09:34 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Guenter Roeck <linux@roeck-us.net>
CC: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
        Jonas Rebmann
	<jre@pengutronix.de>,
        Ian Ray <ian.ray@gehealthcare.com>,
        Sanman Pradhan
	<psanman@juniper.net>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v2] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Topic: [PATCH v2] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Index: AQHdjwosEkpnyCkEHke7QyKhdciAeg==
Date: Fri, 18 Dec 2026 16:09:34 +0000
Message-ID: <20261218160926.1140775-1-sanman.pradhan@hpe.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|MW4PR84MB1850:EE_
x-ms-office365-filtering-correlation-id: b15f0ed8-f918-4d3a-1259-08df5d214ed1
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|376014|1800799024|23010399003|56012099006|38070700021|18002099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 4ycpUTBeNvXTr/IXfaj4bPylhPXI7dAHjHL27bwfJE+E+Vp/rnDx96YP+/e78zNwG5SWB+vQzN94vRIrX2tEJ8msS97UgBZ69b9nwIUcuae6cU27glGk6/tbq4XD22C6H/GHk1BuoP5rqb2SggFvrXm3IP9Ks6a2672x8Fv8GHASz1TObUW1uSPYWaY9ei/WV23c3SfdEwwQMxDSevB9dvLZn9+R6UUmeHGZwIQb/F84MHZWy0aejsXyXriXmsumlePp8aVIS4NzyUcYkzuGr9VR0QfaIJLpatlquH6pjcFvWpFXjUXrla5NNNXf9A7+XcydRufPdIvrYeiohm7btLU7dWOwkieA8+LHGw0pRf/kY72pvPMXXLc5GnOYGtswuXUA7reltwveh2MIqiAfh2T6CK2C5/srVn2H709AIP0o9DPZPEvgQG3mEYSq3Gp2l5mXZd5ZX7ZCQIOGI2eqk3/FPSqhYQ+tMBB8Cylt6lP3mTtIDkjOil2pjUNHROc6L1iWYrdLCg4k7wTN3SpCUEzlXKV2ap+J9tsCMoPMA6CA7Hzd/Ys6MQxoJc6UaAsbwpmHyZsAacwjDbKVSaBqnlMHOdePELQ2uphBcLSU0p3EVqLgPTGNPNdrBIX41r4CO4bHhVqc1FB+KBCiAQfY23F+7KUUOxMXguyMrYt7kMqdse6vqIqPrb42m0WXZHzG
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(56012099006)(38070700021)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MUplcWRxY0h1Q05qV2JZZys1ZjNacjcxV09mL2lrL0MwdEZYR0FsL0dxUjgz?=
 =?utf-8?B?T3FLSXpnUmx2N2NrY3IwOFdOMVFpZllIa1RvTEZjMkY3RE03SEQyRXZOTzNr?=
 =?utf-8?B?TVBnTmltTkVYNnc5dDdobEtZRHpMMzA1eE43T2xvMEx0V1NhN25tZFI5SUxo?=
 =?utf-8?B?TVJzbnY4V0Q2U2ZMSk9rR24waS9tV3ZDLzNBaktwb1VXeXRybDFJN3NhZFNl?=
 =?utf-8?B?enRMZFBZYmdpSWRpTStEWDhGaXpRK0Y2bUQzOC9UQ2tXdVpBQ0tneSt2d3l1?=
 =?utf-8?B?ZGU4MGY5R1FYLzlHWnArUTBkdFdTQXA1a2pqSFZOS0VWZ2hScnZIS01oMzdy?=
 =?utf-8?B?aVV6UTc0TkM1bzZRT1d4UWNpakhBSDF4d0FHQ2NQQTU3TFlxaGJ2ci9nYjh1?=
 =?utf-8?B?NzhzeXZBUDI3Z3dvejY0Q1BGcmhqSVNKRkkvUzVNMlJ0QjNXMWxXZ0JTcmVp?=
 =?utf-8?B?NXlOY05UbFNNd08wQ2gvYmllK2txeW52NmJ0UlMrUEJESFcvNGp4SDI2YUNi?=
 =?utf-8?B?ZDJkcGZPTGlVUTlyWWp6Rnk1a0pqa1YyTm9vSEQvYU00NUtBeHg5SHF1VWlW?=
 =?utf-8?B?Z3NTTkJ0Y1FJNjNXT3Zka1JBVFd2WXc1TnZ1U0RnZDd2N3VjOVJLSHJVbE9q?=
 =?utf-8?B?Q1JxNVRDeFlVMDdzUnZ2NDZlRnNOWm12MVVUWjNyaFZIaUZMYkZyVXgvR2VD?=
 =?utf-8?B?Qi9LUndDbHlSMXZpVzNHRWNkalNwenh1N3N1Y3V2akVYbC9aNGo5eXJtQ2hL?=
 =?utf-8?B?Qk9hM2Nxc21YbWVOeXdwM2RHZmZrTCt6MEV2c3lkNDBTY1NMV3BkRDRHVzlk?=
 =?utf-8?B?NDJ6U1BGWnZ3N2dmSUFvb0RleDBtU09lcFpuNjVJMXVyQ3BITSt4M2lGK29s?=
 =?utf-8?B?RVBkMTBYK3ZrODdreEcrMWZEUFM1WTUvcFQ3eWxxWXEwWXdzdXRIQ0JBKzUr?=
 =?utf-8?B?QWZSZE5WMEIwclJJeFpneHZGa3ZWaGhvaFF3Unpqang5SDRTN2hrYVl2eVVJ?=
 =?utf-8?B?ZzBSckIrSXdNSDN1Mk4wTXBhZHBuQ3NDTUJEYVhudHRkQVBHdTluOWVodHlQ?=
 =?utf-8?B?SXpCc3p2Ym44eHlNK1NydFVCcGR1ekNIZzF3WGszdzRaR1h6cHRhbnA5WG0x?=
 =?utf-8?B?ZWljMFptbTRJOFNHUU9JMWxPNjhKY3BSVnYzVTZBdS9JT1czL2phN0FjL1hN?=
 =?utf-8?B?czZSY1hmNWJXWFV4aWlXU21uZE03b0F1cERRRmpGS0FtdXZYTTNjNlJJTU9C?=
 =?utf-8?B?ZWNRbExrS0t6T0JneU90eUFZYjQwSHBjbW50WUMzMGk3bTRYWFlORkE2Mnph?=
 =?utf-8?B?aldHT3hqblZkSHk0NHIrNUNwd0NNblF0bjVCalRsUTdUbWE5UXNzams3VkFr?=
 =?utf-8?B?WGNiR3orR1g4SFJrYlB6dzNtNDV0QW5Da0ZubkNmTy9vWFdjMzRIcGZWU0Rm?=
 =?utf-8?B?M0pVWnhaZDVjMGJpeVZROHJLWUphSXFZS1J0YlhlRlE5cmt3V0wwVHdmYkQ2?=
 =?utf-8?B?Q251UGJhcWYrNndvdnNLSTloSUd5QmRBVU1Ma2NvUWpLR2NKcGorYVQ4VlhO?=
 =?utf-8?B?SFdMdGlZTk1MMkFLdmo5R0lzTWZrUS9acHIzdjJPQlk3cjJ2RmdIditBdkFG?=
 =?utf-8?B?MWJBaHpBZEJXaEVMd1p3L3RNUHJSRXRkOHNsT1ZpeFNGS1FzQWRUekk4MWZl?=
 =?utf-8?B?UG44OWpYcUVubXVkNlI0MUpXVjZmWXBxWkV3SWlMZW85ZHhOeGd0b3NRR2NZ?=
 =?utf-8?B?OEpGaXJUUXphMEdpa0R0ZmN4UUNiekc0Q2JqMFRVbGdydDU1ZUM0ZFdGR2s0?=
 =?utf-8?B?VFVwdUQ5STVqQTNLR0V6NndpUXJDMGNpbkRwdkVvRXhLeGw3NUZPdTFRd2Rh?=
 =?utf-8?B?NHg4Mm5YdXI3K3hXVXlmb25FMXRCQmhlSzNhQ1o0N3I3dWZaYThLeXI4emJI?=
 =?utf-8?B?dFlTK3NFdTZJNWpFTUhveFRveGxEa0t1K2gzSzVTeDZra0lxS0piV1U1YzlZ?=
 =?utf-8?B?WDZIczM3ZDFCWlpERUZHekpOUWt0eE9JRjkzSzN0VWlvZTdTZnBDL3FrOFls?=
 =?utf-8?B?N0VQelgrMk14U2EzNUxpOE5JS3ZpWGVTRTJ1cWp3TmQ3RjRhdW1adFBWMTMw?=
 =?utf-8?B?d2NEdG55MGJ0V3oxS1VUdmtFeGZ3WnVPeU1oQlZmakNUeFpKd09Kbm1aNXJE?=
 =?utf-8?B?bXQwb2pXWUFPSTVLOE5hM3dQNnFMb2hDV0NlNFppMnRmMnFhVVJyb1VMVU9t?=
 =?utf-8?B?eWlEUnh5cnNtUFNTQ2JwdS9HRGdINVBUMExza25rQTNxc3JwZzZJOTF4TGdk?=
 =?utf-8?Q?60bu/VPldBNsysAbYb?=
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
X-Exchange-RoutingPolicyChecked: V6+czpEzsBF/gI1hKJWhS1cwDOV9r5DtBr5hCsaI6c4CqFhpHnRnDRSmnPMKUOPe3nuSTWorcJQpK/y8hE70Cy/TenWu5va3TXzwPmC4c2jJ5lVxmh3RWSu+X8O7z5UWbG5EFzyWtoYaRqNcgPjnFtu+sIBSxp63Nrgd/4J3icaYe3QTtYeggrWayDk5+IXYr3zUjGEeupFo232LHHOoEZHm4yZ9BVvClvz8ok9ts8trFTCtzQ8TwkXcCodtZKn4mzzoAVJMs+N130LY5iklagEphsoaKRd2zmNjgWNR48prCt2tGzNNGzCIju2Hz+bbIKlREY3Timc8+bdN3UpsVg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: b15f0ed8-f918-4d3a-1259-08df5d214ed1
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 16:09:34.6525
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: guoOWQj9SGCpdKYFujD+LI3XACuqOAdByHEj3yZdDIfGyLvjnJh+W5bnxnUaP3exvoI8sqdGsfpEdtEeY4EvlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR84MB1850
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2NCBTYWx0ZWRfXzHdRbZkj1vdE
 zkuE9tQa+mlmfAsP94bFzZp7UKDSa6kUEPVfe5+uTupm6B1a0JbePUo/8PSJYjoFeplSFdYo4Zm
 l7KufA/kWxNhXrQxuhi0W5oPG5PZWkM=
X-Authority-Analysis: v=2.4 cv=UfvE26SN c=1 sm=1 tr=0 ts=6b255ac4 cx=c_pps
 a=5jkVtQsCUlC8zk5UhkBgHg==:117 a=5jkVtQsCUlC8zk5UhkBgHg==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=ZSrvDirOKP4VPF05hnFf:22
 a=VwQbUJbxAAAA:8 a=MvuuwTCpAAAA:8 a=OUXY8nFuAAAA:8 a=zL2XFDxByXaBCYuyRpMA:9
 a=QEXdDO2ut3YA:10 a=cAcMbU7R10T-QSRYIcO_:22
X-Proofpoint-ORIG-GUID: sSA4HP8pN8a4vMgm-y-3j0E0cAGkAMPw
X-Proofpoint-GUID: 2T-3N8wEzFXFcXG-4PwVPPyu8XmZl_hS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2NCBTYWx0ZWRfXwuggLMVJhIc0
 DoUeh/dy88b30lPH+FE/gPOD7NCLlwjD9SIz5xUC7KiYsVexLjjDLb/FxMpLeb+qF48ygfdVT/C
 yP5SrNbxx7SZezTxbtYD5Nf+ZM9iBsRmHN3J04BxBadxQY2WU/rDlugqFI+XtWfpvwC4HCcXdQi
 OKuRRNjKF/t+LA6d8SEJYuz2nNdv/QgZ8D3ETZ6PyiSA9zk+wb6x+dbT5SUa6A5c2yeexzdMsKl
 KErKhjr/cLF52fAbJJ/pwpOdlfZcQ75fUjlOzlks9vo1FgLFnhqaA5Vy2swiw9D7fr2A6Y3wLJC
 SS2mpqQCCMQ7grPJgeXmEhzkQMLORWanFznEsLJgi3cP+ujGWWAGC7oNt4o2O8BGdZ5JIXFbfan
 F7lPEQa4zL969UU0eAdaJ7Pt2akcoQg5zgPyPyAArJPbQrBQOFk4Uz5Fh39RXNSYe1OUEIpDX7A
 BnTRiRPxBjFeJ1iJajA==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 spamscore=0 lowpriorityscore=0
 clxscore=1015 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180064

RnJvbTogU2FubWFuIFByYWRoYW4gPHBzYW5tYW5AanVuaXBlci5uZXQ+CgpDb21taXQgZWVjYTEx
MTRkMWUyICgiaHdtb246IChpbmEyeHgpIFNoaWZ0IElOQTIzNCBzaHVudCBhbmQgY3VycmVudApy
ZWdpc3RlcnMiKSBjaGFuZ2VkIHNodW50X2RpdiBmb3IgSU5BMjM0IGZyb20gNDAwIHRvIDI1IGFu
ZCBzaGlmdHMgdGhlCnNodW50IHZvbHRhZ2UgYW5kIGN1cnJlbnQgcmVnaXN0ZXJzIHJpZ2h0IGJ5
IGZvdXIgYml0cy4gV2l0aCB0aGF0LApjdXJyZW50X2xzYl91QSwgd2hpY2ggaXMgZGVyaXZlZCBm
cm9tIHNodW50X2RpdiwgaXMgdGhlIExTQiBvZiB0aGUKMTItYml0IGN1cnJlbnQgdmFsdWUgYW5k
IDE2IHRpbWVzIGxhcmdlciB0aGFuIGJlZm9yZS4gcG93ZXJfbHNiX3VXIGlzCmRlcml2ZWQgZnJv
bSBjdXJyZW50X2xzYl91QSwgYnV0IHBvd2VyX2xzYl9mYWN0b3Igd2FzIGxlZnQgYXQgMzIsIHNv
CnBvd2VyMV9pbnB1dCBhbmQgcG93ZXIxX2NyaXQgcmVhZCAxNiB0aW1lcyB0b28gaGlnaCwgYW5k
IGEgdmFsdWUKd3JpdHRlbiB0byBwb3dlcjFfY3JpdCBwcm9ncmFtcyBhbiBhbGVydCBsaW1pdCAx
NiB0aW1lcyB0b28gbG93LgoKVGhlIHBvd2VyIHJlZ2lzdGVyIGlzIGEgMTYtYml0IHZhbHVlIGFu
ZCBpcyBub3Qgc2hpZnRlZC4gUGVyIHRoZSBJTkEyMzQKZGF0YXNoZWV0IChTQk9TODQ0RCwgc2Vj
dGlvbiA3LjEuMiwgZXF1YXRpb24gNCkgaXRzIExTQiBpcwoyIHggQ1VSUkVOVF9MU0IsIHdpdGgg
Q1VSUkVOVF9MU0IgdGhlIExTQiBvZiB0aGUgMTItYml0IGN1cnJlbnQgdmFsdWUuCgpXaXRoIHRo
ZSBleGFtcGxlIGluIHRhYmxlIDctNCBvZiB0aGUgZGF0YXNoZWV0ICg4IG1PaG0gc2h1bnQsCmNh
bGlicmF0aW9uIDIwNDgsIHBvd2VyIHJlZ2lzdGVyIDcxODgpLCB0aGUgZHJpdmVyIGN1cnJlbnRs
eSByZXBvcnRzCjExNTAgVyBpbnN0ZWFkIG9mIDcxLjg4IFcuCgpTZXQgcG93ZXJfbHNiX2ZhY3Rv
ciB0byAyLiBTaHVudCB2b2x0YWdlLCBidXMgdm9sdGFnZSBhbmQgY3VycmVudApyZWFkaW5ncyBh
cmUgbm90IGFmZmVjdGVkLgoKRml4ZXM6IGVlY2ExMTE0ZDFlMiAoImh3bW9uOiAoaW5hMnh4KSBT
aGlmdCBJTkEyMzQgc2h1bnQgYW5kIGN1cnJlbnQgcmVnaXN0ZXJzIikKQ2M6IHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmcKU2lnbmVkLW9mZi1ieTogU2FubWFuIFByYWRoYW4gPHBzYW5tYW5AanVuaXBl
ci5uZXQ+Ci0tLQp2MjoKLSBDb21taXQgbWVzc2FnZTogcG93ZXIxX2NyaXQgaW5zdGVhZCBvZiBw
b3dlcjFfbWF4LCBhbmQgbWVudGlvbiB0aGF0IGEKICB2YWx1ZSB3cml0dGVuIHRvIHBvd2VyMV9j
cml0IHNldHMgYW4gYWxlcnQgbGltaXQgMTYgdGltZXMgdG9vIGxvdy4KLSBDb21taXQgbWVzc2Fn
ZTogIm5vdyByZXBvcnRzIiAtPiAiY3VycmVudGx5IHJlcG9ydHMiLgotIE5vIGNvZGUgY2hhbmdl
LgoKdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMTcxOTIwNTUuMTExNzc4NS0x
LXNhbm1hbi5wcmFkaGFuQGhwZS5jb20KCiBkcml2ZXJzL2h3bW9uL2luYTJ4eC5jIHwgMiArLQog
MSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0
IGEvZHJpdmVycy9od21vbi9pbmEyeHguYyBiL2RyaXZlcnMvaHdtb24vaW5hMnh4LmMKaW5kZXgg
M2RkYzg3OTg2YTQyLi43YjgxZjc3YWZkMWYgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvaHdtb24vaW5h
Mnh4LmMKKysrIGIvZHJpdmVycy9od21vbi9pbmEyeHguYwpAQCAtMjA0LDcgKzIwNCw3IEBAIHN0
YXRpYyBjb25zdCBzdHJ1Y3QgaW5hMnh4X2NvbmZpZyBpbmEyeHhfY29uZmlnW10gPSB7CiAJCS5z
aHVudF92b2x0YWdlX3NoaWZ0ID0gNCwKIAkJLmJ1c192b2x0YWdlX3NoaWZ0ID0gNCwKIAkJLmJ1
c192b2x0YWdlX2xzYiA9IDI1NjAwLAotCQkucG93ZXJfbHNiX2ZhY3RvciA9IDMyLAorCQkucG93
ZXJfbHNiX2ZhY3RvciA9IDIsCiAJCS5oYXNfYWxlcnRzID0gdHJ1ZSwKIAkJLmhhc19pc2h1bnQg
PSBmYWxzZSwKIAkJLmhhc19wb3dlcl9hdmVyYWdlID0gZmFsc2UsCi0tIAoyLjM0LjEKCg==
