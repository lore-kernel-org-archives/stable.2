Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797380062;
	b=NTxAO/iqaaLFH3g9HHBmTuseaMyC+it76SMn0tZ9eRaZl/qyiqML4l63d7qwfbn9ZzhY
	 Iw7D/xRjazwejwlQBCM8qmeKmYn1Z+G//KpaNhXapcW7L4hn9yuAeTsZavNFDywMk1evE
	 gl7S1p9U2IeGG6s7SDzB14ADvEPD361nJjdbI+hgs+Sk7cWEAw/xw8RClBdOt9WdCBp/n
	 ErENewXwY4iRZNRe/2IgCedBnDzJWQPJ6sU5EW3EkqiVnnhfAAEplKVfriS2rJccG0e72
	 EmQds0TC2+bc8HtGoivuKemoHGBMg+OK7l04k6VPjfw+V44xyRNHwAhEtSBtSHW1jPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Received:DKIM-Signature:Received:Received:
	 X-SNPS-Relay:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CKqelBnMHswAPSMJoqWSGBxJxjpIjPhGybvIRuI3fSQ=;
	b=Lk/ngD6D0LbkhYGHOnEjyZaSCrdfqlCHWnlm5dbiD9fX1eMoaUMq9bn9rQeXzlghPl+Q
	 agemJjpUm0IMr70Y47CBCpbuawzMZmGQDGCb7+XsmfsJg7TbCBYNHweTj91OmxVVS6WHT
	 SPN01J7cSpOn8204uXqvY7PFB3yYVOb0SXgg6b59QryG16rU5rOMAGyFVPLG27xzNnFbl
	 ZnvhW9gmKlkwQzcsTtQ12EX5WWnhGLytfnNsWESb+mqosgaUrxvXk+S1+LZbwdW1VqYBC
	 aMK7sE21ZKc8ASI/bD5EFBW3tMcu2iN7yRQvScnwlfxXzcTty+Rqq9xG7R9RiZWVrmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=KgAGNWzW;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Q3pJXQeX;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=FZ+yRzxv;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23743606A31D;
	Wed, 16 Dec 2026 00:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23743606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=KgAGNWzW;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Q3pJXQeX;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=FZ+yRzxv
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG05va71404312;
	Tue, 15 Dec 2026 16:13:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=CKqelBnMHswAPSMJoqWSGBxJxjpIjPhGybvIRuI3fSQ=; b=
	KgAGNWzWxzOlplrW0z3G6qzU3Ocw7fKyghj7y8X2Rv9rq/zRXpnUmLGq6+hxGxas
	sFMmf4M1nS18zhTKPIt0MaKTonp5jVNg4vrr09DT2oNOUg6f/3IgJ6pnQiBpunjO
	9k2k4ofwDZb29OhtLP3hW0Y8WDYS1pgCt0exbDnehiuMWo1dDzkVJOF7RiUXaWgX
	1m05NPr87I0lnNTNXc7zdm0cJ5vmzr1pzPLZ6NpgTy8GDcEa7ebxf9L+jN0a5bSg
	hWFcnAK0Nln3xhibz5vIOZecTkr9qbeaKbDZmk7lrg1FKHJhiTM6iuvfMFnnCjjD
	EsoU66aL4TPI732TqkzNEQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jkft1r1jj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 16:13:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797380037; bh=CKqelBnMHswAPSMJoqWSGBxJxjpIjPhGybvIRuI3fSQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=Q3pJXQeXszdZzDnv8ufq8XqxAdujgVER3gGBSmIVkuli2b+K4wgrYQt/4/F0x6yrE
	 IRbRusqHMmvLMrg0FUu+5dbY5grmikHpJB9EJPFHAqjuilrf4TOXI8Mfe6ys5t8ltZ
	 QAEoeqDjo5AWnNMXbEQsxmRpiE5wGNSTcmf94iW4oGlpHp4wZdALbiKlVq1gzLPoRd
	 +nMfXfO7410Pmt0ZPI/l0FVCZ7KJI7HfSHzChnec7XLGtXF5sRMZlLPdkMGXi4Yipk
	 Nlnlkvp69gedpR2CYGN4JT+LozaYV/4HX9Kze86thNiQ4XR/VS/uF3fLQVCg0Vkk7U
	 XyhzdEi5d+/Jw==
