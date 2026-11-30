Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055944;
	b=YYHoGH5FrWryyn4noISUoqW2fFFKTO56oQGTV3NOKiMm+h7bQ+U+TbT/BRwaCIVs97n+
	 SyNwaJ7g/dNISp3b2kwWyEJ2gHQ7ivQicUl292jNwh7O+nkWrZqUiSCPPEV6B99protVh
	 gVfXCvJAqmbXdv7MlmJrK0/B2l3ujZROH9NbToGJd9l4887nJdUNXNzZS1IsSPJj7SHXC
	 jcss+mZQNaIGdZJcK30KRncijgJnEJORYDOWtUJMinreadz7M95pg97ef1I/OoO/osajG
	 7Z6Zqo8erm2w9MnYDWphTtJ9PNF9/lwP0eicPu/D2bfSVflahFXI74OhaJhE9A6BONg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055944;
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
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-HPE-SCL:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zaagy8/noZmJD74ZMeiFlgdQpg/qLsglcWnz6OYNJkw=;
	b=c/jIBl0IyKTEXB+No64ic3dvG4JKwjmaHYXkfV55R7cOt7WG+Kzti6xFT6KXjPyY+gfG
	 YN93gaJUiVzNlnGPSPNj+JMEMCzlKaKNV/fBo7DVlBy9fsn/z97a/VJVnXJcJTo+U9PiN
	 6dKku5zOx1wXszvoaARcsIkFdlTVxuGC1vyRKo91XoqtRzwpZ8VgmV2ZPzlJ2UNUpNcXM
	 SD1i5nGJWG6e3WuoOZwKAqhVILsRMw+xhi7jM1r5mGKUWUtw6LoywnIelDzkDQnqu4bhi
	 V9RhIuRbSot8pIP+bf5FZjN7+YOmqeRkwrt/Sp4qzWR/gqxEEaRlRkjYnaApayQku2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=m9Cc2PkK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.143.35
