Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614742;
	b=ViTjdMSm0OjuEn1dZqYE0gQ/EN8teg7w75QlKJ0fSgGN8XdS1946ljZ6/4SjO7s8us4f
	 t3MofiAxgm/hcel+Pa3PZhr5Al8qUlrxzGWjYz4ATwNNfJ7S05GUgujkT02+oPqN8dr6v
	 7cT16ra7lOgoj5S6EG0Ap2ytFUWxDeInkhG7nr8ELGhLsSIcaS1CI8l5ILdcl1Rep9k9g
	 I1wCRvWmO3dVsPjsKUKrxZVO8JJ5t5ToIfeJLHkANZqyb4ExHCI7rUBHhLSJjEo9/TTh0
	 lcR2tgIiTlUjpiG8a2GAXeZRmqGmv3OecMTF/eMIH7saUUB7T2LF9lLZ9AMdJjfGkng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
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
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SMrPfsbzcePe7RAPOp5zMePC8sFReS9Glblty5enDYc=;
	b=xsL4fj6H2WTvRgVW2ygNOpM/evI1XkYvLcmk+/SLC/Cb5RbFyAAA6A+a98qOPFd9Xm43
	 3nw3XOI4acBImzQYDN8L/kMynEX8oRIb3tHM5yq7S725o9ovd70HLKHvM7xmLlHEG5iLi
	 oOft3Z+t79ESBQ4fAm1XyUxZjKR39mD8IR95PDWUC6JN5bGQtjFCdqujoG45jGrHRGgYi
	 w9Wj44X0jKQwH4bswBk5CsZFQl8iInraD36ooBW7mijNDI2KAPfwTQx38D3eyi4zcUfFF
	 I4TSkW/JiUVTxBbdqsM5D/TkI4R81eyGUe3pEhCGO3SoS9h+IL1f3W4nvN7rTMwne/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=UzFzFfBg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143B3606A32D;
	Fri, 18 Dec 2026 17:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=UzFzFfBg