Received: from mailhost.synopsys.com (sv2-mailhost2.synopsys.com [10.205.2.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 6F65F40226;
	Wed, 16 Dec 2026 00:13:57 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay7.synopsys.com [10.202.1.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id A052DA0766;
	Wed, 16 Dec 2026 00:13:56 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=FZ+yRzxv;
	dkim-atps=neutral
Received: from BYAPR08CU003.outbound.protection.outlook.com (mail-byapr08cu00301.outbound.protection.outlook.com [40.93.1.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 877CD220102;
	Wed, 16 Dec 2026 00:13:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CbyfT8bMVbG2zeE5b/cOd4z4+dEga1bZAm4Vv71SQxW4Gzez6t7ELW7N46SBZfKeLO6EXO8by4m4jZVIVah5KZ84exeBVuNrXYJ42KwjFxQ1UtZEfDpmhfuY1d9cIaYPgF5IPHTeFGlccHcl4uLoeLgw4nSzPjJqdcnH+RLZavsTmugxpjuAJ48pHStKYiD7ED1jaAlT1eXobV6RmP3jySIrUHfWC5lH6CgAdPNZ/W4J7Q9X9yEIDBHbXC3Fr1hpB3jol6BGoEdCRHDhZMB8bR1gZWrYuXSXSkMsxXtEYiWv06tqNK3FSdtP+UTn6WorFYA8my5EEgjlDSnNfXLwNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CKqelBnMHswAPSMJoqWSGBxJxjpIjPhGybvIRuI3fSQ=;
 b=mMbS+dURj/hEfjnGUc7slcuIE1vWps2rbHLyzAn/Ryo2wxSrHFwyxXx+VaY+haojfRlUFRPKQhkAb4hobWZHXOm+Waia9Ks3g2JKqK8K8y71UniKHUX62M7R41peCpX2/4DTPp6j7e2/PIGCsm+yms3KWjPEkQI8Eq1iTVMoma3+QiGPrWKckfxLAgIJ47JmK2F7/8xbNG/H5xblM/v4YhnHpzOcNRq+24+Glb9Sdie9PTXZYagvs4V5Yrqb6umVwXOraGdrwPjWHMScSfap2HF7XXtc9p2HMHF1J5Et/gO0yr79nldcCiyKSWAHq7tfiRIk6kOVORzhq6PL0861FQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CKqelBnMHswAPSMJoqWSGBxJxjpIjPhGybvIRuI3fSQ=;
 b=FZ+yRzxvOOOXGKRH2mho3n+5bSzRgv83eg46v3dYpDgEtkSII7QVdMEcC2GRyE/dbGCiI549ixxuyP+uWpKuJe8bN9ocoNy16fj54P7YE/zeIDYObfirdq2zhk7uXm7SlVrVra4Gv3mANa0xJqDYaiyM8WlLiWClGuacBuJKFmk=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by PH7PR12MB6956.namprd12.prod.outlook.com (2603:10b6:510:1b9::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 00:13:51 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 00:13:50 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Hunter Laux <hunterlaux@gmail.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>,
        Guenter Roeck <linux@roeck-us.net>,
        Doug Anderson <dianders@chromium.org>
Subject: Re: [PATCH v2] usb: dwc2: hcd: Fix DMA overrun of short IN buffers
Thread-Topic: [PATCH v2] usb: dwc2: hcd: Fix DMA overrun of short IN buffers
Thread-Index: AQHdhJkQ/64rD6Xe80KQqepiKlRnPrde23GA
Date: Wed, 16 Dec 2026 00:13:50 +0000
Message-ID: <ayHV40AFzdPT9GGn@vbox>
References: <20261205091423.1543329-1-hunterlaux@gmail.com>
In-Reply-To: <20261205091423.1543329-1-hunterlaux@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|PH7PR12MB6956:EE_
x-ms-office365-filtering-correlation-id: 67954819-bf47-402d-9d88-08df5b097662
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|261021123027099003|22082099003|18002099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022113327099003|261022075727099003|261021130227099003|261021133027099003|261026135527099003|261026130827099003|261022115727099003|261026121527099003|6133799003|261026140227099003|11063799006|261022105027099003|261021135927099003|261021121427099003|4133799003;
x-microsoft-antispam-message-info:
 581JVYPEHlmkl6PUanaQBgN/2PXjD+2CvNQMDCKYtWXYeTItr5KAW5ZgAB9kNVLQu1bBnxGxh/5CX6jcF+ELyAg+7DkeSfEk39PkfxgRRmEYyPw+myZ/WZR4IOzXmHy5YEIZ7uxVUQwPkE7FGhgCtqLmQHd4dDrndqWQQAKvq19gMPuAoXwUZkEVwQQCCIBpQCNPaiT6D7NqfhWBXXJ7UnUdug+Pl1K7VsrG6LmFCv+BDCNyZ2DhUqB16BrDvYu+KH/HhfrlANoF7MrZihbvEVRCwFWfWw7pJT4Spw7BUAcpMUZoiCvHinwo0dXDccTexrqbLXzPYX+sPmv2YGXLlaqSNE8y8V5TvifsOGxTd4zJY0sGZSM6s00mW8MYNo2WaLqwmzdoUziGNvHEplPeLkP2QEOuC7sjfAU/MD9MuCUkNgM1brfbTZ0FZzbuqEZ9XHpgKUtm8BaVeXOp3een1FSU+EDBobwfWUowjdTq+fmTFwB1CQXr4dGIiAksydtkggFpG1tnoBiNZ5dcHPfo5zHIZo9uDMNhhGJ2Xyj+NJ2NMuz6qleneyGX+NR5oCci1cVzdVmfKJBzQ2fdM1s7RQZYCAqpbRAP4zKFtrwxFFLFz6lTp4kO4AVQqNHeN2BbpSsGtPFQsISLIbHE7sAW5KnfgFaMNO5xZ6t3dejvYiBSf1uK0KeFYt6Lj9Ot5VC1
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(261021123027099003)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022113327099003)(261022075727099003)(261021130227099003)(261021133027099003)(261026135527099003)(261026130827099003)(261022115727099003)(261026121527099003)(6133799003)(261026140227099003)(11063799006)(261022105027099003)(261021135927099003)(261021121427099003)(4133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UzVaTFAvVmlMRG1EcmxleWlSL2FGZEJ3eTIvWThPZjBsOEppU2p5SGJIZStC?=
 =?utf-8?B?NHcwN2IrN1BZQmZZVC9sVHRQUDJjSk40N3Y2RFFIemlZTkQ4N2ZkcnZmZFVq?=
 =?utf-8?B?V1VPTW1raUJJdWk1WHcvblJlTENvZEI4RWRVSG8wdkdVUno5SVhQdmRkd0Zt?=
 =?utf-8?B?a3pGWnlCT1hTTWRFbksrS2VoS1FJSE5manFXOXlmQkFqTGhNZVdlZFF1MG5x?=
 =?utf-8?B?dVVDZHNwOCtYOTFFVlovN2duZHJDemRXU0dUdE1sdy95VngyRk1PL0JCS0Fp?=
 =?utf-8?B?Y0VIcjNXTVRIQnRNYmJYV1dZMmVwVzJrVG04RWphN1orT0ZFTVlNak1LNUpG?=
 =?utf-8?B?WEMxMmllZGQ0emNqUHBhQ05pd3pOQmRLWlpsbTFTWTR3T3V2bDZMUnF1bEVY?=
 =?utf-8?B?ckFPNDJUVFByQi9YVHVvNFRZWkJITWtOb3hmWk00Y1NhODA1cGVWNXZISGN5?=
 =?utf-8?B?OFhpNmIzUGwvd01sVTBKcnFMNC9BZ2xOejljSkF1ZFVQQTJVWE8xamEvcmFZ?=
 =?utf-8?B?WGtHVkdjYlJNSDVYYTRmRnNIV3FETEVVai9qUGlHdnNJaXNXbUR5ODhqcjh3?=
 =?utf-8?B?RlFDSUg0a25xS2hSMUQzalhFRFh0U0ZjdFJ2V3dvMzRQejNiM1ZNT3dwSWtQ?=
 =?utf-8?B?NkdYQ3ZZT3dxdEFyNUVuWXNldldEWGdUek5EM2Zub1J0N2g0WnF2aU45UlRl?=
 =?utf-8?B?N1p6SEwvdEo2bDFkaFRwOU56a3I4MEpNMTREcXJ1bVZOMStJWnhDM1Bya0Zi?=
 =?utf-8?B?KzNlL3JCS3FFT1lmU3BCUVNOZ2ZhTlVleGlIZENJNnpEYnkwd1JJY0pNcVlW?=
 =?utf-8?B?dWtqa1JtazVOYnpncE11TGlQU3Y1dlhLSEFzRkVBYnd3Y01xdUtIc2MrcElm?=
 =?utf-8?B?MG1pT3dyYzljSGhPbmRTVEkyYW5va0ZWOHJBdVJTSGdlRW9VOUYydWgzSnVZ?=
 =?utf-8?B?ZWU2YTlNbFlBRThGT1pJc2RiQy9EZ09DQUczYWN2TVoyRFd3dzFSeXN2OS9C?=
 =?utf-8?B?QmNVMVYrVGlaaEJmYm8yT2xSS0hMb2YxVHZ5OEt0MmVZS0k2NlltSDNNUmpN?=
 =?utf-8?B?VHA0OTVCT3RuNlZJTHR2TTdid1BQZy9oOFVNdE5lNzRtM2ZOL0thTG5jcVVJ?=
 =?utf-8?B?YUVnSXhzM0wwNGlxTFRtd2NjSmRGbDdqWVJEVFVISENPQXdBZkFVZTJMdldL?=
 =?utf-8?B?a1FzWlFpQUUwZGc5VTVWakd1aHMrNVp5TUw4YVZiZXB2ZkNsKzVtaEZFM3Iv?=
 =?utf-8?B?QTMrMXQ4bTgvNzF4b2dOeUxWUDZ0eTBxbnNuaFBKNWVDYWZ2Wk9LelhtVW44?=
 =?utf-8?B?cEloajVWM1ZRS3RBbnU0eEdybTQ5aXFGcXJzaTBIQTM0K1Y0NnM1ek00Yi82?=
 =?utf-8?B?c01JOEVlZUtqRHR1Q2RkTG9Jc3JvaXQrZ3h2NC9GcVJLUlExeFVKb2puYjJT?=
 =?utf-8?B?UFNwdlNHakNkYnJ5Mm9ybzgwMHpSN0xETGpibzRjT0V6NGFXUGpRRXBQVXZR?=
 =?utf-8?B?NFZ0ME5OK3JSU3dzZHgrdi92T1ozdTd3dVlpQTZxM0pBN1gzWk5LUksrbDRn?=
 =?utf-8?B?TFNEdTg1SzlFRDU3djBSWnNmVTg0T2VjQmdZMkZPcWJGUStQbDNSMTJwOEs5?=
 =?utf-8?B?dWl5QnFSQ29EVGxSWDVqU0JSYW5BcmR5aWtyL28zcVF4N0lIN2wvd05TclNO?=
 =?utf-8?B?a1VhekNlZkpnYzlJN2dreWlpQWJLUENjaXl6TG00YW4vSlBhbHRYbUc1aEV5?=
 =?utf-8?B?eURhTk1nRHc2VmlrS1FyazNYcFVZZk5DcVVUSzUwaUdldVRDQXJmQ2ZFSHdn?=
 =?utf-8?B?cTduVnY3L2l4bU5NdDNnbkU3SVUvMGh1dllVcWlhSXkvRGxNR0FDUDRJZ1Rw?=
 =?utf-8?B?OU1nbXk3eGpnU0xRWFhYR215WHZ6QzJ0dkxyQ29DYS9jZkdhVjFXelpTVGUv?=
 =?utf-8?B?d2pROVU1aFVCeUNOc1pxU1B6eWhUdHB0clV1QWpZQXpZbVF1L3R1dXhQajZh?=
 =?utf-8?B?MkxpVVJSSkFsemtZdVU3OXdyODR4dTdPWTR5YmM3a3VGUmNuZUtldTJLTzhj?=
 =?utf-8?B?NXowQjlhWWloTFJJaWsydkRmaVViV0ZRdjdXb3dveUlsaVJXNEdieHRQQ2J2?=
 =?utf-8?B?ZnlCcVhneks3aHY4VkZDbHVRU3huQnZPWHE5RVRTRXBTNXIxYWN6WHdOUzRL?=
 =?utf-8?B?cW5kdlFXU2R0N0E4RmxKK2lZQk9KMGxhU2lWN1k5QU14QlpVWmpMallpeG0v?=
 =?utf-8?B?VTJTZU1EWDdpcTFhaTRaU0VFd0xUdlJwdm1TNFUzbU5hS3Fva0NYeTRhV1o2?=
 =?utf-8?B?WldBSThWWE1FbXdkKzlzcUxzNTUvZ0FzVS9sbUQ2RXhpUjNscXM5Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4858A5B345A0214DAA98682F014EDA0C@namprd12.prod.outlook.com>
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
	HRvW2uMfuRCezezrEgijOSFSpIs4NcBhMt5QwMXrReXn4b3cLZw6XXWrDJn6i3TvKNvCumghISRUtHkkkJiQj9XdvtZgTmiGFeNZq4IZ6cFIjRsBao8niyGpD3f+f3dU/CvdutlRTAhXlHT8xA+1Gdz0i/woKNNZihjfO2NYcNnlXnP+Q/oKOMjCSRVNaEHNXsO18SmOdFd/vWVYNmmwdLYkHDLc+x7kG78bF1krgS6DmfpBHJJwZyYdK5/z5Z2f1+vr1sWire+vg+73Ln0MWfCKsgas0pJqQS4dzZFumO6kTLzT1zdmeIUW/Y6XbySo97yh/wWlScTGMdFWFLRZpg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	0nQzhvFEGEDCwoIcFJjRTxjUBkElyn24hVKCnpzraoKHW+3Yoyetiq/geZQRG+oKFnQIojPY9Qo4K6KUGwbswMmKJT4hfrU1quF8ifzXpuDqJMQ2HKlDmDUSs6sFTL7F29kFj0LewwX0nBXhBUEtbo1kHHOzXnO3YDF0MX2QxnWrONJEu2CADGjR1jybvP44QjNBHYA1QY2YtXOgnNeGu3EvJuzAdMOlcSfRV+NUMNUSdN1Lqhtajl0NfEdouo4JzQYklci3GQ0PQKFpJJbTl9vJb5QJ/wJJuzzl+o248xDhNBICFtV8RJvvsXNZNtxpc4DHb1AHA9VaIFd/F1/FdpZ+Ocmc1pcHgJJG3ASoyZ6Js9UW6VEFLqf/zeXKFak4d39zclGAFPd3PtEW3mRYs0xlTNRSaBCygcxd+49AVrTYFY5J5YloX5k+0nLEdFCGznU+3KAsjUHidhmdMFZ56IyKwNVYSwU6JPpzvyRhRFi8U9w/Ae5GZpLgCPEjmeJAW4Am0Z+ItcLx+ZRJiOCdjOMWRBclIoFUZ0TYBI78xI4jFzGOPoxcd9zp9CJ+xklKsDpfOCUE0Y4/frMJfQohRbCSvZ+zDx6tN/CayIVN56LtTyh3de7aLsJUPLEmVfymz8LErIB00h1SjVFEIgbroQ==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 67954819-bf47-402d-9d88-08df5b097662
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 00:13:50.8550
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wEuIIxREUPYR7Ium34/9i6ILeChykRdZ7xAKFdIvlgtaMjQ4JUNt3pLU7F0CeYIfODQz74hsVbKtYJ+jTQcIrQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6956
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMCBTYWx0ZWRfX04Xvl5dyf1vQ
 sZnnZP8pZLRxViB5AVeNjVRhi6hdLkVXgXnUhKW6HNCPAst85Eb5HxNX3FzzZ0opZ41YDFddwP3
 cn1UfaTEjFZh10jAuGec+tLephWC3bqgtoxh3gKP+5oAmB/QES0Z4SaxP+DyLtN2sUTq2FbWiD3
 WfsxGrO6QqTDnDrW0P+ikBtz6+gLVgvGbaG55CnZ4KS7a7L7Cg2e5KMWj8BSuElQ0oLiS9vWpdY
 1uDSUxFf20+TpmunhsqKPK/F3Mr9qzPuFqQBC8CkpL78SWiQNIY1kxg9hrwMbOCpp3IAdUS5c82
 TFrPTbYtj6p7D7gw59wDq3GQj2qvX5+OQBfEwQZJEl4r1lfTDFjZDboInwej3xTQmD45r7Z0tgL
 xLRJuaeb6B4d9AfyjHbpQrJqrFtdmbdYazQ8dUfmDm03bRhQbZyZhXlIpyBWYws4pfmJvRt93J7
 /yrQShUfhMbJYicYaPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMCBTYWx0ZWRfX492KfSWiy8H6
 S6PIxRDo4lvxipq6mrqwBF7Ncn9YzZw5FsheBDtlRpdAweLqn6EYuB2rtLkQh/mMuPbSrUga54L
 uxJUx+Hhgt7DF6fTcKdzM6J2EpaxEdo=
X-Authority-Analysis: v=2.4 cv=d4VgWhjE c=1 sm=1 tr=0 ts=6b21d7c6 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=VwQbUJbxAAAA:8 a=_jlGtV7tAAAA:8 a=cm27Pg_UAAAA:8 a=pGLkceISAAAA:8
 a=v5afKqam0HAIU0XyRcsA:9 a=QEXdDO2ut3YA:10 a=nlm17XC03S6CtCLSeiRr:22
X-Proofpoint-ORIG-GUID: 2cVDoe_OTqlRHHMgXaLksxpXY8ER4OYe
X-Proofpoint-GUID: 2cVDoe_OTqlRHHMgXaLksxpXY8ER4OYe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 suspectscore=0 adultscore=0
 clxscore=1011 malwarescore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 spamscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160000

T24gU2F0LCBEZWMgMDUsIDIwMjYsIEh1bnRlciBMYXV4IHdyb3RlOg0KPiBkd2MyX2hjX3N0YXJ0
X3RyYW5zZmVyKCkgcHJvZ3JhbXMgZXZlcnkgSU4gdHJhbnNmZXIgYXMgYSB3aG9sZSBudW1iZXIN
Cj4gb2YgbWF4LXNpemUgcGFja2V0cywgYW5kIGFmdGVyIGEgc2hvcnQgcGFja2V0IHRoZSBjb250
cm9sbGVyIGNhbiB3cml0ZQ0KPiBwYXN0IHRoZSBieXRlcyBpdCByZWNlaXZlZDsgaXNvY2hyb25v
dXMgZnJhbWVzIGFyZSBwcm9ncmFtbWVkIG9uZSBhdCBhDQo+IHRpbWUsIGF0IHRoZWlyIG9mZnNl
dHMuIGR3YzJfbWFwX3VyYl9mb3JfZG1hKCkgYm91bmNlcyBvbmx5IG1pc2FsaWduZWQNCj4gYnVm
ZmVycywgc28gYW4gYWxpZ25lZCBJTiBidWZmZXIgdG9vIHNob3J0IGZvciB0aGF0IGlzIGhhbmRl
ZCB0byB0aGUNCj4gY29udHJvbGxlciBhcyBpdCBpcywgYW5kIHRoZSBtZW1vcnkgYWZ0ZXIgaXQg
Y2FuIGJlIG92ZXJ3cml0dGVuLg0KPiANCj4gV2l0aCBTTFVCIHJlZCB6b25lcyB0aGlzIHNob3dz
IGF0IGV2ZXJ5IGVudW1lcmF0aW9uICg2NC1ieXRlIGVwMCk6DQo+IHVzYl9nZXRfZGV2aWNlX2Rl
c2NyaXB0b3IoKSdzIDE4LWJ5dGUgYnVmZmVyIGlzIHdyaXR0ZW4gdG8gYnl0ZSAyMCwgYW5kDQo+
IHVzYl9nZXRfY29uZmlndXJhdGlvbigpJ3MgOS1ieXRlIGFuZCB1c2JfZ2V0X3N0YXR1cygpJ3Mg
Mi1ieXRlIGJ1ZmZlcnMNCj4gdG8gYnl0ZSAzMi4gV2l0aG91dCByZWQgem9uZXMgdGhlIGV4dHJh
IGJ5dGVzIHVzdWFsbHkgbGFuZCBpbiB0aGUgdW51c2VkDQo+IHJlc3Qgb2YgdGhlIGttYWxsb2Mg
c2xvdC4NCj4gDQo+IEFsc28gYm91bmNlIElOIGJ1ZmZlcnMgdGhhdCBhcmUgdG9vIHNob3J0LCB0
aHJvdWdoIGEgYnVmZmVyIHRoYXQgaG9sZHMNCj4gd2hvbGUgcGFja2V0cywgZm9yIGlzb2Nocm9u
b3VzIFVSQnMgdXAgdG8gdGhlIGVuZCBvZiB0aGUgZnVydGhlc3QgZnJhbWUuDQo+IEtlZXAgdGhl
IGJvdW5jZSBidWZmZXIncyBib29ra2VlcGluZyBpbiBmcm9udCBvZiB0aGUgZGF0YSBpbnN0ZWFk
IG9mDQo+IGJlaGluZCBpdCwgd2hlcmUgYW4gb3ZlcnJ1biBjb3VsZCByZWFjaCBpdCBhbmQgd2hl
cmUgdGhlIGZyZWUgcGF0aCBoYWQNCj4gdG8gcmVjb21wdXRlIHRoZSBsZW5ndGg6IHRoZSBkYXRh
IHN0YXJ0cyBvbiBhIGNhY2hlIGxpbmUgb2YgaXRzIG93biwNCj4gdGhlIGJvb2trZWVwaW5nIHNp
dHMgaW4gdGhlIGxpbmUgYmVmb3JlLiBGb3IgaXNvY2hyb25vdXMgSU4sIGNvcHkgYmFjaw0KPiBv
bmx5IHdoYXQgZWFjaCBmcmFtZSByZWNlaXZlZCwgc28gdGhhdCBnYXBzIHRoZSBjYWxsZXIgY2xl
YXJlZCAodXNiZnMNCj4gZG9lcykgZG9uJ3QgZ2V0IHRoZSB1bmluaXRpYWxpemVkIGJvdW5jZSBi
dWZmZXIncyBjb250ZW50cy4gTGVhdmUNCj4gVVJCX05PX1RSQU5TRkVSX0RNQV9NQVAgVVJCcyBh
bG9uZSwgYXMgdGhlIGNvbnRyb2xsZXIgRE1BcyB0byB0aGUNCj4gY2FsbGVyJ3MgdHJhbnNmZXJf
ZG1hOyB0aGlzIGNoYW5nZSBkb2VzIG5vdCBwcm90ZWN0IHRob3NlIGJ1ZmZlcnMuDQo+IA0KPiBM
aW5rOiBodHRwczovL3VybGRlZmVuc2UuY29tL3YzL19faHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
bGludXgtdXNiLzIwMjAwMjI2MjEwNDE0LjI4MTMzLTItbGludXhAcm9lY2stdXMubmV0L19fOyEh
QTRGMlI5R19wZyFaRldET1Y1NjF0UEtYU3dtT1ZrNWhYaVRwbnJwVUZkdGp4dTYzQS1MbzBTX011
S1h2UTJRWDI5enUzSXpVLTFBS2szdFZoSEFUZmhONUFQTlNiYTZ4M2pkJCANCj4gRml4ZXM6IDcz
NTlkNDgyZWI0ZCAoInN0YWdpbmc6IEhDRCBmaWxlcyBmb3IgdGhlIERXQzIgZHJpdmVyIikNCj4g
Q2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gQ2M6IEd1ZW50ZXIgUm9lY2sgPGxpbnV4QHJv
ZWNrLXVzLm5ldD4NCj4gQ2M6IERvdWcgQW5kZXJzb24gPGRpYW5kZXJzQGNocm9taXVtLm9yZz4N
Cj4gU2lnbmVkLW9mZi1ieTogSHVudGVyIExhdXggPGh1bnRlcmxhdXhAZ21haWwuY29tPg0KPiAt
LS0NCj4gDQo+IE5vdGVzOg0KPiAgICAgQ2hhbmdlcyBpbiB2MiAoU2FzaGlrbydzIHJldmlldyBv
ZiB2MSk6DQoNClBsZWFzZSB0cmltIHRoZSBub3RlcyBmb3IgZWFzaWVyIHJlYWRpbmcuDQoNClNh
c2hpa28ncyByZXZpZXcgbG9va3MgdmFsaWQuIFBsZWFzZSBhZGRyZXNzIGl0Lg0KDQpUaGFua3Ms
DQpUaGluaA==
