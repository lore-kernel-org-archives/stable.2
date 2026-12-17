Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797535323;
	b=mc6NEk8Ue0fBMRdB1GgqHLcXotx96zD6ImIJyuJtsRBw+I9MjTHu8S2xDfEgC6EmvuYJ
	 DnD1r1cBH9nryqNnaLX58tC+qVZXKSgRDd4OizTzeiHUzpbDFcpj+D8pDSWbO5pqhkyLD
	 rtFK69kutY7Jsp1YN+OPONoTGTmihrOU0hU/Ofz8XFuXi4/PuaHZInAAKajrkh1I0Ncvc
	 d6j9bFQozF5xLIZQfiuFG3YoS6VbCY1W0q1gdaNFNyPQA2Xs9H9Nh2wD41p9Jw+9T+VDw
	 ar7E82J9hx23ZXHYG3MIzKekC0JBWSBCAcycxQ3/ZHU7g5lFKcSF/7HE5B/w+iKQMxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535323;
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
	bh=2/AtSCO2DxczMnB+47cJlfIkDAkU640t185rO2SO3Ng=;
	b=39lGDm6FLUkOHKFiAbym7hMGu0PIf/UcvdMS7PXn/hmJDKk9xw/HrQy9L8Z6AiZvYGFH
	 nOshoKJz3qSAvFVBoj3LDvwFFECFcSyZdQa3DfPBknetbWU68M9ffzX18uuH8CuBtMmWt
	 pXs6cQ4iKCmiXf0fOa11OjcuPPhXMoawSxxSklOabowNJ0cG5uMAC9u3UoZv9cr6jqrvv
	 OBJqzPj/54c+cKhvTzD0FJSnbA9la0li2hdVqUGbaGs/42eccyg1edskwx0Nr6aEPTZEq
	 JU6yaOVpVhP95g/x6DUQkIdMYgY+JcIy4d/XXOWbQP1813jBkcjIDm+HQ1qN8nYvF2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hpe.com;
	spf=pass smtp.mailfrom=hpe.com;
	dkim=pass header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=X0NBeMXC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.147.86
