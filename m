Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797565211;
	b=5CXWg9NcavJ/p6NmqejW7RUn/xG7EkDEQUsay7aMxlSuqKNlqdGhrbmjHxI79SuDoftm
	 jst+MKvtpQfSdC2bIxPpC6IcrJuf3F2HMbCYnKu937Yc9K+DdVUm9TY3bOh0ZEfJyM4y6
	 qaYAm8N7mPtGegVnvpq48sKfDluiVCAIFcGwa1D+pE8L4pGOE+CityO3/mwR4H93ELJrg
	 Vj1seXZyRpduSb1mJEh/Vyl0FM6tNfsWTk85tmenzRNesBbqKrUeR0zdNt8L8AyTfAuNE
	 C9D2h1Df7KG6fnzzo2tRW65X5ixIQlFYuRRchuKwuWa2Z7E2ap/bqXPxxqmYdOySedQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565211;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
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
	bh=u0N7gvSIK3qIc1SQXZmd63EEzP31wwG/V/dW8sGx2Mc=;
	b=G5TyEt8lAy7G39KLs3XmDO5a0Cjt8n+4cpJjqTUtrRScIGIe42nAjDmaeHm70CehsZas
	 DyX0f9rSe/rXjEdCr/1oKk+BWIsiGI51QcRn5HbHPDT2bcEbotbhWV29l53T7oqDUie2x
	 zG0PqBtbKkk3kCMFNhVej4tAT2F1aEtHPn1272W+Rb92yjk0jhGTZdoTTJekoc5VB/+ui
	 SW+TJB8I/U2l6faOrNysXGvk36FxjKI/pRyeC14t7WbULUP4Bc3ukTxK1fR28MdtZA8Dk
	 ZBmxHa285gDyv69YEn3qnPnTywMl18NuFidPl6Q41plz3wO5fpgEvXk/ih0MufDyVDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.jp;
	spf=pass smtp.mailfrom=outlook.jp;
	dkim=pass header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=g4ORIWHt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.1
