Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.158.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796433930;
	b=TmZjWTbBet5U+Z+7vQMVRcMcMB1dMOIOsEUY+01CiQ4U+h8CiASw6SfdA2A3ibAz3rT5
	 E45rXmi+kz06mN+KrUX+GHsoYSMvR+FUWU7pqoK7nRl6BXJa/aY092eC/RT7Cp3MEq2el
	 9R0c6oEESbq9oB4kFjdBT4IiL/DlfIbgouQ6lYTMUD9WQra5OrFIun71PtyOnyd95ibGl
	 gu1t/RbWjb8emtH2cn+5u8fI2rjI06HgmwHwjNOt4eH0JFKbze8NMhCwLbRVVe1xwmxun
	 V3NMIIhBl7/J4YBl9lyXm3TvMJ9i8F8Pb+o7BioDmlkJYpCi+VgoyR2T66ca8DiBe0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433930;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6FEvNbObpVgFqQ+ultW9OXRhflipLWMq95psTULe5Rs=;
	b=VeJLEsGk5MpUXt0m5IgF81k5nYgnumeP6xkczAw5UUAVY19qKcBa+ZgEnaAetMQdZcgC
	 dR5vH2zafw4TkgfbtTscrV4fNwmXKpqQY3I8AVSiTKGV3Imw3VNEzg9pUEWozSzssCAB+
	 HMINfQzCQHFdOAiHdp4ieaD3okeQBZUGMl0FslrYzYcbM5RS3sliPb4Xqr3JP+IioDsj9
	 U7MiYRnBijAj6IZuih07IlB+h4yW0q2xcVK5tsbpJaRbwxVgIA2p9KcoKug+PEgD33T64
	 PzHGYGqu+Ef+m9/WXw/TB8MpeIj8Im4gKP48oxTHl+aoWbZ0Uo4Jr7m6q6kYiTZ/nWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=izKqBbDO;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b="Y6/UcVZ1";
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=j3Qdf6Rl;
	arc=fail smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088E4606A335;
	Sat,  5 Dec 2026 01:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088E4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=izKqBbDO;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=Y6/UcVZ1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=j3Qdf6Rl
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LdeFA529478;
	Fri, 4 Dec 2026 17:25:26 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=6FEvNbObpVgFqQ+ultW9OXRhflipLWMq95psTULe5Rs=; b=
	izKqBbDOn4JtMTw7GOPJ/JTmnHRB8h8nxE7+l7WW4GEy/tQ6pRyB15EUb11e1Hny
	dC4mdtz860j8Hdq2sGUaIUFWluiPcRh6Q2EwUXH3C5l5gCyCevvoUze2bZKl8BDE
	0yfexGtF9aehAOar16ZqKhsx29MgL9RY8YJSD/+dWsHML1sEyswUFCuVFQ5J38Z3
	QrkOYJ0thAUA3TDvjbUTZn+jlSr76R5IrzuHTJUHEdXftXn0xAjgOoG0hBNI2n/3
	ROeimRQ/yaqnCztET0UVFTJLwdrXdjeE+u10bWbL0nJMxvgnf+7ou860wAEVO+0u
	3d8XYRNyrkYK2UbMQDoROA==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jc3vfhn4n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 17:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796433924; bh=6FEvNbObpVgFqQ+ultW9OXRhflipLWMq95psTULe5Rs=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=Y6/UcVZ1fQ3u6Nic6nul0bWqRF6ZwEiWsYsmu8cXNiAq8e84pFg6wlbmWBYBrdm7d
	 G9tFjyO6KKW4rtzDWjfFTtbOjcd0SjFpgVYiWi3+B8UOWQeZy7JdL6sfRQ4HDPE/c5
	 W6TWl8e4JBjqb1w8irMR8RiJkzMpMcjkY0MH2a631HF9VEI0k3tpmiR3mNfZM7FlZu
	 8clxNePNpEdHypGkGp4bWxdq65rPyzKKkwNn6gJ3DqDb1N2q+p+whXxzz7EaJ3p67t
	 ELhMvhGg8CmRvLr02tLEQuu28b5zjwcXQK59KUj21LTzlvpX02kNEvHThS2MGGa8Hp
	 xNNKCT0GeYmBw==