Received: from mx0a-002e3701.pphosted.com (mx0a-002e3701.pphosted.com [148.163.147.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBAB606A33B;
	Thu, 17 Dec 2026 19:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBAB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hpe.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hpe.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hpe.com header.i=@hpe.com header.a=rsa-sha256 header.s=pps0720 header.b=X0NBeMXC
Received: from pps.filterd (m0134422.ppops.net [127.0.0.1])
	by mx0b-002e3701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFBNRx1662192;
	Thu, 17 Dec 2026 19:21:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hpe.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps0720; bh=2/AtSCO2DxczMnB+47cJlfIk
	DAkU640t185rO2SO3Ng=; b=X0NBeMXCMCrRYv33wpeaKr+QJC6xkmYbjOOqECSJ
	uQjAW6mCDUUc13NUX7WFNm89RQujRz6AeLH8FJayu6YZbT2VEoOmlQYw3MLN6GSE
	Ce7lUfl+/A1MAZ5DoHDU5ruKgNz1jgelt64Qqt4Wa490b7Ab1/kXDO19FgGIP7OT
	NXIZCdSkp2xHUIgXINjHA7Y7y1eKcoDNMaE1pT3yxliTHGIJHRWxCdjt4gEEcTGL
	L5OcCN/8+LRBH2b9qT7QT011kaXYO5NQfG/bsUAEhQeALypQBob4JKaRIfmrbiyN
	X1RgOujStq6deVcM2Z5YwLD9YVvHp7j1QKUsSG6WVcXPFw==
Received: from p1lg14878.it.hpe.com (p1lg14878.it.hpe.com [16.230.97.204])
	by mx0b-002e3701.pphosted.com (PPS) with ESMTPS id 4jmgmecn7a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 19:21:11 +0000 (GMT)
Received: from p1wg14924.americas.hpqcorp.net (unknown [10.119.18.113])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by p1lg14878.it.hpe.com (Postfix) with ESMTPS id 16FE4131BB;
	Thu, 17 Dec 2026 19:21:11 +0000 (UTC)
Received: from p1wg14925.americas.hpqcorp.net (10.119.18.114) by
 p1wg14924.americas.hpqcorp.net (10.119.18.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43; Thu, 17 Dec 2026 07:21:08 -1200
Received: from p1wg14920.americas.hpqcorp.net (16.230.19.123) by
 p1wg14925.americas.hpqcorp.net (10.119.18.114) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.43 via Frontend Transport; Thu, 17 Dec 2026 07:21:08 -1200
Received: from PH0PR07CU006.outbound.protection.outlook.com (192.58.206.38) by
 edge.it.hpe.com (16.230.19.123) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.43; Thu, 17 Dec
 2026 07:21:07 -1200
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EkNFo2jg5GAO/Q87zbbI9Qq4Vu3Hc0qM+mzuiydYpYimW1UpP7eMTsYy0aLqDds2oUjfoISX0ds0QoaMRcJXs57VEcb7/KcyF3XpZyE8gKNWWtzN7aMjca4vQDa/w1NzzqALSm4MfBbuo7AsOre6bUJx+w68TuFycagK0Nk9dzu9g/dVC5Q4DLNR8paet0Pm0D8NpOWRwrXGN6o39+/519Lbj4UEGuS7GUSWLbE1nsvSAASxndJ3xZqM3vaZgTMzs3nSJnHEwLHnJZfNg9lPq71LDxQZMZkVXd7S8vJzxF8Khqwxn3pSJYRN51ucn/gre31sQl3oOKZlMbzFdjiUBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2/AtSCO2DxczMnB+47cJlfIkDAkU640t185rO2SO3Ng=;
 b=blaElku7fdyvSp3kNHuMDsmiCenY5dGARRe8qibY7tcBhKuSzwRVk+aJ82KRn1dBR7UiFTUWyrcRfu8Vequh3kaHfluRTOTzfMh4v4Vb0s/43xZsVcvVnJqktq+B8Vcoq9DAdhNg6ftwClSuufrC/nrx0lEjrwBgfhpzeLhsArTMOBock+V5tHdF2nThDdEY8XOkHjKhpuEAHAumMUCSSZ0/eCfu337ncGl3fd+jAzJ2dpImqKd3NvMXyY6mqqxBXqiA/bP1TR0zhAhpMgwYmJVesKNrF0YwqXmiqioEI71D4oMB+nkx+wyP+BTOfVoU0T+0SJmjG4mCaSYY1TvVkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=hpe.com; dmarc=pass action=none header.from=hpe.com; dkim=pass
 header.d=hpe.com; arc=none
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:610:1cc::7)
 by CYXPR84MB3708.NAMPRD84.PROD.OUTLOOK.COM (2603:10b6:930:de::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 19:21:05 +0000
Received: from CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f]) by CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
 ([fe80::2c54:3534:122f:e74f%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 19:21:04 +0000
From: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
To: Guenter Roeck <linux@roeck-us.net>
CC: "linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>,
        Jonas Rebmann
	<jre@pengutronix.de>,
        Ian Ray <ian.ray@gehealthcare.com>,
        Sanman Pradhan
	<psanman@juniper.net>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Topic: [PATCH] hwmon: (ina2xx) Fix INA234 power LSB factor
Thread-Index: AQHdjlvC2LznSpsuekiosTlokF0E9Q==
Date: Thu, 17 Dec 2026 19:21:04 +0000
Message-ID: <20261217192055.1117785-1-sanman.pradhan@hpe.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=hpe.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR84MB3523:EE_|CYXPR84MB3708:EE_
x-ms-office365-filtering-correlation-id: 35047b91-0ee0-4f95-dc07-08df5c72e494
x-ld-processed: 105b2061-b669-4b31-92ac-24d304d195dc,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|56012099006|38070700021|18002099003|261102123227099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info: CkLwqSgchSHuQoZ45eIOh1522q5OmPEEbGjS3BbvOYjHRCeowDh3H85LE/GS0Zu8kB6aCUGIjK48IabOjmLL6AHUmGJsz8INrf1Om+TvPcKhPTaHHZTwf1yzIWP0eppXuAtlzU4WejY9KhJz6sWqSeMbgB2GvX91no5UKnHrfSdKnQWTXndFOmlywDTRQSvfNnIZ2DUuu+RCHW9cfzbem+L66LBMraUyEzMxsJ5TmLVxzKne6QdG4w6HboJBbSkLO8sGxEuo0rvBCJA0g/uaid4A93o2kHdhgqd6jVezkLKlVbZMRxt7/30/Cv0sAN5d00HfA2K4n0bedxi/jYk1MctYEwrQKnYbvXR6zXvvi8I9/5LTRkHDufyqVxt7eBFlnDTwFUtPSiLszWqju2KfAh2+EtWQFsn0emuMW6NUoClqNzeOMpH2JJLG3EHGgENz81LJ+BerIjcjKJe90+MV+O0FdQl7+p/1NZuKRJmhfhnHdf1adXtUQIqLLtDSTK5AYZVf6E3Z65dN3htZus6H3frGrflBVe4Y5vj8GXgi9NZJ65AIf76Q5scC6n+xKCRi8mKhVdvNRPuooolt2u3B7Qsx8jHwEP1nJhhOy4za/jBx6ZDEmTN0bnQ1bRGzqXlgaoMC+x3uFIueU99G4S1ebTTApiBg2fOs0pPjN+WOVJdn7x0hRa14Z1H3wGmzr9PpIop5tN6aHLvH77W+OutvVUK7K+5MZEjiVjhNtSgLKyA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(56012099006)(38070700021)(18002099003)(261102123227099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?CjE5AsXuX/xLSquXwD+/ExXriKEwcpA1DKa+P8nwHtwXP20pVTtAoPGw4M?=
 =?iso-8859-1?Q?HCp/R98/Frvn48xWhBCDXJohdP21q0pIsZjiGeLxpfqB6XT+Ge3FsMIqsF?=
 =?iso-8859-1?Q?PrbGh+kGerAKVIoe2urdjATrk7p/zl3gmpDXdg57lwg72lB7SMyuaYMn9b?=
 =?iso-8859-1?Q?SJ3X8739L37n+Nqozy0rbHScbGr/BKmlPVKIHCGRkMrxzVh47ZHpc7hP42?=
 =?iso-8859-1?Q?mjrzLLLsPgfFKiAGX+enFxgDHUYILmgVlcJPexu7iyG+WFoPtWkXuh+gNY?=
 =?iso-8859-1?Q?AABWSyGwiwnWZs1P5/OJkA0XTB6nE1sQzOCxy++IZQtvBvzBxunl7g2wQG?=
 =?iso-8859-1?Q?nf02a9bsvxV/hTu4qZuGgv0WTTUO3vuaf18lb3xTEiLesK+2j/CnhxX1j4?=
 =?iso-8859-1?Q?K7yN+iR4W0e2qpV9yk5MKvyyb1p9mq4oejcC26O7SqhP8RHmM6JSB4VuKh?=
 =?iso-8859-1?Q?F/Ir5MJISrsuNC06OXEm3q6Kl3nqDhCGdIZDn2sEIvUjCSLzryovcvVDFq?=
 =?iso-8859-1?Q?OC9A4HLEvRQoK/3A2oG9TiTyjO3foBe6bIi5PWWJ6Azekhg1ILG836F5hf?=
 =?iso-8859-1?Q?m1+LVdZ3VI66FuGkeizOUO4fQGppknit2k1wd4JQBu/iNaht8yzitV1w8v?=
 =?iso-8859-1?Q?t1VKA1I/tRkzQmAKicg5wICN5y91hzaj6A1v8mySAIbwvNonGquAAcIRC/?=
 =?iso-8859-1?Q?SPYJCZuESGroxhuSrLBdqV4YEQ3PEyRrsCm1t8uDKnGYq0s8LAUD+x5A8x?=
 =?iso-8859-1?Q?nbP/uaT5MsmAN8RA2w+s8p+/++Co4uDVrJjGiBQNwgC53B0RRq9xeue9/p?=
 =?iso-8859-1?Q?ZCuXe/qpSG/GMS/TAmYmSZFIcPsOZsFt6ajzlZBPozpy0iuzfMcglFaqh/?=
 =?iso-8859-1?Q?DWUX6tCM/jb3KygxcwaJg9ypj4p6E8jiiViQvIDbz7zHS4VseDyeIl3A94?=
 =?iso-8859-1?Q?zBECzUKXk/XKLdu7BRlB/5rK1pAvcIdXrUWRnl5SEHMU5si4Ahm5ZvZqAu?=
 =?iso-8859-1?Q?00xk8LC4YH7Z9RIGftAIYb4QvxyIF0tKttUjEnC62OTG/HEaKhJr/fa/QV?=
 =?iso-8859-1?Q?UyFTUQbQ0goNzADQrnZ8e7dX2gmEmHR8Z4kNI1c+vBUsGGJQ1cXohrQjLW?=
 =?iso-8859-1?Q?9Bot6tllUxwrTrb8CVE/Xg8azkQPI6fbHXUpzfCLDGjcm38Vq5ESkX8SBM?=
 =?iso-8859-1?Q?e0bhTEHRtS1CZRbM2Vsx7IkTbvFugyln60h/mGknuD/BoVfvlhqogmZxqD?=
 =?iso-8859-1?Q?AFyv/XRmkKlnJPWEcTxPHZvgJ0lprM54tSAKG4n4dL37kRLv+R7lOahpW0?=
 =?iso-8859-1?Q?21XkmXFuv5Tfpkf4FsReIBp51NTuNEIGlpCOSbnxirfR8lWTYpAwFIgPpT?=
 =?iso-8859-1?Q?LW1+CO6PC0mxRdFFzh8ZYoV4EHbFCEUzZFMDvLot2IhFTgNM3q07BPVz0f?=
 =?iso-8859-1?Q?nlk8p2Jh3OFtdm1emGhZlfPEVjkM1EVd8oFEfmA4OgV2mQ/4mta1hugdR5?=
 =?iso-8859-1?Q?PJJyyx5T//2IuWWMIQZw2VkRK10Xtl2p+VWUVW/AHnkMWqXGjFkolU5q76?=
 =?iso-8859-1?Q?KIgUKtoWIJP35xSapMe3zDPESpvNqiJw7N/kIg/d0G8BNqAcQwLQw7kmLO?=
 =?iso-8859-1?Q?qgtpaBos5Jz5ZxLlw5hBQ8JzFGuCJAxxu6PFjBjK0dy3qI9oAED1ZnPUn0?=
 =?iso-8859-1?Q?rdQEWRYmn4nc8+CGVECPZ5VKTef8Y31og+ak5rWxyHnskczOuNToHfaK0F?=
 =?iso-8859-1?Q?FJlEMk+LSqNtZwvqsDjL0BasjtOPJeQObWQYtJobcZmka5bt1TECTpM7Ag?=
 =?iso-8859-1?Q?P23vKwACcg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: bMVtyh5iunvIm+G4PthQYzMP3GqLLlCVW1298Kvd9eeLVr4bFPu9/dcTlP3kqjrn6I3PtLkHvuV25GQ51YmHsekrpjHCR7WUJxqb9VDDQiYLk132dURHzDyM0KA3dRS8BuZHms+Dg1BzGzqKWGUFsZe2fKqXxt0XxCFcaS84vF9NZWztdzFo+SWUpUEsb/XHF6oPuYi/73L0TIMIbHfDaSgexkyhCrK5uAj089agSaA+7SBcPb5gv9aMZt7YIrqzrKgZM9NhCjuNX9RHW82tKhm25FiIB1qAyeo0kNMA/sB5abwnTy2O5BCFNqlNNROTQdOz3uAcKxgr5ZUg+HISww==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR84MB3523.NAMPRD84.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 35047b91-0ee0-4f95-dc07-08df5c72e494
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 19:21:04.0640
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 105b2061-b669-4b31-92ac-24d304d195dc
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: o8ZlIkUVBHReFr6U93rcUPxvSE47/GpK0vKdXMopSempUrXx7buRNQAxe2qL6iOhWtIOPt8AP5WO5lljA4aJSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR84MB3708
X-OriginatorOrg: hpe.com
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX2slB5IF52PxK
 dMMEpySAGOvQh+DXJs1rHhzw2seTXQjaxqU6EfH8m8rWVhLsPKM+/F/qi5AiJ7KBQ8TWQEvKw/F
 o7lwvYgE2t3an+u9yn/oLqJwrGozNy4=
X-Authority-Analysis: v=2.4 cv=QJT91QLL c=1 sm=1 tr=0 ts=6b243628 cx=c_pps
 a=UObrlqRbTUrrdMEdGJ+KZA==:117 a=UObrlqRbTUrrdMEdGJ+KZA==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=gQcMVamqm3wCPoSYhaRC:22 a=ModqzXLkJJ0tFyq98apW:22
 a=OUXY8nFuAAAA:8 a=VwQbUJbxAAAA:8 a=I1iepYiFd0Qou9hqV6wA:9 a=wPNLvfGTeEIA:10
 a=cAcMbU7R10T-QSRYIcO_:22
X-Proofpoint-ORIG-GUID: NOAN1Uoq6Bw8Q8k0HN7E1iyUi4MUQvyq
X-Proofpoint-GUID: WdNygcoXCkZ4zT8MG1YeAhdwwA9qvILU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfXx3U+L+brRT/t
 y9LkgHUBbHb0bCnamvWfHFSYYtCi+vxh5/tHjz2M9xl2TYkKPE7z/0i+1MbfCvLbrUboNr9CRt1
 tCjgUGeVsRQwy7g6JUD/+wfubZQdLfwrRbaAUybtfvnMpVHr6c9pf/tONCUVPNylG2mDo76eKWu
 7YqiYSdJLdaxRS9LSLyK6xSeBPXkt5lBA4znQiV5eG/svJRxA+BYSvKjQaI7o+yADVgqwL5kNND
 MLnrsAJVkzx836rhBoWgKhHs6oZo+81rfeJNZ5Q1AKEUdhj62m1Bgr6e9aJw0jQKaL9LZk6FweZ
 ruAZ53VnDC8+tTTOQqc8DxqsWjk/4VY+hm+S2JfEGcTQXw26wdDiH3WTWYC4th6Mixqr+MYz57Q
 sbAJBMVn8nkCK7cGF5xKgspr+Zk3YSoNgQ2ajkoW/VgdY92ZaNUTs5lzvpsN92dQnm1rtfZqq2J
 QVaN4WAtGHhKgh5Ls5g==
X-HPE-SCL: -1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 phishscore=0
 spamscore=0 malwarescore=0 adultscore=0 suspectscore=0 bulkscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170077

From: Sanman Pradhan <psanman@juniper.net>=0A=
=0A=
Commit eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current=0A=
registers") changed shunt_div for INA234 from 400 to 25 and shifts the=0A=
shunt voltage and current registers right by four bits. With that,=0A=
current_lsb_uA, which is derived from shunt_div, is the LSB of the=0A=
12-bit current value and 16 times larger than before. power_lsb_uW is=0A=
derived from current_lsb_uA, but power_lsb_factor was left at 32, so=0A=
power1_input and power1_max are now 16 times too high.=0A=
=0A=
The power register is a 16-bit value and is not shifted. Per the INA234=0A=
datasheet (SBOS844D, section 7.1.2, equation 4) its LSB is=0A=
2 x CURRENT_LSB, with CURRENT_LSB the LSB of the 12-bit current value.=0A=
=0A=
With the example in table 7-4 of the datasheet (8 mOhm shunt,=0A=
calibration 2048, power register 7188), the driver now reports 1150 W=0A=
instead of 71.88 W.=0A=
=0A=
Set power_lsb_factor to 2. Shunt voltage, bus voltage and current=0A=
readings are not affected.=0A=
=0A=
Fixes: eeca1114d1e2 ("hwmon: (ina2xx) Shift INA234 shunt and current regist=
ers")=0A=
Cc: stable@vger.kernel.org=0A=
Signed-off-by: Sanman Pradhan <psanman@juniper.net>=0A=
---=0A=
 drivers/hwmon/ina2xx.c | 2 +-=0A=
 1 file changed, 1 insertion(+), 1 deletion(-)=0A=
=0A=
diff --git a/drivers/hwmon/ina2xx.c b/drivers/hwmon/ina2xx.c=0A=
index 3ddc87986a42..7b81f77afd1f 100644=0A=
--- a/drivers/hwmon/ina2xx.c=0A=
+++ b/drivers/hwmon/ina2xx.c=0A=
@@ -204,7 +204,7 @@ static const struct ina2xx_config ina2xx_config[] =3D {=
=0A=
 		.shunt_voltage_shift =3D 4,=0A=
 		.bus_voltage_shift =3D 4,=0A=
 		.bus_voltage_lsb =3D 25600,=0A=
-		.power_lsb_factor =3D 32,=0A=
+		.power_lsb_factor =3D 2,=0A=
 		.has_alerts =3D true,=0A=
 		.has_ishunt =3D false,=0A=
 		.has_power_average =3D false,=0A=
-- =0A=
2.34.1=0A=
=0A=