Received: from pps.filterd (m0148664.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFtIFd1361433;
	Fri, 18 Dec 2026 17:24:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps0720; bh=SMrPfsbzcePe7RAPOp5zMePC
	8sFReS9Glblty5enDYc=; b=UzFzFfBgVepse5dwHgqIvr+hqMoU0kIApzYs0W+a
	FKzpUMIOtYpgfQD499G5xPdd6Ig2hKcsgub1fVGEAHP1oIkj++ZyF5Ge77qUfomz
	uul6GOAofdPptkjuRhNoa6zinaKUHEfQdJEuZKotNAieoHhqSyZmFqE5Fgg/fVZS
	+SvcFTH+R0w5+DEAy1oY3Qi7TQx+FhFDpetVGYLPAULEqtKMk5OS5ZPJ4mNucC0p
	FlRO7iYDC9VCeTLNC59W3IXbLykmhi2la/ukt2UYhEMAA0XVlnJIIBBkRdZ9OmDC
	MLPn2x6gavVI0rb5RMH5SzAbRR31tSKmrFUVeFUky3FqyQ==
Received: from p1lg14880.it.hpe.com (p1lg14880.it.hpe.com [16.230.97.201])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jn7casgbx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 17:24:49 +0000 (GMT)
Received: from p1wg14925.americas.hpqcorp.net (unknown [10.119.18.114])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14880.it.hpe.com (Postfix) with ESMTPS id 5A336800380;
	Fri, 18 Dec 2026 17:24:48 +0000 (UTC)
Received: from p1wg14927.americas.hpqcorp.net (10.119.18.117) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 18 Dec 2026 05:24:37 -1200
Received: from p1wg14925.americas.hpqcorp.net (10.119.18.114) by
 p1wg14927.americas.hpqcorp.net (10.119.18.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Fri, 18 Dec 2026 05:24:36 -1200
Received: from p1wg14920.americas.hpqcorp.net (16.230.19.123) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Fri, 18 Dec 2026 05:24:36 -1200
Received: from BN1PR07CU003.outbound.protection.outlook.com (192.58.206.38) by
 edge.it.hpe.com (16.230.19.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Fri, 18 Dec
 2026 05:24:36 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hYtopUI0JFiyHSFIdY8GoMbPLNPefEoCRBgBXNfghnySpeLZ+PZ26M2WaxqKgsfAKjYHiIWl4aiWFXrdgYUY1I5U2n7thd7eTie0cwxJRwcqnSxAIA8YGodsnQbhk5S9fM5KW76jxLzfG9O/xQgdMR5WZkjBAsrnTbOYuvb/tVDfBmSz+wB/ktzXVnU5jXq9+KU83yl3w6WfalmzaL3ykyjhtDFURZNsOumS9jWpCwb7GT20xAvzrcXNoPQ6vsODAUWaJ6xH2rd/AkuBZIRT4pX0/10tUcsFulWW8bV/lbape6VYUHidniMyEcBOsSXGf2dgLAkUiKFPpqTaCfqQBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SMrPfsbzcePe7RAPOp5zMePC8sFReS9Glblty5enDYc=;
 b=pzitFXoOJiRATnKuzZRoC8SDWIV/rCaCRwEBLkF5Hp+ImFhd0BfiliSO+gzoN2dcwVzAcsXXwsoMGeZSzJbr4m/yPReIEDYBHnnKFFzTgrhKU0WxJ562WA7+oFdtMUtAsdU63xRHfoSZil486tlmEd7zGyVGS9KT6OUxUmJ0gLyT6f8mFXujcwOhC1ZScAtvbTd01K6mmUYsbrh/7OlxAplLHLG9wKYligI/p/SbgkMFXmzAmIa8STDKJBYLmRditF9Bck8GQnACmfQ9W4WFwXU6r4uQ3ELmuNs7+N0Ivky0jVLWYq1Ex7bAPRpVb6BLdrtPrGLj19z510Mcf9LUtg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by MW4PR84MB1396.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:303:1a7::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 17:24:33 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 17:24:33 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Guenter Roeck <linux@roeck-us.net>
CC: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
        Jonas Rebmann
	<jre@pengutronix.de>,
        Ian Ray <ian.ray@gehealthcare.com>,
        Sanman Pradhan
	<psanman@juniper.net>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH v3] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Topic: [PATCH v3] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Index: AQHdjxSlRMCMV+G51k2R3att4ZTZ2Q==
Date: Fri, 18 Dec 2026 17:24:33 +0000
Message-ID: <20261218172425.1143791-1-sanman.pradhan@hpe.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|MW4PR84MB1396:EE_
x-ms-office365-filtering-correlation-id: cee11013-e4c8-4d45-41e1-08df5d2bc826
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|56012099006|38070700021|18002099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: O/1YoDG1RN+JWf/KJ1A453deYKFHZeRkkW0jyAg//xDdePoHtIe2jQwDVl6w8G22z64uLcG7U9BO69PDKitngDvffVJ0kHmyKQ6Nr0q6PPYi7TIrglmthL5miv6D9LgIwQHEvgXMffT/f65hBTxFUUMPXfwAKViCSeg5ctKzjjSwasiuFUgLIrY0YdAqvjZqICxFnaLoA45xaF9AFo1swblp9C8fE6b4bKkZT8gBe5R80A8RqXf8wKwDqMN5wRIyF2XRXU9XNb2SwOBBYMflTtHo3WzPBUJeoUCFiw15G3Vsdlf60hBeR4EVhH7uGi8yIj12rCFvZuBNrQaU4deh0dni4xod3HAc2KDmJJLhE6zBB5rsUPaFg8yBG+JdrV0vE7BEHvFZ0ewBCTKFvG7pP93fbARPqfDVVQ6dPAV3UyHhbebtdwAz2PIGocA0N2WU9TKjd8R4gB1DnY582G15UkAsnSpufAR3++KtC1OHFm8UukySnAyreEJPuBgI8pv9zehRIFII+zbh4SOfyz1ZYX/TulZwJw4gIS/BseyYAs44ChaVKefqf6UjvoeiEBo2c8WzaEkyQLosql7uND0UdFzFKiqfRPLYrT5/WG1UXsp9cTNHP2Rv6xIJwcjBRcmS9YDZzsYNRVo6vboSgfuMhTDgB4NR+evAWZTp/9BfwWyw5z8gG3ROT6nlq7lVps6l
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(38070700021)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NXFJVVZKcGQrOGxUWlhERURXZ1NVS0llN3JYaWtjc2ROalVsK0hqS2U4ZGFF?=
 =?utf-8?B?TUpDM2hTQkdWUFV2djM1aVVpd1E5MEQxMW9qTEw3ejQ5ckYybkFkMkc5dUNQ?=
 =?utf-8?B?Y2VwaXVUQktsUU9zMnNJcUxMdk9MYVozQnk0V2p1dVlhTFVsNVhNS2JBTE90?=
 =?utf-8?B?d3E4NXZnTFNDWGFobHRVVHltNTJKQzdCOHpTUmo5UU40aUkyUkNiZCtrRjZy?=
 =?utf-8?B?aG95T09KNFE1SitubTBXTm9nZFIwZVRnMlRqcmN4SjBPM2tYYm0yWVFkYUhB?=
 =?utf-8?B?dk9Va1NBNzQ3VGhOVGsxVU9rSy9mNGpHRktyWlJYcnhWV1Mrc3ZTZkNjS3pn?=
 =?utf-8?B?Z0FWWm1IbTNFa05hKzJhSE5neUd6NEZ5TllDVENLMXVBNmJDaWZMMXh5RDgz?=
 =?utf-8?B?WGdOL3Q5SVQwZ0xieG9CMnp0MlBmbW0yQkR5YmZjUVkyTnFBaHNVT0FVS0s1?=
 =?utf-8?B?eFZqdkdPbnpEa215cE13VnFGdUlPMzhNSDlQeGl3TXNSWFB3YkNvTWUwckth?=
 =?utf-8?B?MFpTdjlwQnZaVUs3SWU1clE3UHgxbVBycHdmMHhvMjJXOUhkUm5hSEJraEpH?=
 =?utf-8?B?dW8ybDhoRDgzY2F2MzhBS2pwMmtXRjJvcmNVWFBvMlV4OHJFNW1vRmM0U0FF?=
 =?utf-8?B?b0gvV3NiT1dWeDdhajJTVW9YcUJHR3JrT24vNjhEUk1pYlN1bUZXc0pMblVj?=
 =?utf-8?B?eDlPWHpDdUY2TU1QTk1UQjgraEpWVVJ4Q0ZjVmIveDZnZ1BkRzV2ck1sYnBW?=
 =?utf-8?B?QXRGT1dsYldOa05wMy9Lb2QrZGRmMnJWWFhwdDJSQTBXeUZoMUtIQ0NiOE50?=
 =?utf-8?B?Vkh2YytEWGJ1OHFlcFNtUEdwcXNBNm1xK3dKdlRYSXNMRllhVVdyd2hlZjc0?=
 =?utf-8?B?NWk0L3VOWDJWTm5ZS2lZaWw4OTJKVlZuSTVXOEcxcFZDTUYwWVhuUVVSL2F5?=
 =?utf-8?B?dFY4ZTE2S3hkWlQ5WnYrQS9NbXZudWFTSndZQ3BqMWxnblNyS2lRejV2a1Vr?=
 =?utf-8?B?SnVJQnhEcnZCM2FMS3FQaHlSd2dERjRwTWJCdStJWU9OVHQ2MEZVMWNpSzFt?=
 =?utf-8?B?SFR5RXZkOWFoK0U0akgwNXdMbjBjWlJwa3Z3bjhZdXN1NnZMM1YwcWVWblU2?=
 =?utf-8?B?T29IWlNwaHQxalorM2xlRTZRaWs1czNuTVhDL1d2R1dNVldvZlpiSWNzM2ln?=
 =?utf-8?B?RlhrT2c3aGVEZUh2ejRXUlN1V0YyR25OZzZVZFRUclVOV01XMlNhWFdSd29u?=
 =?utf-8?B?L3dMUG8zRHIvNUdkUEhPN0FQazI5OEcvZjVYalh4Rm5aNTZiR3g4NDBQWmlB?=
 =?utf-8?B?SnN0dFNMdnpzMHpVelpIMWxkbjI1dE14c1laUyt0Wk9VVGR1dDJiR2IrQ0Rp?=
 =?utf-8?B?VnlvY21BdVlrQ01IY1ZLa2ZSZE96RGJWQUluNGpBV2FKbW5zTGp5S3BSSmxF?=
 =?utf-8?B?YkNVTU16QlJsZU1hcVVtK0Nic1dKaUxUcTJqSHBRSjYrUWFGVVNtL0tPeWcv?=
 =?utf-8?B?YzZVaG5sTVpNSEhjWG83YjB0bTFpNW1PckpUZnlQSExJVVhuVURWZXI2Z0hp?=
 =?utf-8?B?TWJXL1hkNE1PYXVhTitTeHlPbHQ4KzZMZG82clpBUjZ1NTJkSTVwajdUQ2Mw?=
 =?utf-8?B?Q0xydFg0UERNYW1Mb0FDZVJ5TzV6RHF4WmhrQkl5cEZac1RxUUdhT2lXWGlj?=
 =?utf-8?B?YVlRR0pxM2lGdlQ3OExFelZvZWY5ZlU5THRPOS9iZjlaVmp0dlJ5UmRQN1ZM?=
 =?utf-8?B?K3VkV0hrdTVCamRwS0kvd3k5ejd1c0JBTDV3Sno3QnBxNU4yVTBPZUkwTmxu?=
 =?utf-8?B?R1pvUWZzdnlMYnp0cHZkS0Q3RVlUL3ZSbWYzRFV3VmQ5SlVJZ2owRkhOYnNy?=
 =?utf-8?B?TU1lQjNoSDRBNHh0M2lwR2xsRitsVm0ycE5nNmZWMlhnd0FVSTMybzhVaTA2?=
 =?utf-8?B?enVmSzhEZFkvcHBPRFpSYWF4bTk1OU9BRTJWWWlMTzdtalVlZWp4N3lWWlNZ?=
 =?utf-8?B?QmE1YVh6L3BhcnVyRmpuSlFEaXROYWxCVkJ6ZDZkQjdnRldCWGpRY0R1aFFX?=
 =?utf-8?B?YmxSWXVFT3lKclZtblV2eWsxSlVsSUs0Wjdqb0JRb1BPQkNaT0lmQnZCYjNZ?=
 =?utf-8?B?ak1mMVJPTEQ1ZXRmZnRkRldTb29mcE82QUhBRjRyUzd4bXJHM0M2QUN5Uk12?=
 =?utf-8?B?MkFsaUJUUVlLRHl3QXY2QmFnbFJaL3F0eVg3QTJHYkpuMVFrU2tlaytCVzhX?=
 =?utf-8?B?VnNnSFoyaVErVnI4d2Uxc01tOXpLNURvdVJFLzcwczB5ekpMZDF6TlFSZkZC?=
 =?utf-8?B?M0pNRjRWUEEzeTB0WFRqSjVKWW9ZT2d4MkxqVWhmVTJNUXNvcEQ4UT09?=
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
X-Exchange-RoutingPolicyChecked: Umn799S5QVhXVCp5GAwwcr/QszcPo4THX/O34wstposAj6rOTkTDlODTwxV2p3XevQQoN9+RBBSnvce4PMPJLk0rcjVLQOKhoxlHo2MnCcTF1YaD+Xa7GSaSEtsI0wb1roB1Y4KbwA2cRmpm+W2JLV6XX8h4u0DMr/ZySuQfeXFja9SWNmf+SMLk/h8jBezASCaPSoXiIh2SIeMSYyf2WrpUKRcldw2C+Bpc8ZW74ykkeqh+bxGzEQKsvydIsdzOxpZVoZhpzgeWO5pk3UOR4g2GrsyPbVNWdyHBe9NMV6Hk66Ap63rovVFc6gdF33VNZ5KWOFxad0hxqHBln+IpIg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: cee11013-e4c8-4d45-41e1-08df5d2bc826
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 17:24:33.2200
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3hNcKC/vQRN+bzBGHQT4gL/qiApRN7VsqMBfRiQ/SNrxXw40RV5MfeChWaxjIIMpB0vrJycx4AP4QJtKMDqmLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR84MB1396
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: eElVK0_cBWE8m4koFCO_QOg7676o-mUf
X-Proofpoint-GUID: Bp0-KTD5eFgeMtWwrf72WRw_8t29XOGy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfXybAh6xNdcWUC
 xyIIHMkiZxzcqw+3SMhzCN9dvPEBz2uPE5r4gWng9VgE2QE3HC5KiJOoQP9XM6fXbnA/PyMXV4F
 7op8TDBu5iJ62f735sU3QULCWR33/b8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2OSBTYWx0ZWRfX+CEtRzyqhEjV
 lsUwRYHkCA3jCAUmLyzRLdvB83t2YBnnH6yZluB+AlnoHMMqdmshRuWLqKz/ICaIk1sJZaz5xAk
 V7Oe5ywiWNE0fy2YT5bgPGDeG4tVcWDDILM/pAOvkvCn8Y9q8mXYP8PriHrSudqsQHjRuELO5Tx
 UOsK7bWyg6y/U2k0OE/artZew9MevM8yc/uRxwEZXLCnPk11l3gtwthFWdWEpul/yUDy9UXCvW1
 uN+QhKnTFNem6uzhIFzFvTjsllgpTcOtQxBH6hPQ+wFkeIKHkDrKNdyFNmCPof65yH518LgpLU5
 ZQSxct/8mlSR64TSCH3Q/Jxlyp4C9Ct0bfufCGRVU72k9YgTOSKhBuw/PgVf3ulv49sXkw+2hsh
 RhnPvYFQIeI/jKNqdn0u0xwV4a49NTyE+wxf4hxyvTs0SnpdtgkIJUEXv9YRI5bdwKDMFYVkzcZ
 cH7Md5z2KeVW79AOcdg==
X-Authority-Analysis: v=2.4 cv=SuIFe/O0 c=1 sm=1 tr=0 ts=6b256c62 cx=c_pps
 a=A+SOMQ4XYIH4HgQ50p3F5Q==:117 a=A+SOMQ4XYIH4HgQ50p3F5Q==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=NCWKwCw8Xy9Og0ibBRsL:22
 a=VwQbUJbxAAAA:8 a=MvuuwTCpAAAA:8 a=OUXY8nFuAAAA:8 a=zL2XFDxByXaBCYuyRpMA:9
 a=QEXdDO2ut3YA:10 a=cAcMbU7R10T-QSRYIcO_:22
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180069

RnJvbTogU2FubWFuIFByYWRoYW4gPHBzYW5tYW5AanVuaXBlci5uZXQ+CgpDb21taXQgZWVjYTEx
MTRkMWUyICgiaHdtb246IChpbmEyeHgpIFNoaWZ0IElOQTIzNCBzaHVudCBhbmQgY3VycmVudApy
ZWdpc3RlcnMiKSBjaGFuZ2VkIHNodW50X2RpdiBmb3IgSU5BMjM0IGZyb20gNDAwIHRvIDI1IGFu
ZCBzaGlmdHMgdGhlCnNodW50IHZvbHRhZ2UgYW5kIGN1cnJlbnQgcmVnaXN0ZXJzIHJpZ2h0IGJ5
IGZvdXIgYml0cy4gV2l0aCB0aGF0LApjdXJyZW50X2xzYl91QSwgd2hpY2ggaXMgZGVyaXZlZCBm
cm9tIHNodW50X2RpdiwgaXMgdGhlIExTQiBvZiB0aGUKMTItYml0IGN1cnJlbnQgdmFsdWUgYW5k
IDE2IHRpbWVzIGxhcmdlciB0aGFuIGJlZm9yZS4gcG93ZXJfbHNiX3VXIGlzCmRlcml2ZWQgZnJv
bSBjdXJyZW50X2xzYl91QSwgYnV0IHBvd2VyX2xzYl9mYWN0b3Igd2FzIGxlZnQgYXQgMzIuIEFz
IGEKcmVzdWx0LCBwb3dlcjFfaW5wdXQgYW5kIHBvd2VyMV9jcml0IHJlYWQgMTYgdGltZXMgdG9v
IGhpZ2gsIGFuZCBhCnZhbHVlIHdyaXR0ZW4gdG8gcG93ZXIxX2NyaXQgcHJvZ3JhbXMgYW4gYWxl
cnQgbGltaXQgMTYgdGltZXMgdG9vIGxvdy4KClRoZSBwb3dlciByZWdpc3RlciBpcyBhIDE2LWJp
dCB2YWx1ZSBhbmQgaXMgbm90IHNoaWZ0ZWQuIFBlciB0aGUgSU5BMjM0CmRhdGFzaGVldCAoU0JP
Uzg0NEQsIHNlY3Rpb24gNy4xLjIsIGVxdWF0aW9uIDQpIGl0cyBMU0IgaXMKMiB4IENVUlJFTlRf
TFNCLCB3aXRoIENVUlJFTlRfTFNCIHRoZSBMU0Igb2YgdGhlIDEyLWJpdCBjdXJyZW50IHZhbHVl
LgoKV2l0aCB0aGUgZXhhbXBsZSBpbiB0YWJsZSA3LTQgb2YgdGhlIGRhdGFzaGVldCAoOCBtT2ht
IHNodW50LApjYWxpYnJhdGlvbiAyMDQ4LCBwb3dlciByZWdpc3RlciA3MTg4KSwgdGhlIGRyaXZl
ciBjdXJyZW50bHkgcmVwb3J0cwoxMTUwIFcgaW5zdGVhZCBvZiA3MS44OCBXLgoKU2V0IHBvd2Vy
X2xzYl9mYWN0b3IgdG8gMiB0byBmaXggYm90aCBwcm9ibGVtcy4gUmVhZGluZyBhbmQgd3JpdGlu
Zwpwb3dlcjFfY3JpdCBib3RoIHVzZSBwb3dlcl9sc2JfdVcsIHNvIG5vIG90aGVyIGNoYW5nZSBp
cyBuZWVkZWQuIFNodW50CnZvbHRhZ2UsIGJ1cyB2b2x0YWdlIGFuZCBjdXJyZW50IHJlYWRpbmdz
IGFyZSBub3QgYWZmZWN0ZWQuCgpGaXhlczogZWVjYTExMTRkMWUyICgiaHdtb246IChpbmEyeHgp
IFNoaWZ0IElOQTIzNCBzaHVudCBhbmQgY3VycmVudCByZWdpc3RlcnMiKQpDYzogc3RhYmxlQHZn
ZXIua2VybmVsLm9yZwpTaWduZWQtb2ZmLWJ5OiBTYW5tYW4gUHJhZGhhbiA8cHNhbm1hbkBqdW5p
cGVyLm5ldD4KLS0tCnYzOgotIENvbW1pdCBtZXNzYWdlOiBzdGF0aW5nIHRoYXQgc2V0dGluZyBw
b3dlcl9sc2JfZmFjdG9yIHRvIDIgZml4ZXMgYm90aAogIHByb2JsZW1zLCByZWFkaW5nIGFuZCB3
cml0aW5nLgotIE5vIGNvZGUgY2hhbmdlIGNvbXBhcmVkIHRvIHYyLgoKdjI6Ci0gQ29tbWl0IG1l
c3NhZ2U6IHBvd2VyMV9jcml0IGluc3RlYWQgb2YgcG93ZXIxX21heCwgYW5kIGRlc2NyaWJlIHRo
ZQogIGV4aXN0aW5nIHdyaXRlIGJ1Zzogd2l0aG91dCB0aGlzIHBhdGNoLCBhIHZhbHVlIHdyaXR0
ZW4gdG8KICBwb3dlcjFfY3JpdCBwcm9ncmFtcyBhbiBhbGVydCBsaW1pdCAxNiB0aW1lcyB0b28g
bG93LgotIENvbW1pdCBtZXNzYWdlOiAibm93IHJlcG9ydHMiIC0+ICJjdXJyZW50bHkgcmVwb3J0
cyIuCi0gTm8gY29kZSBjaGFuZ2UgY29tcGFyZWQgdG8gdjEuCgp2MjogaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvci8yMDI2MTIxODE2MDkyNi4xMTQwNzc1LTEtc2FubWFuLnByYWRoYW5AaHBlLmNv
bQp2MTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MTIxNzE5MjA1NS4xMTE3Nzg1LTEt
c2FubWFuLnByYWRoYW5AaHBlLmNvbQoKIGRyaXZlcnMvaHdtb24vaW5hMnh4LmMgfCAyICstCiAx
IGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQg
YS9kcml2ZXJzL2h3bW9uL2luYTJ4eC5jIGIvZHJpdmVycy9od21vbi9pbmEyeHguYwppbmRleCAz
ZGRjODc5ODZhNDIuLjdiODFmNzdhZmQxZiAxMDA2NDQKLS0tIGEvZHJpdmVycy9od21vbi9pbmEy
eHguYworKysgYi9kcml2ZXJzL2h3bW9uL2luYTJ4eC5jCkBAIC0yMDQsNyArMjA0LDcgQEAgc3Rh
dGljIGNvbnN0IHN0cnVjdCBpbmEyeHhfY29uZmlnIGluYTJ4eF9jb25maWdbXSA9IHsKIAkJLnNo
dW50X3ZvbHRhZ2Vfc2hpZnQgPSA0LAogCQkuYnVzX3ZvbHRhZ2Vfc2hpZnQgPSA0LAogCQkuYnVz
X3ZvbHRhZ2VfbHNiID0gMjU2MDAsCi0JCS5wb3dlcl9sc2JfZmFjdG9yID0gMzIsCisJCS5wb3dl
cl9sc2JfZmFjdG9yID0gMiwKIAkJLmhhc19hbGVydHMgPSB0cnVlLAogCQkuaGFzX2lzaHVudCA9
IGZhbHNlLAogCQkuaGFzX3Bvd2VyX2F2ZXJhZ2UgPSBmYWxzZSwKLS0gCjIuMzQuMQoK