Received: from OS0P286CU011.outbound.protection.outlook.com (mail-japanwestazolkn19010001.outbound.protection.outlook.com [52.103.66.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646C3606A31D;
	Fri, 18 Dec 2026 03:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=OUTLOOK.JP header.i=@OUTLOOK.JP header.a=rsa-sha256 header.s=selector1 header.b=g4ORIWHt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N6cMOkrki1eg7MCbHP6NrY01xtYUlDtP++D2ss+JfhXoW+dLLwIUErJbzEVNKweIYKAGORzWAwwizlqR14Jp60zkcgvrBvJMXf3NEBOu3mhXB6c7Bfj/kugIlWM7FL46oA3BFGtV/4c5TvnGZ89dugXx+7VkphhePPUab91pRY0nh3GtxIl0MCMog3jw5F+VDk1GolGzc8BhQ6StzwiLomO7EyMFPTb9r5XMt4B2cpxRGlkVqIF3Yv0V4Z5hGAJMo6Ztju62C+RnASHSl78rQoyX4sc/Xxj0e8qWCdRKWYAOAhrKfvLYMpENTjKVEhEhcibGdJb/3vLlas9GYj+eug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u0N7gvSIK3qIc1SQXZmd63EEzP31wwG/V/dW8sGx2Mc=;
 b=oEwZLV+1fDCtg20qh9H368hpnKoRlQF+KBcu+qaMzkAB99nTlnm45nLYVVMjYpWhbo37AH76bsuYB4WHLQCKXVOU8N31x/iqD4YzMHRlaa1lB0O6ISCp5AqTlLY52die+gR5QGrrHiL0QBN3/6XT4nukHpL9xDpzApcM2IYAAqssCDfdPcNi9rMiBgCpXgj41EMTvoXi/Bs0tgV1jJCM//DRO1r4uJJjbBt1CyWmp/8WkCLhQDAN+LskOOsWw58lwCuUVrMdpOzx73tVGmbUJjl/DQbdRntfyFjCwfUzmNtcgytc02G5Clah9P1td5bKIERn1YsUv4hvqL4atKF1Cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=OUTLOOK.JP;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u0N7gvSIK3qIc1SQXZmd63EEzP31wwG/V/dW8sGx2Mc=;
 b=g4ORIWHtdD41CnUrp/DLobU6I2NgC8RCl7Bf5XdRpmcwcIYJhNAHiKvPyWvw25qedBSXzhUn4vS+Ma9Ko0OZxpfZryYPSSMIPZkdbBiA/rdSZ7TvKyQA9f8LHaakf8Pe95HmpkLOUfXxEPbmc8+4f3LzgsjVInA7l2BEDsV9JvP212DoDxzf3+sr7SF9DeeA4Zej/e5Xpz+ShOU+CNlXP1AFBLOLLptZvxQYNx/yw13v1zYgW8GUlihCxPX4Gs9NyvW4CzUPoSjC0h6j5untjcFTVkUI8DKi7pJzsQ/ieihIvMrwtfWA1Z5/GbvebSZmgDpMyAfHa1cZO1HFRk0c5A==
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 (2603:1096:604:388::11) by OSCPR01MB14597.jpnprd01.prod.outlook.com
 (2603:1096:604:39e::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Fri, 18 Dec
 2026 03:40:05 +0000
Received: from OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b]) by OS7PR01MB14363.jpnprd01.prod.outlook.com
 ([fe80::eeff:dfdb:bd3b:591b%6]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 03:40:05 +0000
From: Keisuke Tsukuda <tkdkei@outlook.jp>
To: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
CC: Neill Kapron <nkapron@google.com>, "linux-usb@vger.kernel.org"
	<linux-usb@vger.kernel.org>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Dan Scally
	<dan.scally@ideasonboard.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Thread-Topic: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Thread-Index: AQHdjC+vklkG4xRckU6ua1JyCzVITw==
Date: Fri, 18 Dec 2026 03:40:05 +0000
Message-ID: <20261218034002.33549-1-tkdkei@outlook.jp>
References: <20261215010028.65069-1-tkdkei@outlook.jp>
 <2026121724-brought-edginess-0104@gregkh>
In-Reply-To: <2026121724-brought-edginess-0104@gregkh>
Accept-Language: en-US, ja-JP
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS7PR01MB14363:EE_|OSCPR01MB14597:EE_
x-ms-office365-filtering-correlation-id: 0298694c-2992-438b-25c1-08df5cb89b39
x-microsoft-antispam:
 BCL:0;ARA:14566002|41001999006|38102599003|25010399006|8060799015|31061999003|12121999013|8062599012|15080799012|19110799012|25031999004|24021099003|55001999006|51005399006|26104999009|440099028|4302099013|3412199025|102099032|1602099012|40105399003|10035399007;
x-microsoft-antispam-message-info:
 =?utf-8?B?NGk0Q2kvdXlUTTZKZGN6QktmSHEyb0RFdVdDRTRBQTNSRDJXaHpnOWl3clFo?=
 =?utf-8?B?aUttQUxaSEhKUzRtRVlOVnFWbXJpSW5CdzNTN0hJekE4cEhlNlFGclp6MWJ5?=
 =?utf-8?B?WkljVS9vMDZCeUY3Sm5RTUMyNHdMbGNFN1NWV1pFc3krTlZxNDVBUkdDSTJC?=
 =?utf-8?B?blQveXptZEhZckI2eDYzcXEvS3BDd0tXVFdURmxoVDJYbS81SGlFWlpzemda?=
 =?utf-8?B?R0YyK1FKUU5NZDRXVXFDQVBZY3FONEVYRXpBcmtid0JwYzhiSFU0WDNNYW14?=
 =?utf-8?B?U1QvbklFK2xXcXZDUUhBUEhMZUdpeFJZTzNRdXpkKytjRjAvMU5Kc3lNZDVl?=
 =?utf-8?B?VUlteXp1eU1CL2xsNlg0QjBYR2tCam1ON0ltMU50cVZDN2ZOV0E2aUN3bERv?=
 =?utf-8?B?RzJZSmNId3JFZXdlV3RPTzFBN0ExZmxXMFovcHk5Ulk2alZ6MlBMTFVBOEVh?=
 =?utf-8?B?YXVmTjQ0dVB4M01Ga2hGOVFSbGhUUDZCMXNSSHM0THlUOStnM3NFenBpcVgw?=
 =?utf-8?B?Z0o3VWRUUnE4T1lPRlB5aW9BeEZ0b1RRVDk5TVZjSHUvTUNJQWhPMVFCdTRt?=
 =?utf-8?B?YTZqek9iM0l1bXJWbkF1bDlraXdIQ0krSUloUE9DVDE0OXB1QjFDU0IrSU1w?=
 =?utf-8?B?eVJpblovbkNmZ3dEb1oxbnZNK2d3Nk12eVhybE1JY2liWjR0WDBqZk1XbTFB?=
 =?utf-8?B?QTFSSmp0N1dUVVZ2TjR6MDZYUXdXZDFHN0N5UmhEd1ZGeVFYYU90MlluaEVj?=
 =?utf-8?B?aWtIZHQ2OGpyK1o4azIrdVVROVRqVVJCU0NrUFJiN3BUTS9kMXcvMHJsQ1Vt?=
 =?utf-8?B?VHN3NzVUcy9pM0xJWGYxZko4aXhmN1doUE9QNjFSVGoyVkhTdUxVZjNHS2Fh?=
 =?utf-8?B?SFgxYnBNVCsrYWZiOVZXWG5JSjJ2Nm9hRUs4QjFCZWp5cUtpVVhwSGNmem5L?=
 =?utf-8?B?dmRBZ3BQUFIzdWs3RmE1VDFUaC9NMUFkWUhsUzB5MVFhQVpIbnZzb2tlZzVL?=
 =?utf-8?B?OFVUMjhQcGhVNk4vU3ViVmoxN0EwNmV5a2d0MzdTdVRuSDNiUDAvVUkvdnkw?=
 =?utf-8?B?d3FoVlNXS0VEb0N3WEZNOVUwOGVCZVhwNzBCMTcrcHFyeklGZWpUOXpHWmti?=
 =?utf-8?B?UzhqelJJS0dEUzFIQjNaNVFYeW1TWXM0ejlEYnFuUmd2Rm02T1R0c3JWcXFD?=
 =?utf-8?B?b1JZeGZNSTFjSGtTOEFjMDhmcXVnekVrK2NzY2IyMFFUVkdtdUpZNHhMZzhB?=
 =?utf-8?B?NXg0a0ZwWDNFRFd3bUNJSy83QkZDZDBkZUxnMXM0blRoL3U0M1BGc3NxWUVr?=
 =?utf-8?B?dk9QQmJFQXlLYVhIVWt3UFc3YkNpelRHY0dzbHk3SEFkUzl6cExnZ1ppSE5k?=
 =?utf-8?B?MzFzdXVEcFBYUGhYWkUwdndhR3kxWGFMUHBWb2kybXFkNVdEdFFtVFFHVTBj?=
 =?utf-8?B?UTlIUXEycnlGOWgyWHNIRDRrN0ZMeEtvQVVOcVR0STBmMzQvYXZkT2xISGZB?=
 =?utf-8?B?aTcxMlJUVUpKZkgwRk5mVDVyZXBGM05sZWdYWkZ5MUIvZE0vMm16MisrcVFW?=
 =?utf-8?B?MFNDQT09?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QjJFSFJDKzdoWGdSdzgwa3A5M1VqVjJ0NnRKQzVTK2Y1Qzc4WmRtM0MwUlJV?=
 =?utf-8?B?aFREeUhEU3IvYTRDMTZIWkkvalg2SFVzTktlS1ZVdFJzc0pTMUdoZ2drOEgv?=
 =?utf-8?B?REpqRmY4aDBxbmxETkxaaEhJRWdZVmZiZjFTOUxveGlCUldlMjJ1bGpoOXBG?=
 =?utf-8?B?WVdzNWg3NnZuazd6TU9ZYTdCR28xU05TTjBaN0VKSndDZmVYclJEcUQxa1dj?=
 =?utf-8?B?eDZKOTA1NnU3T3JGT0Voa29MYllzb2dZL29iV0Q0K3BWRjZWTFdrOFltV1Nw?=
 =?utf-8?B?N1lZZ2ptb2xkUkQ0UWhCMkZZRG9aNloxSDFNWmQ3UlN4K1g2eXYvVDlsUkVy?=
 =?utf-8?B?eDhZOG9EZVRvRCtnbjlhekMrendPUTBmaGI4d2Q2VW00RFZldEpuc096anJw?=
 =?utf-8?B?UUl3QnYwWU9CcGpObU5ZSWpjbklaQU4rdnFvdWVkaFhkeTFSa0pEVnR4a3Ns?=
 =?utf-8?B?alRqWExZZ0w1QjhMbVJHWkpxdUVvZnA0aUIxWno3VFVJdzI4T2ZYZERFRlV1?=
 =?utf-8?B?d0xoWWZtZ3lybFNYdXhKK2UyQnUvSFZCYmNGU1JQUnBIcVJtUG4vSTJBa2xz?=
 =?utf-8?B?ZXZXc3BkSFNTbDNhYjVGK3FyTjdPUzVOdjBOVUZ5ZnRCMTRFNll6RDNvNVNR?=
 =?utf-8?B?UWM1dnJ6Y2tWWDIxYlRLRXV0cVdXbnNRK01LSUhEWUtXOSt3L0ZBcnUxaC9u?=
 =?utf-8?B?Sk9qd1R1K0hCYklOUTQ3Qkg1cGFPZmx2cVppUGRQZ2R5cndDOXJwUWFYRmZa?=
 =?utf-8?B?Mk8xTUJYcmVNc2lQN2pVeHJGNXdqMFpsRjRxLzFvUnFWSmJJenVKRlhXOXNL?=
 =?utf-8?B?a2tHd0FWQUFMbWlDZDhZU3FMSXNWclBvWEU2eFRCdCtvK1pEUlY0VGtpa3J6?=
 =?utf-8?B?YlpUdWVEK25TZ29EVDdWS243UEMvN1laazE5SSsrbmlOSUxlZTRROG1ZbGRa?=
 =?utf-8?B?QlZ2ZTdtZ2pOWUpUaWJRLzhydUE0SVRKNEhLYjJkNmtrbUJoQjFLNDR5SmNa?=
 =?utf-8?B?bkFjQ0pIamJhNXpWOVBsUGhaTnFZZFgwL1dDUmpUWDBGQVlWa0htbHhDYlFU?=
 =?utf-8?B?V013QmZ0VGF4NVFTQWs3bE02dktBR1N2N3l4bVIveUR1WW5xZm16a0RINGh3?=
 =?utf-8?B?MVZOQ21YMkNVTTNGbjU3N29Tc2dpNUZSNFJNVDhjalhKdTV1YkJuTzlkN2Zn?=
 =?utf-8?B?YnQ0R0pjR1VkQmg2cHlNaWtEUml6TUp3a0J4RmVsTzJqdVN2QXVsYVpPOTdz?=
 =?utf-8?B?anBrNHFWNkN5TzVBTGo3RVNQTFc5K1JPbHJjL0ZXbEF6czZ6Yk56b2QwMHVU?=
 =?utf-8?B?NHBucDU5WWppOEYvaWEwbDhpa3RCOUFmRGNyaXNtTlg1MUs2b1o5MThMUy8r?=
 =?utf-8?B?ckthQzJaUVVuMEF1YmtyNFZqd25VYXpkMUluS2VmQkhUYnMzekFSaWVXbEFj?=
 =?utf-8?B?TDZWVkVxSDBSWHBiMUoxcWpkYzhEa0ZvZ3ExNWNTTFlxbEMrT05oN0lKSlhF?=
 =?utf-8?B?SkorVXpMaHUvem5aMFJOZW0rYjRLS05wUlFGUW8ySkZZOCtGdDV2TFNrZTlR?=
 =?utf-8?B?T3RhRVVQenpHT3RKSG02S1ZwTXhYTnVlc2FlOGthbWkrU2tVNFRTWlk4aS80?=
 =?utf-8?B?WXVrRDl3RzZiNGdyK0RDbzYvbUI5dUQ2TkV1QTdwMnZiei9ERzBieHltUEoz?=
 =?utf-8?B?dUQ1VENVNjE2dGVSMzdEcE81OFJSNUlhQlpqMlQ0Zng2VDA1VVMrTVA1eUpO?=
 =?utf-8?B?THZaRFF2Mkx2enFjZjFqVG9IVXdjS2hKQSt0ejhRUEtIanBYV1MyNmNOdXJ0?=
 =?utf-8?Q?JWZ28eER/J+/8baOc4sAtkBxE45G/OohXl/nc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <6FB321984D4C8D4BA45BD5CCED11FCA8@jpnprd01.prod.outlook.com>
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
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS7PR01MB14363.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 0298694c-2992-438b-25c1-08df5cb89b39
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 03:40:05.7551
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCPR01MB14597

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMDM6NDk6MjRQTSArMDEwMCwgR3JlZyBLcm9haC1IYXJ0
bWFuIHdyb3RlOgo+ID4gKwlpZiAoY21kICE9IFVWQ0lPQ19TRU5EX1JFU1BPTlNFKQo+ID4gKwkJ
cmV0dXJuIC1FTk9JT0NUTENNRDsKPgo+IEkgZG9uJ3QgdW5kZXJzdGFuZCB3aHkgeW91IGFyZSBv
bmx5IGhhbmRsaW5nIG9uZSBvZiB0aGUgY21kIG9wdGlvbnMKPiBoZXJlLiAgRWl0aGVyIGhhbmRs
ZSB0aGVtIGFsbCBvciBub25lIHBsZWFzZSwgZG9uJ3QgbGV0IHVzZXJzcGFjZSBiZQo+IGNvbmZ1
c2VkIGFzIHRvIHdoYXQgaXMgaGFwcGVuaW5nLgoKVVZDSU9DX1NFTkRfUkVTUE9OU0UgaXMgY3Vy
cmVudGx5IHRoZSBkcml2ZXIncyBvbmx5IHByaXZhdGUgaW9jdGwuClRoZSBWNEwyIGNvbXBhdCBs
YXllciBoYW5kbGVzIHN0YW5kYXJkIFZJRElPQ18qIGNvbW1hbmRzIGJlZm9yZSBjYWxsaW5nCnRo
aXMgY2FsbGJhY2suIFRoZSBjaGVjayBkb2VzIG5vdCBzZXJ2ZSBhIHB1cnBvc2UgdG9kYXksIHNv
IEknbGwgZHJvcAppdCBpbiB2MiBhbmQgcGFzcyBjb21tYW5kcyByZWFjaGluZyB0aGUgY2FsbGJh
Y2sgdG8gdmlkZW9faW9jdGwyKCkuCgo+IEFuZCBhcyB0aGlzIGhhcyBuZXZlciB3b3JrZWQgYmVm
b3JlLCB3aHkgYWRkIGl0IG5vdz8gIFdoYXQgMzJiaXQtb25seQo+IHVzZXJzcGFjZSBjb2RlIG5l
ZWRzIHRoaXM/CgpJdCBhZmZlY3RzIGFueSBVVkMgZ2FkZ2V0IGFwcGxpY2F0aW9uIGJ1aWx0IGZv
ciBhIDMyLWJpdCB1c2VybGFuZApydW5uaW5nIG9uIGEgNjQtYml0IGtlcm5lbC4gMzItYml0IFJh
c3BiZXJyeSBQaSBPUyBvbiBCQ00yNzExIGRldmljZXMsCmluY2x1ZGluZyB0aGUgQ000LCB1c2Vz
IHRoYXQgY29tYmluYXRpb24uIEZyb20ga2VybmVsIDYuMTgsIFJhc3BiZXJyeQpQaSBubyBsb25n
ZXIgc3VwcG9ydHMgMzItYml0IGtlcm5lbCBidWlsZHMgZm9yIHRob3NlIGRldmljZXMgWzFdLgpB
IDIwMTkgY29tbWl0IGluIEFuZHJvaWQncyBRdWFsY29tbSBrZXJuZWwgdHJlZSBkZXNjcmliZXMg
dGhlIHNhbWUKdXZjX2dhZGdldCBmYWlsdXJlIGFuZCBmaXhlcyBpdCBpbiB0aGUgVjRMMiBjb21w
YXQgbGF5ZXIgWzJdLgoKVGhlIGdhZGdldCBwYXNzZXMgVVZDIGNsYXNzIHJlcXVlc3RzLCBpbmNs
dWRpbmcgc3RyZWFtaW5nIHByb2JlIGFuZApjb21taXQsIHRvIHVzZXJzcGFjZS4gSSB0ZXN0ZWQg
dGhpcyBvbiBhIENNNCB3aXRoIGFuIFVidW50dSBhcm02NCBrZXJuZWwKYW5kIGEgc3RhdGljIDMy
LWJpdCBBUk0gZ2FkZ2V0IGFwcGxpY2F0aW9uLiBXaXRoIHRoZSB1bm1vZGlmaWVkIFVWQwpnYWRn
ZXQgbW9kdWxlLCBTRU5EX1JFU1BPTlNFIHJldHVybmVkIEVOT1RUWS4gVGhlIExpbnV4IGhvc3Qg
dGhlbiB0aW1lZApvdXQgb24gR0VUX0NVUihQUk9CRSksIGZhaWxlZCB0byBpbml0aWFsaXplIHV2
Y3ZpZGVvLCBhbmQgY3JlYXRlZCBubwp2aWRlbyBub2RlLgoKV2l0aCB0aGUgY29tcGF0IHBhdGNo
IGFuZCB0aGUgc2FtZSBhcHBsaWNhdGlvbiwgdGhlIGhvc3QgcmVnaXN0ZXJlZCBhCnZpZGVvIG5v
ZGUsIHJlYWQgQnJpZ2h0bmVzcyB2aWEgR0VUX0NVUiwgYW5kIGRlcXVldWVkIDEyIFlVWVYgYnVm
ZmVycwphdCA2NDB4MzYwIGFuZCAxNSBmcHMuCgpbMV0gaHR0cHM6Ly93d3cucmFzcGJlcnJ5cGku
Y29tL2RvY3VtZW50YXRpb24vY29tcHV0ZXJzL2xpbnV4X2tlcm5lbC5odG1sClsyXSBodHRwczov
L2FuZHJvaWQuZ29vZ2xlc291cmNlLmNvbS9rZXJuZWwvbXNtLysvN2M3NjhiMDgyMWYwYTFmMDU3
YWRiNjliNmRjOTdkZTM5MTRlY2YxMgoKVGhhbmtzLApLZWlzdWtlCg==