Received: from mx0b-002e3701.pphosted.com (mx0b-002e3701.pphosted.com [148.163.143.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149D6606A320;
	Mon, 30 Nov 2026 16:25:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 149D6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=m9Cc2PkK
Received: from pps.filterd (m0150245.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUG2RvC1045899;
	Mon, 30 Nov 2026 16:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pps0720; bh=za
	agy8/noZmJD74ZMeiFlgdQpg/qLsglcWnz6OYNJkw=; b=m9Cc2PkKZec1hfY+rg
	Ei02n2CRCgEwjSG3BsODaA1F3aQTZIdb9IO1GXT3zI8DdzN+9cM0z8Yi7hrOBn4+
	Ag+lrBE6JYRdXKRtBF5UNvwbo/JkS8A64npQcxUZ4IWesxlVhPxKbuyaVO/2GLsB
	sK2nFFIkLAalf0EiOt4QmJf0yQht5I1HdNHDEOHDvY8uCGkeFMZaVMWQmh/a4KJp
	OyZMTDSYM161/sU0/ImVMuD1yT+uaTMKpq9ZiOXVsAfxSCIUehFw3LVBjGNzLxRG
	prNrtzTqeipE9n359V6ZflNvmGmHNJk8Jpei1OGZUTyiF/0LZIH/cn4mikncIUTF
	609w==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4j9cam8bk8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 16:25:23 +0000 (GMT)
Received: from p1wg14923.americas.hpqcorp.net (unknown [10.119.18.111])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 70EAA131B5;
	Mon, 30 Nov 2026 16:25:22 +0000 (UTC)
Received: from p1wg14923.americas.hpqcorp.net (10.119.18.111) by
 p1wg14923.americas.hpqcorp.net (10.119.18.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Mon, 30 Nov 2026 04:25:15 -1200
Received: from p1wg14919.americas.hpqcorp.net (16.230.19.122) by
 p1wg14923.americas.hpqcorp.net (10.119.18.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Mon, 30 Nov 2026 04:25:15 -1200
Received: from BN1PR07CU003.outbound.protection.outlook.com (192.58.206.35) by
 edge.it.hpe.com (16.230.19.122) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Mon, 30 Nov
 2026 04:25:15 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bz9BO9CyNx/yjVWcprUf9cOG+JSBo2oUCWm3nkZ++ZobhklTpXfHeAgAGo7Tkinl0yMLrnlgHop1RsPNekulMRO4tTXhjU6Xw0CEQiz2XnobAg8D419ZWKBzpC3tjNHYj1dcAjvcB+ckBHneu6IQoE7EAmihmTljXRWgRDkuEwoQlBEKqX1K1IbzIbkD5zWifJoT00aTGZLIOjMfka0YnNF472tp5NtuvSZUi+5a4VvRgVUYJihm+DFeyAwa/bDXgZl9hmpOaUGri/eT3+vWdn4jGnoJKIQVVfKFcrT/x0md81CBDxBmSno4AM1hgcnNFCArj4zDCwLvMkuGachcBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zaagy8/noZmJD74ZMeiFlgdQpg/qLsglcWnz6OYNJkw=;
 b=a5qbw9rwNtXpLYQVsec6Z+5U7qChOqB+iXaFRUEWynNqxKYma44pUhBzjMpwsTZqnKgUpf4B5VuOKBePwgrUpl0lxNz4vTH4jRrgQMoC1U4+kQB5d0lgkCuRTefH8Ee/Ev2eU8D5ICwM785VkQvc6Uu8DhjjB8C/5GRO+NHoQw8eToZJUHQ2Ymg/5tv1XqsP59TQ/tWZGLvmTEqWuGb+SMNhPsymiUKRC2Z1Id/jIdqkwHHAUeo26qWns8AQ98rRnLmpwdJBOu1FkLLW7+BKfzy/nqShAjlKwlzloQor1pDg8zS9zFDwr+LFiAK5nytgRRsHahl+ue3aiiHpP6o3Cw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by LV8PR84MB3769.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:408:1bc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:25:13 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:25:13 +0000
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
Subject: [PATCH v3 2/2] nvmem: sprd: fix out-of-bounds read in
 sprd_efuse_read()
Thread-Topic: [PATCH v3 2/2] nvmem: sprd: fix out-of-bounds read in
 sprd_efuse_read()
Thread-Index: AQHdgOdgyt9Os8L+0kSOjjwsoimFfg==
Date: Mon, 30 Nov 2026 16:25:13 +0000
Message-ID: <20261130162451.341453-3-sanman.pradhan@hpe.com>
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
x-ms-office365-filtering-correlation-id: f2111779-65c2-4492-b754-08df4efe82af
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026135527099003|261026121527099003|261026130827099003|261026140227099003|261022113327099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: z70KGBLxQm4SzM8mZu1orRAMgjBbHoOF0HlHzxKgGjkuUHRrtMTTtTRS5JbtDphZ7TepSoJrBnWQrGV+jmVHuAggkv2SvF0ZT75NklPjv1xNeWksJOImlQxBXpTZZ4mVL//388Uu3f3eE/rGt1or7I3FDXrCcMFuTkkGcfEmMl7p/V08Ozg0Ayq/QHpQPNUn0c0rEuesDfB6NdJmp0sXSZwQqsiARYPHPL/YWL4B06xdN/IEQpXWS43i8jKKxbSsSAleTpGT0BgN6Bz7j9W+rMG6yq2X5VTI9SiYojiRYgxqxWgPMtTPMtQLh7SefQLTygYzXxpfxgrPZpUdOdIuZz0yp08dUxtlF+LkNKcx1tbH5plepdaoNsFdHI+nalr7IOMsBoVi/7C+gROnDoGdqQ/isVonvFpzGOfkf/FfWzQ65hXDozmdsW4X/OkQbwRr9mjofC4jommPwwx+8E3KUzLQ4lB5fSrgVxDcN0pAkcnnzWJWRQA5TecC+5KiNPlOpFkpXxh3UijsEDwBVJW9+zZs17OfZ0YHVrnF75NceW751+rcQoSSmhnEicJNPlESrZpAiHa3uiV+quXf77uHRmGdagR2rwkVX3FjjWYftHNS/Biyo/9cO+XSy3qu3HEJOvXIVpjP/YQj0vtZxsVZgfslskKrOdiru1z6Jhqewui5jysZUW4whNqG/pTwOd1mu+rXlZmGs01XKI8tPrdBt4hWiXh0oYkJv8YeyLvO3kQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026135527099003)(261026121527099003)(261026130827099003)(261026140227099003)(261022113327099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ekEzaVFRSUV5UG9HRlk5QU1kWHJXak5qV3M3L3FzdVVINHVWTllmMnlveGdW?=
 =?utf-8?B?MDI0ejFJRndURjR4ZGxQQzZJTFZaRFNtUEFvelhVeHZpc2VVTWhSWC9vSGZl?=
 =?utf-8?B?RC8reExReFhNZnhsMFduR1lRT1M2OHh1YmM2UUoxdjFsem5lWXVuSi9DalFR?=
 =?utf-8?B?Q0xySmU2Um1iMUUwY002OWxqbTNwVFlsV2ljQXJrSGxZTGJVdjBLcm1EQVpk?=
 =?utf-8?B?bVdYV1R0OFcxRXpSNjViaHB3UjE3S2ZuNTM2NDNlTHdsV1FGRExkZmxyZDRU?=
 =?utf-8?B?VFhXWnd4VFJBUG5oSW5EMU9RTkQ4NGRKN2xmV3c4Wmx2R1lZOWNFeS9LTUNw?=
 =?utf-8?B?YmlSbk5kSlR1SzRKY21kMHBHaHFVTm1IU2NqaDB0cUJTWUtYNU50WHN0anFO?=
 =?utf-8?B?cEtINXptUE05dmdldm00c2Q3WU1oNlJmL0VZbkdiTUdsMmJBRGZzMDZBeGFJ?=
 =?utf-8?B?NEphcm9tL2lvRS9GRlhBRkhoRVJsVitVL0hUVDNPWVF2VTU3OHpHUkNlbDZE?=
 =?utf-8?B?REVET1VaNWdRMHRVZ3VuRkM5bVMyVkFWYmdCTTNvOE5BZGpTU0k0b3ZVL1Ru?=
 =?utf-8?B?UkRlbm5pMG44bldtLzNJUng4OUVlM1ZkQ3d6VmZsVUtCTTlkYXptbEk5OURV?=
 =?utf-8?B?b2FEeXBwUzBON1RFSThXc3paQWdlOVI2aDJlOURtQ1JjWElZOWRDaTVKZTls?=
 =?utf-8?B?Q2tYQ2xsRmVLbFh0K2FIYzViTHdnb1FBS2J1UjhaTGF3SjI0SVd6RlpXNERX?=
 =?utf-8?B?Znd3UFVScEd2c3RRZ0xyUU9OdG5GOEtvU2xSR01hSzRTbDNqcUNOZm5Jc0w1?=
 =?utf-8?B?UlZpclpmOHd4ZTJrMlo4VEdoNDVuRjBKMnhLaUtxZ1lSSm1PSnhyNzhrWStH?=
 =?utf-8?B?VWx4dUFwdjVaWDVXWmgwTGc3VVRONVU0c1puQTIwc2ozaXUyNUVMam5yOGlB?=
 =?utf-8?B?MXA1SERLV1MxbFB2TU5zYVBHNEdsU1N3MlNyVzM1dHRaS2cyZXdVWHNSZm5s?=
 =?utf-8?B?LzhoSFRmbU5PTGk0bUZoaEFxSEFDRkJkdTZJcGF3UnZhSWowdWNKRWRsd0V5?=
 =?utf-8?B?bnNsMmQyOGgyVCtoTFA1ZWlaYnljT1lNQU1DM3AyVlRVVHFNdDBpR2tmWE1Z?=
 =?utf-8?B?bkpRcW1RczhjR09pZEtSNjJkczVnL28zcE5GeWJyNGhNQ2JER3lWNEVWRHk0?=
 =?utf-8?B?d20xVmhmVEg0bzVacGQ4THFaTFQ5VEpqby9QNktCM2hBSnd1UldhQjJEZHU4?=
 =?utf-8?B?WWZhM1RBRlRTRFVxRUt5YWpEUU9HYXF5eE5jMnpjSG1KNkVKazFrRG9OYmxv?=
 =?utf-8?B?SmdQMUlDSExnQVZwSGl0andISUVmZkhnbnpYRU5yZ240cUY2MDNwa1lpMFE3?=
 =?utf-8?B?Qk5IRUMyMlFwMXJ0N1FjN2wrOGwyVVRKMmlXVXUxUnM5RW1mL1R5WkZWYzhW?=
 =?utf-8?B?S0FFWUdpcWdBbm9OUE1KRlNyR1diOUJxSVJhVityakU2WVl3azhUMTJ6ell1?=
 =?utf-8?B?cTlQcEx5K00rRVhqUk55V2dRaTRHSWswbThTOERXSzRZQk85eGJLcVY3YkxX?=
 =?utf-8?B?eGcvR0RmVVpGcTg2cU90MTVGU2xqdkFaRnFOaHo5bkZFaWF6cExSazBYUGFP?=
 =?utf-8?B?ZnhDU3BOTmxCanlFTm51bzV2d0xYbVZKeUU4VUZGd25ndVZZSzhrMG1vSzI0?=
 =?utf-8?B?UENLa1drd291RDJsNmdnQkNYdEVwRzlxQVJlcUdHQktUOTJyRjNramFxRVFE?=
 =?utf-8?B?WG5lREZZTGxvOHVPKzRUZFZ6UWV0NFp1UGZrTjFwZE9jek5DQVJiNmYzQTVM?=
 =?utf-8?B?a2NhRktJNjAzY2crRTNsaFV5dzk1VG1NNW05dWRITDViZzYrQ2VFVTVvUFZL?=
 =?utf-8?B?aWxpVzh2Z0pLTGUrYVlCdlFrVVNsMURETFF6V1A0Mm8vZ01uSngrVkV2d2VJ?=
 =?utf-8?B?UHF3QStvYVhkZUtYaXJxY1h3cmJBTHFkTFVHZHkrUlUyalFkeVBlc29vUUd1?=
 =?utf-8?B?OVJ6aUdKSnZVVUNnQXJsQW1LQ0ZhSXZDWXNyOVpKL2xYSndyeWpHRUFqVDA0?=
 =?utf-8?B?cmlTU2JLRGJiVjZYR0RIaFBCSzNLVzJnSnVUKzdSRU9QMzk2V3pDUkx5STNj?=
 =?utf-8?B?elhsbVhOMmRCUGhuZHdQTjlMZzdhYlY3cUJvVWxwVjljbFFNaG9JUTIwS3hU?=
 =?utf-8?B?V2Joa04vTWtBeHRNRFJ6V0tmU3VuT2kwbFlyZjBVSVQwUFJQZWk3bFIxL242?=
 =?utf-8?B?eEhUTjk4S2tqUFJBQmJjOVZtcDZmLzJ6WGI3RFpzKzhHMWJVeSt3YjZ4aWtS?=
 =?utf-8?B?N0VYRVpTMlZyOXpRTmF5d2NNNkhLWHRHSkNJUHpFMFBhR2JwVVdFdz09?=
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
X-Exchange-RoutingPolicyChecked: Ibnk7CCuw2keqtxOi8w/uUZaMNwBYxFOuwqNl6cSFrbnoqM/8m1vHG5hY0KqEcax1fp8kZ7RJyeH3hj8yl71mmj+e9DhVLXHCvbJtfr+pN5maFqRlnQWBG9KAESTryXdysUWif9frM/fwSQO9sYunXomeDKFs/jiVhB7jbnpdE8fVua4OO+uV2+NVOfTNCqWQP/bJ2u9G9aWCPIoX+NnVVAoALP2StvbOTJX1V3G1SrpFIptEeoQxWcXOBL5vTxYyvmKHeShUcpU6RmUoh3asD7SCO2nMRY8Gb2lE/6KZ1Nf5t2n4K6s3oZCt0tU7FllNlbAkUF+trgfJbO6RjpXHA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: f2111779-65c2-4492-b754-08df4efe82af
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 16:25:13.0335
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pZP/Ovybk0Ql3LiQH/Uvu/OX7b1qXXkFk3uG2jJaUiOltBL0X81qnuXmxMMjGJpJ2JN9TpxUwmqamVnUA/FiTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR84MB3769
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=HYWB3SE8 c=1 sm=1 tr=0 ts=6b0da373 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=6XKncaru_qjgLvANlS_8:22
 a=OUXY8nFuAAAA:8 a=VwQbUJbxAAAA:8 a=MRYFSQQF-GsNLmLhGdsA:9 a=QEXdDO2ut3YA:10
 a=cAcMbU7R10T-QSRYIcO_:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfXz0MD59F43VBl
 wheGiwx4WDmerd8cVhvd8geRSIOIsZmz66U3LI4Tp5uAEt/AL7i4BRMv3VbAQeZeznVMojZvx6K
 EaMTGZhKFfYYzKwhS16s1huKal+TJWQ=
X-Proofpoint-GUID: Q2Tyqi35mm6v7vLBSO79X8STBO2-5WHU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX3/f8cBtvA0yl
 vuI6UtU/JL5RW2ObSV2d7YEAzdVuFg9rJGVNkF8xwfzVrshsX7Zs36gqKiKOve5dgP/0sPiVOj0
 v5SWMl5T8YY7kerBtkTDNR4SPm9BoSn+B9hphEpY0zquQYzLQdJR393Q9wc9vifugnaWz5CdRbc
 nQvptpQcrHcptpkNQBqkzwItOdC3wCFJ795YmTMe6y+D9vp/IpPAHFhpxENnG4vG3n/L+Y1wb6Q
 8hZrNtMDG0YoZDSzTHXC16Pi7OLRVz3ux77KEy/4CPGxvxef1vcnhwjUu7PdaUXDUVdGuw/d/z2
 eOz9U2Fx6d3Nltj8xagUJla6Hn0ChLluV7pBDVu/gw2RWX8+LlyteSrc7cLFXjns+85koNaNWaQ
 Vy9GCRPE5zvsK9YI0cUtHqnwYdA89sNFUjYveT5PL02duXd1kBy+KcsIxXh7+QDwpmkzSn6eDKx
 TshEGzKD4Yp9WNqSiPw==
X-Proofpoint-ORIG-GUID: yXYGfHvCGtApbhqQu4FvwTpCaYxunRil
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300065

RnJvbTogU2FubWFuIFByYWRoYW4gPHBzYW5tYW5AanVuaXBlci5uZXQ+CgpzcHJkX2VmdXNlX3Jl
YWQoKSByZWFkcyBhIHNpbmdsZSBmb3VyLWJ5dGUgYmxvY2sgaW50byB0aGUgc3RhY2sgdmFyaWFi
bGUKImRhdGEiIGFuZCB0aGVuIGNvcGllcyB0aGUgY2FsbGVyJ3MgZnVsbCAiYnl0ZXMiIGxlbmd0
aCBmcm9tIGl0LiBUaGUKcHJvdmlkZXIgYWR2ZXJ0aXNlcyB3b3JkX3NpemUgYW5kIHN0cmlkZSBv
ZiAxLCBzbyBhIHdob2xlLWRldmljZSBzeXNmcwpyZWFkIHJlYWNoZXMgdGhlIGNhbGxiYWNrIGFz
IGEgc2luZ2xlIDk2LWJ5dGUgcmVxdWVzdCwgYW5kCl9fbnZtZW1fY2VsbF9yZWFkKCkgbGlrZXdp
c2Ugc3VibWl0cyBjZWxsLT5yYXdfbGVuIGluIG9uZSBjYWxsLgoKUmVhZGluZyB0aGUgd2hvbGUg
ZGV2aWNlICg5NiBieXRlcyBmb3IgdW1zMzEyX2RhdGEpIHRoZXJlZm9yZSBjb3BpZXMgOTIKYnl0
ZXMgcGFzdCB0aGUgZW5kIG9mIHRoZSBmb3VyLWJ5dGUgc3RhY2sgdmFyaWFibGUgaW50byB0aGUg
Y2FsbGVyJ3MKYnVmZmVyLiBUaGUgcmVhZCBpcyByZWFjaGFibGUgZnJvbSB0aGUgbnZtZW0gc3lz
ZnMgZmlsZSB3aGVuCkNPTkZJR19OVk1FTV9TWVNGUyBpcyBlbmFibGVkLCBhbmQgZnJvbSBhbnkg
RFQgY2VsbCB3aWRlciB0aGFuIGZvdXIKYnl0ZXMuIE9ubHkgdGhlIGZpcnN0IGJsb2NrIGlzIHJl
YWQsIHNvIHRoZSByZXR1cm5lZCBkYXRhIGlzIGFsc28KaW5jb3JyZWN0OiBsYXRlciBibG9ja3Mg
YXJlIG5ldmVyIGZldGNoZWQuCgpSZWFkIGFuZCBjb3B5IG9uZSBibG9jayBhdCBhIHRpbWUsIGNh
cHBpbmcgZWFjaCBjb3B5IHRvIHRoZSBieXRlcyBsZWZ0CmluIHRoZSBibG9jayBzbyBpdCBjYW5u
b3QgZXhjZWVkIHNpemVvZihkYXRhKSwgYW5kIGFjY291bnQgZm9yIGFuCnVuYWxpZ25lZCBzdGFy
dGluZyBvZmZzZXQuCgpGaXhlczogMDk2MDMwZTdmNDQ5ICgibnZtZW06IHNwcmQ6IEFkZCBTcHJl
YWR0cnVtIFNvQ3MgZUZ1c2Ugc3VwcG9ydCIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClNp
Z25lZC1vZmYtYnk6IFNhbm1hbiBQcmFkaGFuIDxwc2FubWFuQGp1bmlwZXIubmV0PgotLS0KCkNo
YW5nZXMgaW4gdjM6Ci0gUmViYXNlIG9udG8gbnZtZW0tbmV4dDsgbm8gY2hhbmdlLgoKQ2hhbmdl
cyBpbiB2MjoKLSBEcm9wIHRoZSBwcm92aWRlci1zaWRlIG9mZnNldCArIGJ5dGVzIHJhbmdlIGNo
ZWNrOyBpdCBpcyBub3cgZG9uZSBpbgogIHRoZSBudm1lbSBjb3JlIChwYXRjaCAxKS4KLSBRdWFs
aWZ5IHRoZSBzeXNmcyBub3RlIHdpdGggQ09ORklHX05WTUVNX1NZU0ZTLCBhbmQgdXNlIG1pbigp
IGluc3RlYWQKICBvZiBtaW5fdCgpIChib3RoIG9wZXJhbmRzIGFyZSBzaXplX3QpLgoKQ29tcGls
ZS10ZXN0ZWQgb25seSAoTlZNRU1fU1BSRF9FRlVTRSwgQVJDSF9TUFJEIHx8IENPTVBJTEVfVEVT
VCk7IG5vClNwcmVhZHRydW0gZUZ1c2UgaGFyZHdhcmUgYXZhaWxhYmxlIGZvciBydW50aW1lIHRl
c3RpbmcuCgogZHJpdmVycy9udm1lbS9zcHJkLWVmdXNlLmMgfCAxNyArKysrKysrKysrKysrKy0t
LQogMSBmaWxlIGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCgpkaWZm
IC0tZ2l0IGEvZHJpdmVycy9udm1lbS9zcHJkLWVmdXNlLmMgYi9kcml2ZXJzL252bWVtL3NwcmQt
ZWZ1c2UuYwppbmRleCAxYTdlNGU1ZDhiODYuLjgyOTk1ZjhiY2U0NyAxMDA2NDQKLS0tIGEvZHJp
dmVycy9udm1lbS9zcHJkLWVmdXNlLmMKKysrIGIvZHJpdmVycy9udm1lbS9zcHJkLWVmdXNlLmMK
QEAgLTUsNiArNSw3IEBACiAjaW5jbHVkZSA8bGludXgvZGVsYXkuaD4KICNpbmNsdWRlIDxsaW51
eC9od3NwaW5sb2NrLmg+CiAjaW5jbHVkZSA8bGludXgvaW8uaD4KKyNpbmNsdWRlIDxsaW51eC9t
aW5tYXguaD4KICNpbmNsdWRlIDxsaW51eC9tb2R1bGUuaD4KICNpbmNsdWRlIDxsaW51eC9udm1l
bS1wcm92aWRlci5oPgogI2luY2x1ZGUgPGxpbnV4L29mLmg+CkBAIC0yOTcsNiArMjk4LDcgQEAg
c3RhdGljIGludCBzcHJkX2VmdXNlX3JlYWQodm9pZCAqY29udGV4dCwgdTMyIG9mZnNldCwgdm9p
ZCAqdmFsLCBzaXplX3QgYnl0ZXMpCiAJYm9vbCBibGtfZG91YmxlID0gZWZ1c2UtPmRhdGEtPmJs
a19kb3VibGU7CiAJdTMyIGluZGV4ID0gb2Zmc2V0IC8gU1BSRF9FRlVTRV9CTE9DS19XSURUSCAr
IGVmdXNlLT5kYXRhLT5ibGtfb2Zmc2V0OwogCXUzMiBibGtfb2Zmc2V0ID0gKG9mZnNldCAlIFNQ
UkRfRUZVU0VfQkxPQ0tfV0lEVEgpICogQklUU19QRVJfQllURTsKKwl1OCAqYnVmID0gdmFsOwog
CXUzMiBkYXRhOwogCWludCByZXQ7CiAKQEAgLTMwOCwxMCArMzEwLDE5IEBAIHN0YXRpYyBpbnQg
c3ByZF9lZnVzZV9yZWFkKHZvaWQgKmNvbnRleHQsIHUzMiBvZmZzZXQsIHZvaWQgKnZhbCwgc2l6
ZV90IGJ5dGVzKQogCWlmIChyZXQpCiAJCWdvdG8gdW5sb2NrOwogCi0JcmV0ID0gc3ByZF9lZnVz
ZV9yYXdfcmVhZChlZnVzZSwgaW5kZXgsICZkYXRhLCBibGtfZG91YmxlKTsKLQlpZiAoIXJldCkg
eworCXdoaWxlIChieXRlcykgeworCQlzaXplX3QgYXZhaWwgPSBTUFJEX0VGVVNFX0JMT0NLX1dJ
RFRIIC0gYmxrX29mZnNldCAvIEJJVFNfUEVSX0JZVEU7CisJCXNpemVfdCBjb3VudCA9IG1pbihi
eXRlcywgYXZhaWwpOworCisJCXJldCA9IHNwcmRfZWZ1c2VfcmF3X3JlYWQoZWZ1c2UsIGluZGV4
KyssICZkYXRhLCBibGtfZG91YmxlKTsKKwkJaWYgKHJldCkKKwkJCWJyZWFrOworCiAJCWRhdGEg
Pj49IGJsa19vZmZzZXQ7Ci0JCW1lbWNweSh2YWwsICZkYXRhLCBieXRlcyk7CisJCW1lbWNweShi
dWYsICZkYXRhLCBjb3VudCk7CisJCWJ1ZiArPSBjb3VudDsKKwkJYnl0ZXMgLT0gY291bnQ7CisJ
CWJsa19vZmZzZXQgPSAwOwogCX0KIAogCWNsa19kaXNhYmxlX3VucHJlcGFyZShlZnVzZS0+Y2xr
KTsKLS0gCjIuMzQuMQoK