Received: from mailhost.synopsys.com (sv1-mailhost2.synopsys.com [10.205.2.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id D0F8840126;
	Sat,  5 Dec 2026 01:25:24 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay3.synopsys.com [10.202.1.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id AE3D9A0072;
	Sat,  5 Dec 2026 01:25:24 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=j3Qdf6Rl;
	dkim-atps=neutral
Received: from DM2PR04CU003.outbound.protection.outlook.com (mail-dm2pr04cu00302.outbound.protection.outlook.com [40.93.13.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 10346404F0;
	Sat,  5 Dec 2026 01:25:24 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vM0wLL8vyspewxnQj1HCLMydg0KQjduRfRSUx+SewghqVgJcZbXx88nACjdwhGdCFB2jq7mclVCwB0hvzQP51Hp0FoDX8Niu7MCEKL9mZaJu10tnQc3TRFN4fWBaV0NB+URGBLIanKdNgZ6tskaFFn4q3r1Y+1kKJv8vWSZZBxps4iQXgLTx+TSkpnAkqwnNJDrFFTQrA7l5DbXZP7ok90W41iON8VH477x/S3NQMn9yZP9UdrjAZywKmmMWJxSE65gBxjPdYkk3EUZpMdhT7TNv3IvGIrestcss6pkodbvSZaJsProTR3FUtlBTGMmFG8NYwiLJyrWKwDNejMAIiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6FEvNbObpVgFqQ+ultW9OXRhflipLWMq95psTULe5Rs=;
 b=NuyDQropw8uU/cZa5YH45vkBOgx3xMaWXv0xvxUOAWjLQqiaxH9bvGPwYjz5xj737LL620WwdE8oU9ONS7NVtOYc8b8kLUvAeEYivaF+mvA57je1RJbMsBgAKf1wBvrc09J7bZ31UHRc7Vs1OJZqm770SpLAEtCEtL274G8Y9cVPJWE9y+nMbo5IZby8efoIz1pox6NtUNcIiYiNIB8YhtES3CgygFSsedbVAzCv5jywWAAu7BQkHiAcKAmhYkIDSctaYni6oj/085VPYRB4SlZ8NPZhqdXKTe9bvW50Tm2OfaUB/ThMtFMEmwMM+ONi1tYh+vzFiCWtIRh/VrQOpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6FEvNbObpVgFqQ+ultW9OXRhflipLWMq95psTULe5Rs=;
 b=j3Qdf6RlcsVn0Zffd/uoW55/Jsw1n1QVdqqyfcYBjzLsVAkAE/r7HANiIKLbI71bnCwGfyp0p9v7YXJNaHe2LEQnHA5QKuF1m01ho5VAzGGVa45tf+sS4IokbKSJj1SfYbkd710Qhp/Jxg731KEDSeb0JTDYnOOpuOlhqQ+RRUI=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by LV1PR12MB861631.namprd12.prod.outlook.com (2603:10b6:408:515::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Sat, 5 Dec
 2026 01:25:20 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 01:25:14 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "git@amd.com" <git@amd.com>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v2] usb: dwc3: skip extcon lookup for fixed-role mode
Thread-Topic: [PATCH v2] usb: dwc3: skip extcon lookup for fixed-role mode
Thread-Index: AQHdgbfzV0XOfigKmEmckHxxRd4qyLdNq2AA
Date: Sat, 5 Dec 2026 01:25:14 +0000
Message-ID: <axNnzvTmpqvVz_q6@vbox>
References: <20261201171731.730281-1-radhey.shyam.pandey@amd.com>
In-Reply-To: <20261201171731.730281-1-radhey.shyam.pandey@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|LV1PR12MB861631:EE_
x-ms-office365-filtering-correlation-id: 318b041e-4a2c-4c9d-eeeb-08df526e9d33
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|38070700021|56012099006|261022075727099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 5wwMAViRg0H5qN65vuRLg3K1qreRi9igN41iEFqpBAVdvkeZPUcqiMJyh2bspEmd/sOVt+bw+RUa22NX1dRrkoN+UzZj8j81s86mqb5oZwBeSbVEt0taJQub9xoWu5cKBRjgeBrTVe7NznWPsAc5NHm9RErw06j/4iykfufZGvU0pkWeWxPYVaedRCu7ECKsiKxHwGy+V0vm7+o/YuN1J173LnB8u0KbdXilGyKWixhCUozPyMGmuth5FsICGFr+iYvJK5nI0IEqd/BQ+y5ff12bu00tIO+Spgofg1giPrLdKS7wdAku5Vdl1W7/Z7198HbbrTSqRx/ViCvy6Gq1yzSu+8fRg20dgjTrqGFCiv5LYDo8+ePVmHFzp83NfFOsj60dCyg0bj9Znx5XbCsedV8XeWRos1Ev9ZndkvwG484sjOZaEzJImhtM2ZOKFyRpVPdy3rX646jNLgspBYOAktV7EsjJQKy1OpQg/eM5L4iveE0X9OstPcYqH2To+eDMVrxKhftM7VHKRk+2sFIO4Wx031TKxIzRT3O2+yLOkH8KVlPAhgoc/UxOOz3OfEclJjzwTGISP/2ajmYbinvehcTR5EeLHmp0XImvUTEwM/f/gXdaIxlHMoaI07ORDYMMauTWo1bmC+NW/VLngWuVKeX1to6AyIkYQ6XwGt5wfYGglYDVuCzXkEXG3oDzr/qFVUlh43aIDmVLEW/WT2bGlKg/uB/0YednhQ3WqAUiND0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(38070700021)(56012099006)(261022075727099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?K1JDbW1zVXo5M3Fqd1RUTUtNd0ZLUlY1ZjBZYzB1SFRQd0ZORHEzQ3BPZGIv?=
 =?utf-8?B?Qko3YVNXVFpocnFSbzArUHRVZzlNQTJRdjJEdXI1ckVpTFQyZG1xWGg3S1hj?=
 =?utf-8?B?N2dINVNsWThmQnZrTXlxUTNPU2F5R2I3OXpNNVkybVJKbk1QVU9xVjA3dDF0?=
 =?utf-8?B?WnRGVHcxRzg0N1k0RlZRT0k3cHVPdVRGcTRJUkNtUS9YaDFRWTVkNXZ0cjBk?=
 =?utf-8?B?M0NDUUVHMFhha3h1WUhmU0JDZjZZVTk5QUxuNnBTMXZBQnhOdXhYdTRaSUhz?=
 =?utf-8?B?WnF4SllMZXZ2a1ZTY0ZTQkQycmdqQ1ZaTGtRc2FpaWNDdmdvbmZXSkNuTDdY?=
 =?utf-8?B?UDdBS1NFZzRsaUw3VWtVcGNTdGpuTjEzam9ZVVdVTThSUTEwc1FFVndOcjNO?=
 =?utf-8?B?Tk1RT3Jwak1HbWg0eEswL1dCSzAwWFhZcDl5YzJaNXJoQ21RV1R5VVBQQWVQ?=
 =?utf-8?B?eXdkYjRLZEN2dDU1clF0MDFzTURqWlFIR2djaU5MWUxoVHFMSUo0alhhRFBN?=
 =?utf-8?B?WDJUb2hUN1RaRlFjbGYwU3pyeWZZd2JVN2h5UFNxaE5SaHdYYU5oTmJYRUpv?=
 =?utf-8?B?UjAzTFc4bi83eGI5NjdQZDFiY1JNc1ZsS1RCU1FQclZvNHVpYmRsSzVjU1Zz?=
 =?utf-8?B?TFlYcTMyWjloTWRGNUtMMnJ4WDBmK2wzKzVLSHgwb2Z0NGhMOVdvaHZjNWNy?=
 =?utf-8?B?TStlcmQ2VDNNdFBaTGFka2l6bk5LbUV4WUF5MjZoZldRRERPZlpHVTR3a2ZH?=
 =?utf-8?B?ck95NmRXR1pybG15b1hFamMyMFR2eWI4TTVUellIZm1BcXVwOFQ5b2NJMzZr?=
 =?utf-8?B?cnVQalBxZ2w4OHVYVGhuU1p3bGgvdUZXV2Qrc0tJcTFDTXQzZVMrTTFlQjhK?=
 =?utf-8?B?T01vemMzK2FFTVdMZ2gyK3lUQ1hiL0J6K3BHNldvUmZoSFVLM3BFSGVLWEl0?=
 =?utf-8?B?Z2pkdllxKzd5dVpwcVRaR2RDYVZxSUlTZlJTc25DcGlNTGlNc2xIR0lONThP?=
 =?utf-8?B?MExHSXVxb1A4aEZYeWFjUXRDTzRIVHBrM3JuRWNJUFhjSVBEbExpRDQyRWl5?=
 =?utf-8?B?cUhSQjZEZU9PMUxreC9kNkJYT1J5RnBnNTljdTlUWkVwczZvSC9uN09NUzhD?=
 =?utf-8?B?SVBYTDZRWE1ZeCtqOVlzdjVvLzIxdEMwWHYvNElXS1Ivam9IOThjY3NveDli?=
 =?utf-8?B?MnI3b2F5d1YxSUR2b1JHaCtQT2NWcG1RbmpnM05vazFNREtSbEFadTlKWXlD?=
 =?utf-8?B?MWRlY2JoSnRYWlpMcHgxMHVHTCtObStSUWxidWlibmFTQ2RUMExaV3Vmdy9M?=
 =?utf-8?B?alJQNERzWjNtTE5zVHExN091cTVPUW5LVUtleVlJajA1OE1sYk9uSTNoKzAw?=
 =?utf-8?B?OWlBVjVJa21yalZyVm1TR0ZxTU9tWW9Gdk1RcTRXTWVMeG5lNmlGTzBUd1dN?=
 =?utf-8?B?b1ZqU253akM1b1ZqaFZIRHh0QkU0ZVBBZk0yVldRYURVTyt4Nmd4d29zMk9C?=
 =?utf-8?B?c1pFS2FndG9hU1B2RUo0R1JyaE1EMGVUdVRRN3lkVlh2SGlSb0k5ZGVMZTFw?=
 =?utf-8?B?MEdHZVE4STNBSng5WTFHZzJZV25NQlgrdUl3eHl0TUUrRFVORVFrLzd5amVa?=
 =?utf-8?B?Nktud1Z4YnIvZy9Ka1kyYUVFMlE0djkzY2dMVGJxbVorSE5ETElydmswR0Y3?=
 =?utf-8?B?MSt1VlJGN013cVhRNit6V050K245b3NTaUVVdTA0R0FvajRTN1FGNUd4dmlI?=
 =?utf-8?B?d3hicDY1R0ZKdGY0Z2VvTTRtQ1p0cno1cExseTlmdVgyV1U2cDhDSTV6Zkt0?=
 =?utf-8?B?WjN0U2FPU0cvMXkvUnQvRkQrOGxYQVh5Z0ZoL1BZN0dLMkZYdkIyeVJFMWNn?=
 =?utf-8?B?M3MySGp2ZERvUTdQMGtTbU1oWjJnS0hEdzBVRzNpM3RZejByNnFCWGEvK3gy?=
 =?utf-8?B?NUVFOVAraUdJTE9VcG1TNG5uWUszdlRZbGRUVzJqb2p1bWVHTEF4dkc3NC9p?=
 =?utf-8?B?UmRmNDhMWG1wM0xYOUg0bDBuRnZ6a3BWc1lHU3VXYlRnL2xwcitocG1zUXBO?=
 =?utf-8?B?KzM0NmlPc29rbkhwQms0a2RzeEtadXZ0cWd1akkrSmV0TSt4KzBWQjhXY25C?=
 =?utf-8?B?QitqdmVzSnF1ZVk0Lzk0UlNkNGMza2RaQ3VrQmF0VENwMzdoZlN6MVgrQllC?=
 =?utf-8?B?TGRtbGk5MkxWV0JBem14OTdnNGtGUGxnZnV5elhlWnorZUQ1QnBkZVcrdU5w?=
 =?utf-8?B?YzBOSTg0U3YrTStsdFhDUCsrNUwwV3VkQU5aZEhaTTVKbnNiYmRFR0pXa1NW?=
 =?utf-8?B?QUVaVlplVUp3Q0pLSWhjZjE3N2h6eFNrL1NTbEYySnM0OTJEbzRBQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <AA5803E86E79084AACC01816C2004EB6@namprd12.prod.outlook.com>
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
	UIuwVe5QN6SBd/WiGakmywsNBm32sDEPJ6t1PArEkjlFwzHnmU/lYi6gNTO3OxSWJ/uUEkCHOnED9VCvxe0yxybapbngGMIWJoISrO51ihqQjYWJg8QUfjGTcToTc5Rq7bwDq++TojmE/VtBel/l2AZl3oc0IIa8aFwB836BPAbRJ7vQ1VuLDqER3Ilq3Q8YdY1e5fT10YAmMp2y+E7iCb/TrCSkm3xIppAm5Kvr3MzP5KBDZpOFJp4j5v6cgnFfXmyBY0slRWY19sZtzxq7HuKsN6zSAcZ1N56USpT5emxmpWSGJjNK5Jl3F8d9MB7wKTKtEi23Jb5wXhcowc2Hqg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	gWL9/uNQevMtmztiyRA0d3olNkubi6YwBIklLE+YXFlMIbIVu6fKbH4eA5TRQnrITpMWEg9Pxvl9rFMcFoPPwvnqBpvDwd3bcYBsjOL2gHXlJdqr55rY+sDI5c9byLRr6yNi23pX9+NZr+COIJuU4MYpURiygoLmiXQGDEeCwvlsepBpjcgPk6ReDTXHDJuAQeXSVQJAwMOagvNYlVlsIhsg87pOsqKIlRYfUbeEwmz2NPxIW9nfp6EDJtrabSOdCMbDDj0MCLooxom5wHXkaBr3DcVgVyJ9VpGxDoYKNQAffFYqftHB1oS6l8rjbyP4gmNNoY7E2+ck8uL3ZFGpKvnAUqwO04qmHoPuedu7rMhsGEPjbQcMHR/Ln1Rb+EKeCq7K02hJmnrOnsMEoIuukVfKX3dzvjo+9YmSWmpQtuCMWJddTmuMRB4IUFCMhI4+K3Oo36E3Znpyo0GQUDlz9Se/0FpDsjtVUHoimkSPUm4Z8FKQbmanLha0Yr7GrzGzxEc4TpXEmPXBXX+UEJD8l4uREJax00rHDFRtd2sszUXee5DiR4kSdFUDmtT4FaKo2E+nDFuY2EZ1EzRB9f3LmDcxEtuiyLgM7ZkBe9IKFKzioUP3hFptdwmqw4TmaErFpLX+FVTL+p+6p4ArNVCnpA==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 318b041e-4a2c-4c9d-eeeb-08df526e9d33
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 01:25:14.7152
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: An5qoRgaUcJgKwPFIY60v6nrklYmeW6frXvkG7RiRrIPKPDjLbzXMI9CE51m7uqLibP8bg8nJmzZhApWhycN9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB861631
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwNSBTYWx0ZWRfXzZVvcQyZbunq
 8XPM0GFJVmrvekH1XqI/rNJzqy7cmiUr8esAamA43rOJCa1B2vnauizJvubzk1+JRzjXfaxRD5h
 gJSYYanORhk1GyxpFvi1xsodvmdpx1U=
X-Proofpoint-ORIG-GUID: xZGtjyD5QQL1NJ_5qwPw-9pqoL8jbOed
X-Authority-Analysis: v=2.4 cv=N8W8hG9B c=1 sm=1 tr=0 ts=6b136805 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22
 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=jIQo8A4GAAAA:8 a=WFn-J8GGW1LTpXiyV8IA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: xZGtjyD5QQL1NJ_5qwPw-9pqoL8jbOed
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwNSBTYWx0ZWRfX/VcT0sp/1GZe
 lrzFIEDRZzM1G4Y5NwjMygyXTUMdx+zjQIsM7VwNxcpJsHFOkuOLsyzgCKRJvYm+/B5pWDePTrT
 Io0njjAkEWwC3ZJ48egJQEAI7iwgmqAO8w4kIAmJqnT5omcwKdZJwBr18HX8E4gsUImsOyfiNyq
 2MDIyopbbi3z3lLY0R7FyvsH2ZzugFyKQrn7Qlwj+xRJKX8hfUoLkSwh1/IgtrybfS1SL3ko1SW
 XySdGmu2dEfS4v3TEkQzP6lETA9Y4i4O5jgiB0J2f7WBqqWHE4MP0CZBLYHyvCOCoW/Ebhei45M
 uhS7lO9xk14Bvq7IEJC5mh46lVwLwLUbHELob3ic8USDVM4HW9k6PW13Crr2v4+lQHhmhMNtIqi
 LzV/JFZxZCCn4WdJjHqn10/WYcZpYXuTVp+jKmBI2xvAxA8GYb8CyStI88lW+5E7aus4ZOY+bpG
 NEkvcloydtAf/zutXlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 clxscore=1015
 adultscore=0 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612050005

T24gVHVlLCBEZWMgMDEsIDIwMjYsIFJhZGhleSBTaHlhbSBQYW5kZXkgd3JvdGU6DQo+IEFzIGEg
bGFzdCByZXNvcnQgZHdjM19nZXRfZXh0Y29uKCkgd2Fsa3MgdGhlIE9GIGdyYXBoIGZyb20gdGhl
ICJwaHlzIg0KPiBwaGFuZGxlIGFuZCBhc2tzIGV4dGNvbiBmb3IgYSBkZXZpY2UgYm91bmQgdG8g
dGhlIHJlbW90ZSBub2RlLiAgQSBQSFkNCj4gInBvcnQiIG5vZGUgbm8gbG9uZ2VyIGltcGxpZXMg
YW4gZXh0Y29uIHByb3ZpZGVyIHRob3VnaDogaXQgbWF5IGxpbmsgdG8NCj4gYSBUeXBlLUMgY29u
dHJvbGxlciBmb3Igb3JpZW50YXRpb24gc3dpdGNoaW5nLiAgVGhlcmUNCj4gZXh0Y29uX2ZpbmRf
ZWRldl9ieV9ub2RlKCkgcmV0dXJucyAtRVBST0JFX0RFRkVSLCB0aGUgc2FtZSB2YWx1ZSBpdCB1
c2VzDQo+IGZvciAibm90IHJlZ2lzdGVyZWQgeWV0Iiwgc28gdGhlIHByb2JlIGRlZmVycyBmb3Jl
dmVyLg0KPiANCj4gQW4gZXh0Y29uIGlzIG9ubHkgY29uc3VsdGVkIGZvciByb2xlIHN3aXRjaGlu
ZyBpbiBPVEcgbW9kZSwgc28gc2tpcCB0aGUNCj4gZ3JhcGggd2FsayBmb3IgYSBmaXhlZCByb2xl
LiAgZHdjLT5kcl9tb2RlIGlzIHN0aWxsIHRoZSByYXcgZGV2aWNlIHRyZWUNCj4gdmFsdWUgaGVy
ZSwgYXMgZHdjM19nZXRfZHJfbW9kZSgpIHJ1bnMgbGF0ZXIsIHNvIGFsc28gYWNjb3VudCBmb3Ig
dGhlDQo+IHJvbGVzIEdIV1BBUkFNUzAgYW5kIHRoZSBLY29uZmlnIHNlbGVjdGlvbiBmb3JjZS4g
IEZhY3RvciB0aG9zZSBvdXQgb2YNCj4gZHdjM19nZXRfZHJfbW9kZSgpIGludG8gZHdjM19nZXRf
Zm9yY2VkX3JvbGUoKSBzbyBib3RoIGNhbGxlcnMgc2hhcmUNCj4gdGhlbS4NCj4gDQo+IEZpeGVz
OiBkMTgyYzJlMWJjOTIgKCJ1c2I6IGR3YzM6IERvbid0IHN3aXRjaCBPVEcgLT4gcGVyaXBoZXJh
bCBpZiBleHRjb24gaXMgcHJlc2VudCIpDQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+
IFNpZ25lZC1vZmYtYnk6IFJhZGhleSBTaHlhbSBQYW5kZXkgPHJhZGhleS5zaHlhbS5wYW5kZXlA
YW1kLmNvbT4NCj4gLS0tDQo+IENoYW5nZXMgZm9yIHYyOg0KPiAtIEFkZCBDQyBzdGFibGUga2Vy
bmVsDQo+IC0gVHJpbSBjb21taXQgYW5kIGNvZGUgY29tbWVudCBkZXNjcmlwdGlvbg0KPiAtIENy
ZWF0ZSBjb21tb24gd3JhcHBlciBmb3IgZHdjM19nZXRfZHJfbW9kZSBhbmQgcmV1c2UgaXQgdG8g
ZGV0ZXJtaW5lDQo+ICAgZml4ZWQgcm9sZS4NCj4gLS0tDQo+ICBkcml2ZXJzL3VzYi9kd2MzL2Nv
cmUuYyB8IDc2ICsrKysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tDQo+ICAx
IGZpbGUgY2hhbmdlZCwgNTMgaW5zZXJ0aW9ucygrKSwgMjMgZGVsZXRpb25zKC0pDQo+IA0KPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMgYi9kcml2ZXJzL3VzYi9kd2MzL2Nv
cmUuYw0KPiBpbmRleCBmNGFhNmEwMWU1MDAuLjkxNDZkMDZlN2VlMSAxMDA2NDQNCj4gLS0tIGEv
ZHJpdmVycy91c2IvZHdjMy9jb3JlLmMNCj4gKysrIGIvZHJpdmVycy91c2IvZHdjMy9jb3JlLmMN
Cj4gQEAgLTQ2LDYgKzQ2LDMxIEBADQo+ICANCj4gICNkZWZpbmUgRFdDM19ERUZBVUxUX0FVVE9T
VVNQRU5EX0RFTEFZCTUwMDAgLyogbXMgKi8NCj4gIA0KPiArLyoqDQo+ICsgKiBkd2MzX2dldF9m
b3JjZWRfcm9sZSAtIFJvbGUgZm9yY2VkIGJ5IHRoZSBoYXJkd2FyZSBhbmQgS2NvbmZpZw0KPiAr
ICogQGR3YzogcG9pbnRlciB0byBvdXIgY29udGV4dCBzdHJ1Y3R1cmUNCj4gKyAqDQo+ICsgKiBS
ZXR1cm46IHRoZSBmb3JjZWQgcm9sZSwgb3IgVVNCX0RSX01PREVfT1RHIGlmIHRoZSByb2xlIGlz
IG5vdCBmb3JjZWQuDQo+ICsgKi8NCj4gK3N0YXRpYyBlbnVtIHVzYl9kcl9tb2RlIGR3YzNfZ2V0
X2ZvcmNlZF9yb2xlKHN0cnVjdCBkd2MzICpkd2MpDQo+ICt7DQo+ICsJdW5zaWduZWQgaW50IGh3
X21vZGUgPSBEV0MzX0dIV1BBUkFNUzBfTU9ERShkd2MtPmh3cGFyYW1zLmh3cGFyYW1zMCk7DQo+
ICsNCj4gKwlzd2l0Y2ggKGh3X21vZGUpIHsNCj4gKwljYXNlIERXQzNfR0hXUEFSQU1TMF9NT0RF
X0dBREdFVDoNCj4gKwkJcmV0dXJuIFVTQl9EUl9NT0RFX1BFUklQSEVSQUw7DQo+ICsJY2FzZSBE
V0MzX0dIV1BBUkFNUzBfTU9ERV9IT1NUOg0KPiArCQlyZXR1cm4gVVNCX0RSX01PREVfSE9TVDsN
Cj4gKwlkZWZhdWx0Og0KPiArCQlpZiAoSVNfRU5BQkxFRChDT05GSUdfVVNCX0RXQzNfSE9TVCkp
DQo+ICsJCQlyZXR1cm4gVVNCX0RSX01PREVfSE9TVDsNCj4gKwkJZWxzZSBpZiAoSVNfRU5BQkxF
RChDT05GSUdfVVNCX0RXQzNfR0FER0VUKSkNCj4gKwkJCXJldHVybiBVU0JfRFJfTU9ERV9QRVJJ
UEhFUkFMOw0KPiArDQo+ICsJCXJldHVybiBVU0JfRFJfTU9ERV9PVEc7DQo+ICsJfQ0KPiArfQ0K
PiArDQo+ICAvKioNCj4gICAqIGR3YzNfZ2V0X2RyX21vZGUgLSBWYWxpZGF0ZXMgYW5kIHNldHMg
ZHJfbW9kZQ0KPiAgICogQGR3YzogcG9pbnRlciB0byBvdXIgY29udGV4dCBzdHJ1Y3R1cmUNCj4g
QEAgLTU5LDMxICs4NCwyMyBAQCBzdGF0aWMgaW50IGR3YzNfZ2V0X2RyX21vZGUoc3RydWN0IGR3
YzMgKmR3YykNCj4gIAlpZiAoZHdjLT5kcl9tb2RlID09IFVTQl9EUl9NT0RFX1VOS05PV04pDQo+
ICAJCWR3Yy0+ZHJfbW9kZSA9IFVTQl9EUl9NT0RFX09URzsNCj4gIA0KPiAtCW1vZGUgPSBkd2Mt
PmRyX21vZGU7DQo+ICAJaHdfbW9kZSA9IERXQzNfR0hXUEFSQU1TMF9NT0RFKGR3Yy0+aHdwYXJh
bXMuaHdwYXJhbXMwKTsNCj4gIA0KPiAtCXN3aXRjaCAoaHdfbW9kZSkgew0KPiAtCWNhc2UgRFdD
M19HSFdQQVJBTVMwX01PREVfR0FER0VUOg0KPiAtCQlpZiAoSVNfRU5BQkxFRChDT05GSUdfVVNC
X0RXQzNfSE9TVCkpIHsNCj4gLQkJCWRldl9lcnIoZGV2LA0KPiAtCQkJCSJDb250cm9sbGVyIGRv
ZXMgbm90IHN1cHBvcnQgaG9zdCBtb2RlLlxuIik7DQo+IC0JCQlyZXR1cm4gLUVJTlZBTDsNCj4g
LQkJfQ0KPiAtCQltb2RlID0gVVNCX0RSX01PREVfUEVSSVBIRVJBTDsNCj4gLQkJYnJlYWs7DQo+
IC0JY2FzZSBEV0MzX0dIV1BBUkFNUzBfTU9ERV9IT1NUOg0KPiAtCQlpZiAoSVNfRU5BQkxFRChD
T05GSUdfVVNCX0RXQzNfR0FER0VUKSkgew0KPiAtCQkJZGV2X2VycihkZXYsDQo+IC0JCQkJIkNv
bnRyb2xsZXIgZG9lcyBub3Qgc3VwcG9ydCBkZXZpY2UgbW9kZS5cbiIpOw0KPiAtCQkJcmV0dXJu
IC1FSU5WQUw7DQo+IC0JCX0NCj4gLQkJbW9kZSA9IFVTQl9EUl9NT0RFX0hPU1Q7DQo+IC0JCWJy
ZWFrOw0KPiAtCWRlZmF1bHQ6DQo+IC0JCWlmIChJU19FTkFCTEVEKENPTkZJR19VU0JfRFdDM19I
T1NUKSkNCj4gLQkJCW1vZGUgPSBVU0JfRFJfTU9ERV9IT1NUOw0KPiAtCQllbHNlIGlmIChJU19F
TkFCTEVEKENPTkZJR19VU0JfRFdDM19HQURHRVQpKQ0KPiAtCQkJbW9kZSA9IFVTQl9EUl9NT0RF
X1BFUklQSEVSQUw7DQo+ICsJaWYgKGh3X21vZGUgPT0gRFdDM19HSFdQQVJBTVMwX01PREVfR0FE
R0VUICYmDQo+ICsJICAgIElTX0VOQUJMRUQoQ09ORklHX1VTQl9EV0MzX0hPU1QpKSB7DQo+ICsJ
CWRldl9lcnIoZGV2LCAiQ29udHJvbGxlciBkb2VzIG5vdCBzdXBwb3J0IGhvc3QgbW9kZS5cbiIp
Ow0KPiArCQlyZXR1cm4gLUVJTlZBTDsNCj4gKwl9DQo+ICsNCj4gKwlpZiAoaHdfbW9kZSA9PSBE
V0MzX0dIV1BBUkFNUzBfTU9ERV9IT1NUICYmDQo+ICsJICAgIElTX0VOQUJMRUQoQ09ORklHX1VT
Ql9EV0MzX0dBREdFVCkpIHsNCj4gKwkJZGV2X2VycihkZXYsICJDb250cm9sbGVyIGRvZXMgbm90
IHN1cHBvcnQgZGV2aWNlIG1vZGUuXG4iKTsNCj4gKwkJcmV0dXJuIC1FSU5WQUw7DQo+ICsJfQ0K
PiArDQo+ICsJbW9kZSA9IGR3YzNfZ2V0X2ZvcmNlZF9yb2xlKGR3Yyk7DQo+ICsJaWYgKG1vZGUg
PT0gVVNCX0RSX01PREVfT1RHKSB7DQo+ICsJCW1vZGUgPSBkd2MtPmRyX21vZGU7DQo+ICANCj4g
IAkJLyoNCj4gIAkJICogRFdDX3VzYjMxIGFuZCBEV0NfdXNiMyB2My4zMGEgYW5kIGhpZ2hlciBk
byBub3Qgc3VwcG9ydCBPVEcNCj4gQEAgLTIwMDMsNiArMjAyMCwxNSBAQCBzdGF0aWMgdm9pZCBk
d2MzX2NoZWNrX3BhcmFtcyhzdHJ1Y3QgZHdjMyAqZHdjKQ0KPiAgCX0NCj4gIH0NCj4gIA0KPiAr
c3RhdGljIGJvb2wgZHdjM19yb2xlX2lzX2ZpeGVkKHN0cnVjdCBkd2MzICpkd2MpDQo+ICt7DQo+
ICsJaWYgKGR3Yy0+ZHJfbW9kZSA9PSBVU0JfRFJfTU9ERV9IT1NUIHx8DQo+ICsJICAgIGR3Yy0+
ZHJfbW9kZSA9PSBVU0JfRFJfTU9ERV9QRVJJUEhFUkFMKQ0KPiArCQlyZXR1cm4gdHJ1ZTsNCj4g
Kw0KPiArCXJldHVybiBkd2MzX2dldF9mb3JjZWRfcm9sZShkd2MpICE9IFVTQl9EUl9NT0RFX09U
RzsNCj4gK30NCj4gKw0KPiAgc3RhdGljIHN0cnVjdCBleHRjb25fZGV2ICpkd2MzX2dldF9leHRj
b24oc3RydWN0IGR3YzMgKmR3YykNCj4gIHsNCj4gIAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSBkd2Mt
PmRldjsNCj4gQEAgLTIwMzIsNiArMjA1OCwxMCBAQCBzdGF0aWMgc3RydWN0IGV4dGNvbl9kZXYg
KmR3YzNfZ2V0X2V4dGNvbihzdHJ1Y3QgZHdjMyAqZHdjKQ0KPiAgCSAgICBkZXZpY2VfcHJvcGVy
dHlfcmVhZF9ib29sKGRldiwgInVzYi1yb2xlLXN3aXRjaCIpKQ0KPiAgCQlyZXR1cm4gTlVMTDsN
Cj4gIA0KPiArCS8qIEFuIGV4dGNvbiBpcyBvbmx5IHVzZWQgZm9yIHJvbGUgc3dpdGNoaW5nIGlu
IE9URyBtb2RlICovDQo+ICsJaWYgKGR3YzNfcm9sZV9pc19maXhlZChkd2MpKQ0KPiArCQlyZXR1
cm4gTlVMTDsNCj4gKw0KPiAgCS8qDQo+ICAJICogVHJ5IHRvIGdldCBhbiBleHRjb24gZGV2aWNl
IGZyb20gdGhlIFVTQiBQSFkgY29udHJvbGxlcidzICJwb3J0Ig0KPiAgCSAqIG5vZGUuIENoZWNr
IGlmIGl0IGhhcyB0aGUgInBvcnQiIG5vZGUgZmlyc3QsIHRvIGF2b2lkIHByaW50aW5nIHRoZQ0K
PiANCj4gYmFzZS1jb21taXQ6IDNhOGVhODlmMDE4OTcxZDhiNTk1ZWJmNjEwMjI4NzFkOTkxYTAy
OTkNCj4gLS0gDQo+IDIuNDMuMA0KPiANCg0KQWNrZWQtYnk6IFRoaW5oIE5ndXllbiA8VGhpbmgu
Tmd1eWVuQHN5bm9wc3lzLmNvbT4NCg0KVGhhbmtzLA0KVGhpbmg=
