Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=148.163.156.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797644591;
	b=GmlCnQ+JiLS15waREN/9Egn/3ZdIGQsH9ccsq4NktuONbq1JHnTvQIO69iSq6yrW8zN4
	 4evhaBGGeFHx0s6HHAdRWI5cGFDAJc42BTROriz9wr/+6CifdOew1+rTpRnFq/BgxhwYC
	 DRKxfMv6ND3ZQVIjSByURubWzo0B6yh66ed0tqf1CFoZUOOAlPaltrR7Gm6ABThUWTMkE
	 rBc0BcrRs6/J1uoofXdiFD/EGD+O7Zyvs8Berl3XZVCftPjKsz7azeAec97qOytts8TAn
	 D6EX5mox22w5yVkpdStrXe7Js0+OrPqetNYH/2U8Ni2ECIisXxRcfZc2OT337w/NfyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644591;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sOo39my539ptthGyWx0iUQHbHiFYJUEKBYCzZb2PWWo=;
	b=jOXLuSgyirFtzyhkSPHOfTfFj7H/+85y6zy1MTC9IhZhQGLLkgRoX7v0HDFoFqoroqAN
	 IQPH2ZV3SOu0zlJFZ7AHEy/npbE9/BxMjRikbyS+wr2p7k66L4n3bMjpPxMVGtOAqXETI
	 sfIaQzwf6abpxJOfTZy0zBi40XBiCTSuLEU+/JVZv7yRnbMKZMTxnSbm65Rm8VQt+ta0f
	 wx9bFA8LPaYYoLnC5lla+Ptco/4YptK/sSrjzHapX3cLyTuhx3S1AYllLxEOaJihU429/
	 OF5H0cxBVcvu6nOPYq4/+0Dhwnv1Nn0/IoM2OUXJK+0ZAP3OEzTaZech0Acy9W4kHJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=aMnLO1X1;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=YDEnlVTc;
	dkim=fail reason="signature verification failed" header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=qPPuY0B5;
	arc=fail smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A7D606A32D;
	Sat, 19 Dec 2026 01:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A7D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=aMnLO1X1;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=YDEnlVTc;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=qPPuY0B5
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINTDkw130168;
	Fri, 18 Dec 2026 17:43:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	pfptdkimsnps; bh=sOo39my539ptthGyWx0iUQHbHiFYJUEKBYCzZb2PWWo=; b=
	aMnLO1X158ju0wTpE7evkx0eBdL5VuStCWVYdjMKhWWWBR6l4vpOdtFzs1AgtMSo
	xrgbtI6fkcYMTxe4grnaRAn1DyLwzaXF5o3vh0ioyKbYiXOAMoyeqBnUEdFrmj0W
	2Lbtm1UdE44vIdDGYAZIracHn8EavSKDvpsoNaePQs15Jj1Ia+CHH5FVRpvhENpT
	mmOnJVt942E+ZfUU6seO0D2K25WDiS9ic9/CyY0CnKvucDI/enwbs+9Toc/6eJpR
	GG4qiqWvKi0JwvtQ1DfPvGep1/e2AyXz216p8KAFDCcKVljDlbq6n1jof79co3ii
	C2TQmhJ4pyeCE9D/mqgZbw==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jmsbby6h5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 17:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797644585; bh=sOo39my539ptthGyWx0iUQHbHiFYJUEKBYCzZb2PWWo=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=YDEnlVTcpiO03hxwE20JzOyGp3/LnssDTsgOqW2jyM1GDhnjR4V1W9mmmx7ZvGX5j
	 Ow+qtlUN9gNUhsuZwwm2Au3CKY77/gGSZwjpdluOzQzdLAdI0e5CNbHvnKhdND3MFm
	 NDg72usec8sRjBr4OnLEcOOvhVYdZTEdYgz0JdRsx2GkAc50jfcPohwyF+AUDi2KH8
	 X4xGMV+BkB/wpEWAgGlyUQfEnDGm9So060TvsD3i7Wx2eFh7j7rmU25Hl+0ziNqohI
	 +4pbooL/8BU+NgUoMiej+RtJXSMZBq21N8DA8qksLGv15MeJSSXOgr1quyp7pldYan
	 +LIG0OPYQb9Lg==
Received: from mailhost.synopsys.com (sv1-mailhost1.synopsys.com [10.205.2.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id DD9B240593;
	Sat, 19 Dec 2026 01:43:05 +0000 (UTC)
Received: from o365relay-in.synopsys.com (sv2-o365relay5.synopsys.com [10.202.1.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "o365relay-in.synopsys.com", Issuer "Sectigo Public Server Authentication CA OV R36" (not verified))
	by mailhost.synopsys.com (Postfix) with ESMTPS id AF033A09B2;
	Sat, 19 Dec 2026 01:43:05 +0000 (UTC)
Authentication-Results: o365relay-in.synopsys.com; dmarc=pass (p=reject dis=none) header.from=synopsys.com
Authentication-Results: o365relay-in.synopsys.com; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: o365relay-in.synopsys.com;
	dkim=pass (1024-bit key; unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=selector1 header.b=qPPuY0B5;
	dkim-atps=neutral
Received: from BN1PR07CU003.outbound.protection.outlook.com (mail-bn1pr07cu00301.outbound.protection.outlook.com [40.93.12.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (2048 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by o365relay-in.synopsys.com (Postfix) with ESMTPS id 454BE220449;
	Sat, 19 Dec 2026 01:43:05 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BxoVFPAePPTfeMQThtaMRNaSQzm2GoSDG5CqfapaTlleBSgp5AG8GovFe5f6wPpQSFxD9R3J3zTkPc/sdyeABGLGzu+KiysEYxw8aIIWHRjQlZDiz4ZEqfHlUBV9lcFElNrQ/x52+GkdClS71WQ9jFaxucWz8mh55mIlrYPop/mLdVUCBDRVsUp+o3FrRHJTfWv8M59drDWITp0jvtD947G4SCvR21KBPBd2GbSNBC+ENoCF89MMJsSYyoLAU9ghm9MoNY7lA6dipiJUQz+pkIe1wtQpxgDZf302wAnDdWEK2+W9aV/lMkY5xjK1NraTL1WXLj9qTkYtMLL9OxmAxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sOo39my539ptthGyWx0iUQHbHiFYJUEKBYCzZb2PWWo=;
 b=NRxVGeb/427CeNFacs0IZuVjQ6JFc/KHnuofBOVc4nUid/+y5YNqi+iTg0fdyRJLzCmB0wufWv5IKU7TdipXC1Wy/bQAL+n4kFp/mr8HFPD+5fumcKbUayoC3EZzveddQd7K0pwmpjNPM+OhUy9VfXeXpUCm1TTGcv5AaD8qpD6UinIrEtQm3TT+PI02Hv1vC/5fKGzW63cOZ+6YFGt9NgmjNG7yIs/9H6DTJL4P6CCTvAQzkOWYASbwhqhhgGkmr1+BJo414RgC6arrP+dBbqc0I7yzlDyb5hvt1uTo4UZZZayTOpbmZdV6R6wKIrvWxpDeESs62bPSMrHuaCAXwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=synopsys.com; dmarc=pass action=none header.from=synopsys.com;
 dkim=pass header.d=synopsys.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sOo39my539ptthGyWx0iUQHbHiFYJUEKBYCzZb2PWWo=;
 b=qPPuY0B5/pDj2FG1+VuEAyCK9KZKl6wtnYCPnVNzV0MBeggKQCTEgEeYhd+uDqSjevpmd/UxqQ7LcWZI9bQtQd4h+xIQZNO8KuuqdXTu3kz8txwfnCvu7BU/nnlOtKIoOPJJDzEP9cMBoVL20NawpkgXN2RU65Qax8BqCeK/s64=
Received: from DS7PR12MB9525.namprd12.prod.outlook.com (2603:10b6:8:251::12)
 by PH8PR12MB6771.namprd12.prod.outlook.com (2603:10b6:510:1c6::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Sat, 19 Dec
 2026 01:42:59 +0000
Received: from DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4]) by DS7PR12MB9525.namprd12.prod.outlook.com
 ([fe80::4125:6ab7:5608:96c4%4]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 01:42:59 +0000
X-SNPS-Relay: synopsys.com
From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
To: Imre Kaloz <kaloz@kernel.org>
CC: Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
        "linux-mips@vger.kernel.org" <linux-mips@vger.kernel.org>,
        "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] usb: dwc3: dwc3-octeon: fix port power GPIO output select
 field
Thread-Topic: [PATCH] usb: dwc3: dwc3-octeon: fix port power GPIO output
 select field
Thread-Index: AQHdi79az3Wj9YAMtUeq1oDvG5IH6bdjnQ0A
Date: Sat, 19 Dec 2026 01:42:59 +0000
Message-ID: <ayXb81hEYpALyZbo@vbox>
References: <20261214113611.15066-1-kaloz@kernel.org>
In-Reply-To: <20261214113611.15066-1-kaloz@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=synopsys.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR12MB9525:EE_|PH8PR12MB6771:EE_
x-ms-office365-filtering-correlation-id: d6a562a6-3e38-477e-3b5d-08df5d7169ba
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|11063799006|56012099006|6133799003|3023799007|38070700021|22082099003|18002099003|261022075727099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 BEx2hAW63AY7N2bpj7garzv4DGIeQWvxvuZTR9FgtWtsZkkORepbmH2KTWsXROerdzf+BLWVskbNDD2vSjOMiQtn+Xa559drpnun733POW3BV9QyOeJ2lrFzXGD4aqIBvGJzQRnEtUaep6YS0/dUWYmzxOW1rWTpB6e8oTxOP+ueF9WAbnrfvzR1LnyGkcsZ6vckjrtXpPXIOvQUmrejfk5sCRyZyxJwAnxxRA9devmBA46Wx8J61Me/6WmUkxdI1H7Djmy14z2j26GbS3whH4TnXAXeTEfGkKlCtyB49RH++Wx+7FY+Dyypk/EW8dlwOquDIeRxEeWb4bgE01eqdOQvID1ULuT8LmM9sp+FEicjjuqFKRDMc41VCwSeN2qACRd6/5X7Yz3PVXKX72/M8NHlDyPlYgl9t5nkZsYSaLUvNGUvnl+U/hzmTuU1EvyItnZOid8bmSXwG8oiLWAueNZeNDZvhePcyhGQrspCbX3VJkrNvsWEtkEbNHWX/dZ9g09eSuYRePyNDMTSQlTq2jWjXOkka8qvLozpUd4ko9OjX7Xsaje5RLf7AmGYu4cRIX4qLUm8xvLmuBEQHvoX2XC8xyO8aSc6gdkNxS8Aj7qMHp/3VUMDpkPqkIc2Prb+qAJNviw9cva6l153nmFVoA/yLi6UpQvuhu5LWFh3Un1sJccU8nWBtHYvxwq2iX2qEi/eRT3PDJN00nPW1iJBkGrJKAi+8BIBSlJPMZR6xjk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR12MB9525.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(56012099006)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(261022075727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TDNDYlJWQ0lMUnJxYmI5eGtrTE5hNDRCT2ptamRXR01zTWRWdlhOc1VvbTJ3?=
 =?utf-8?B?VDZHTlVnOUpGanl0QVVoMTFJdU9SaGM2dTRXWStnK0FTODYzSmVZNnpBYVlQ?=
 =?utf-8?B?RHNjbmpIZVRkTE1DY25Nc1BIMWNtR3RZT2NnVUhQUElYVzRmVFBSYzg5Y2tK?=
 =?utf-8?B?aVg2RWtRbGZyN204bThpcU1BYncvVWJEVm5MUE92V0tiKzE4dFV3dWJvVmw4?=
 =?utf-8?B?eXJXUTd5QUtGQ2dQbjNIekFjTWs0MmhTODhJOGJCdGpKOUQvakd0V003ekJz?=
 =?utf-8?B?N3Nxdk5uWVA0YlZ0bEVMdE1qNlMvZzYwdEtIQWNJNjNUbnhSUDlrMGlYYmFR?=
 =?utf-8?B?ckJYdTIrcjBBMHJqdUM1bURHanp0Z29FMllvK0UzNlhES2Jab3hXZlNDTjBD?=
 =?utf-8?B?ZDRxRkh6Qk5Ka0hnc2svb0h2VjFXS1lMdFFEV1VqdkJuTTgxbFpRS3YyTEZj?=
 =?utf-8?B?SnF5aEJ0RmNpT3Y3TUViQVg3MWVpUW1KcW1XdkxUUVd2anIxeXp3MTQwdm84?=
 =?utf-8?B?NFIvTFR6OG1VMGhwenFEVEZRM3hLNTVQRm9uSnFkTzBMb2NkMFp2N2hzYmtF?=
 =?utf-8?B?YlNWekZVRVlVcTMyOStkVEZHcjJaNVJLZ3UvcHo3eTJtWGh6UkhvY0tJdTFi?=
 =?utf-8?B?WGw5QXlwRko1NWJKOGl5NWZZZzhZOURSMDBTRTQ4Vkh0N2JRSTFTUEtsRGFq?=
 =?utf-8?B?QUhudWNiNEtkaTBMRHRCRHZLandBaUxwbmloTXhKM2ZSQ0NZbVBvL1NteCtq?=
 =?utf-8?B?ZU16VUYvWlQ0aktQbGc3VUtYWEpPTWIzbUQ1d0ZubmV2ZVFCeUJLU1FzRElx?=
 =?utf-8?B?em41cGJEOUcyYk8vaEZ6bUc3aVo3ckJDSFZzUlBCVU9MaklxMGhwUFBrZmdO?=
 =?utf-8?B?Q0taMldOMXFEeVV2dXlUa1YwRTdjd0xzZWRuT0lzSFpCM0JyKzVKbW1qcFhu?=
 =?utf-8?B?c3NFeWdrSU9mSW1jQ09UNHVHaGJqZDhZQVVDL1R0Z21TdnpVSnRTQjJkek9T?=
 =?utf-8?B?dSsycDdWWGJtS0dkeUcrNDM3cFhoRWdmdHREdHoraVM5bzl5MUlaWXZyQzFo?=
 =?utf-8?B?Z0dNZWxkd3oxN05JTTdRNUY5cW0wYmhiRjF0dkllV0Z2OWx6b21pQnJSVWRz?=
 =?utf-8?B?OTRUamlJdUxMU0VCSVhYNVdjUEg4WFgrWklST01Cb2tJUUdiS0VzdEU5V3V4?=
 =?utf-8?B?aXJGVlVYMDl3U3lDQmxYMk9BZm9nMEF0MmFWMkhpNHl5RXR4elB5dFBGcmV1?=
 =?utf-8?B?eVlINlYyT2JIT054NHFzNVkrOEZ4M1E5bHNpTERUNWtpL2piM3RSWlFaUkNn?=
 =?utf-8?B?UThUeVR0bUZlbExjM1FrakxWVVRrNHBNSy9lRWFNL3FVOEpmMjNYQ3N6bDZS?=
 =?utf-8?B?NEdCRmVSQitIQ3B5a0FvaTRKcjd1UHZVVDBxTFJKb1BHRWM3ZXlLekFsQzRD?=
 =?utf-8?B?NDRFbTBhblJuaElFbnZKekZHV3QzSXdGY29GZG5hUTVia1dDTjRIWWxUZmQ4?=
 =?utf-8?B?a2hXWkNrZnRxYk9aQzdPa1hCWG5jMGdrWXpibS91eFZzQVNneDFLWGVlb2JW?=
 =?utf-8?B?YXhkYng1RkVMay9ENFc2MHZHNFJabU41NVlES3BLRWRJb28xUDNoOFFRTXVq?=
 =?utf-8?B?cysxTWYrNWJ3eTBodzFZNWdqVVh3TGR2VkdFWCtvUnQ4VklYdVgraklqY3F4?=
 =?utf-8?B?Nm5pc1R0L3JzM3QzNkNoeXdRci9ROGhqcG1lK3BhSU8yK0RCNGhMOFRzMEla?=
 =?utf-8?B?OUlsMm1Hdit3VHEySGdrQ2dFZ3FENkNWU3Q3dzZITTNHa0ZpMGQrVzBnbFpu?=
 =?utf-8?B?aGxnTk1tTlZ3NzNBbk9ZR2d1cXY4cmdvejE5UUIzSmVDSUZVN2E0NE8rYmxw?=
 =?utf-8?B?aWVxOW5IakI1SGVUL2wxclRSN1hwVDE3QXBoSUpLL0lUY0gwRXRuVXRXcDRq?=
 =?utf-8?B?OHZzUFBIc1l5RStyTS9KR3BKbVd4R2ZiT1dvcks3RTh5ZmVVeTAyR1AzREYy?=
 =?utf-8?B?TnZpT0VYUVhjN3ZkbnM5MXhwRkJUR3pJeitsQkdLMjF6OFRzbTRtTFR0RFVy?=
 =?utf-8?B?dWF2TUVKenF6b1VrODVVczVsQjRVTkxielVYWjVwa05KWlFWNk5PUWljdFVh?=
 =?utf-8?B?dTVoWVVzL01NbFJ4aHo5ZXcyaW5JSGYrQSszcEFNRG9xMWg5bmJoYk9BT0FP?=
 =?utf-8?B?ZjJqcEVGd2VUNDZ0aHJsWXUzTUdjVHdmbXdLTnpNa0xoazR1U1VpbWdQSlEz?=
 =?utf-8?B?cG5hTW80dWZRQVpaaThRbTU0cTQvT2pRL3NXZGUvWXFHeGhBM1lNeGlPZ0pF?=
 =?utf-8?B?c0pzS05xSkp5bXBELzJsektsQi9pQ0VjWGsrRzlYb3lpMjJtd3NkUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <3324A920B27B8B4DBCC8EA31304C66D8@namprd12.prod.outlook.com>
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
	CbAClPMFkRq0RwnqjwN/LEuUFPGzJi7eCj3H8hWmAUfZm1sIqPj+hNiKZvEuHvhZVMPI9l57GCx8BPMJ/sKxzWYoZL2G/CiOT6AYSHdDyuk7GmrAtwujjrk3pfisZu4UA5hCYKT9bXSOO4T5YDHCjjd6bIFdestS8rn3NWyYg98+YZQW0Iqr/OjUy0v3J+Nh6sJHLTinqxQNBhuREjxfRw8ZW1etmmXNdj591Gx/5WyzixNkW34SmHqCs+8EIVAjbb7dTQsgOtTVQVex1L613MSbOeLZJOjeEDYTPWBcek4d8FydaeOYsLo0/9u+HmqTGLcaQBIti01kbx7TKkzfUA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	MxZRDuHD4AFtMxCoGtCNdDO5OP8m6lduF97ajcF2e6lpiB8DMmZIzaLMAVjA6uMkL3M0vRdmH3EwXZNkgIcjleAMe1U0UY5EWgWzjH1LnPT2owHzAaucSLvvCscBJbLwOCdkTwtJagFQ0bKAvCtxOXfqWeQ08sRs69Uy2B8lHxHwmgv0ICO7Y59BjkRkIBjvRihFsKonLL5G4VCthuW1gVvDQeaunOFnqsI+2r7/3tVHUWRc0X5WuUnljSnJgjSyiR9+h4hRSU3uX19+Nof2AV0kz+OBXRJP7f3N2KpwsnaXby65nNuE4EGnKwGi/xAER/aTtJcqVAvAsNc/DNMhECYW07OOuQYW0jYN+iAbN1zTkEbnOlMm5zCLULY/4aKTooQ8uW5as2flcKyrVivYeQcdjvrSNBv6GX30D+vEnvhSNXQ2ZUfylPhwzCfKvmPjQpKl8MD+7zQpwUxtrdb+kSCuUEgdNseoFgRCU2Pe2oPL/GZabJLUwCmKbEOcZMolf8t3adqYqTRvUirI6VSrX/IMqt54PPxqy/t9xjSo9nt8FkdkI2ZiAtdPbUtp2+zoA6ANCmN6tI7t2SVBOz/9UTE8+dNtcaSDH94Ho2jKKGHsM0qlDeKp17DhMPYmw3TPHZoybI9KTJyTQM5ODl9Utw==
X-OriginatorOrg: synopsys.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR12MB9525.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6a562a6-3e38-477e-3b5d-08df5d7169ba
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 01:42:59.5756
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c33c9f88-1eb7-4099-9700-16013fd9e8aa
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +XYnnDD7oPziqpnmlbngZXHcbHTAOLKxQ+Zm9YKhVmkJvMdY82+CM7sEoHOrPiKOD9+p1e0Qt19tsB89fY7taA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6771
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX3CJRJMhDB6PV
 28GHimSz6NGpiIL+zzqBPesJzw7NKBVn1dcfgE6CHJG+0jNaOaFtSTd2Dd6mrs78lVAWd/QQh63
 ju1lOSjZabIVBvlFhfBc2yaIIoRvxVc=
X-Proofpoint-ORIG-GUID: l25R62_tcpVKLHn-5A_nxFuOt3DACi2C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXybOrEtli8SNA
 qVOzi8g5c2z8OAGKPqBNor7rZz9aZvUWsZrVzUFini0IADZtPlDE2hy94tpMnjqNXTFuKYb+BUT
 y3iZFUX6GPhwBBv3K1fJoFXyS8WwJeaFkf23xa8FtrMfXO1LZzIBSuVTYbsKCUSsxhETEqZYocO
 0eZI1/Ycoga+YWeInypQEJTsIxIjJNrZ8zvVtUylD0NmVXKSS2tykEs0Bl+L995SBPl88ht3Ab8
 psQOVq1vWU/2Ze/7zhxZzsPqHaTDwAxsjSiz/clFiesHDkLciP6p0Y4HLfLdFcAJIi8WhCmVLPB
 CJ7FF5t/Kzvn/LnUjNoINDoONK9smAYdVXcOuGRbJ6ul7QwT3M0PQ+xxSmqr+nzjCBvagLAKpR0
 OsqO0D5cPN4un4tAQ4yWhvGpJTAMu/6C9HZhql/oX5hYC4xOlmbh2CPxBRP+XnakMxxLTiuHSsD
 nUQiFFZzUDPTZzmGvuA==
X-Authority-Analysis: v=2.4 cv=JoVkP84C c=1 sm=1 tr=0 ts=6b25e12a cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22
 a=VwQbUJbxAAAA:8 a=Db-mpoOAccfGxLy0yvoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: l25R62_tcpVKLHn-5A_nxFuOt3DACi2C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 priorityscore=1501 impostorscore=0
 bulkscore=0 adultscore=0 spamscore=0 clxscore=1011 lowpriorityscore=0
 suspectscore=0 malwarescore=0 phishscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612190006

T24gTW9uLCBEZWMgMTQsIDIwMjYsIEltcmUgS2Fsb3ogd3JvdGU6DQo+IFRoZSBwb3J0IHBvd2Vy
IEdQSU8gaXMgcm91dGVkIHRvIHRoZSBVU0IgcG9ydCBwb3dlciBzaWduYWwgYnkNCj4gR1BJT19C
SVRfQ0ZHW09VVFBVVF9TRUxdLCBiaXRzIDIwOjE2LiBUaGUgY3ZteF9ncGlvX2JpdF9jZmd4IHVu
aW9uDQo+IHBsYWNlcyBvdXRwdXRfc2VsIGF0IGJpdHMgMjE6MTcsIHNvIHRoZSBkcml2ZXIgcHJv
Z3JhbXMgdGhlIHdyb25nDQo+IGZpZWxkLiBPbiBhIENONzB4eCBib2FyZCB0aGUgR1BJTyBzdGF5
cyBsb3csIFZCVVMgbmV2ZXIgdHVybnMgb24gYW5kDQo+IG5vIGRldmljZSBpcyBldmVyIGRldGVj
dGVkIG9uIHRoZSBwb3J0Lg0KPiANCg0KSWYgT1VUUFVUX1NFTCBpcyBhdCAyMDoxNiwgdGhlbiBh
IGxvd2VyIGZpZWxkIGluIHRoYXQgdW5pb24gbXVzdCBiZQ0Kd3JvbmcgdG9vLiBXaGF0J3MgdGhl
IGFjdHVhbCByZWdpc3RlciBsYXlvdXQ/DQoNClNob3VsZG4ndCB3ZSBiZSBmaXhpbmcgdGhlIGN2
bXgtZ3Bpby1kZWZzLmggdGhlbj8NCg0KPiBQcm9ncmFtIHRoZSBmaWVsZCB0aHJvdWdoIGFuIGV4
cGxpY2l0IG1hc2sgaW5zdGVhZC4NCj4gDQo+IEZpeGVzOiA5M2U1MDJiM2MyZDQgKCJNSVBTOiBP
Q1RFT046IFBsYXRmb3JtIHN1cHBvcnQgZm9yIE9DVEVPTiBJSUkgVVNCIGNvbnRyb2xsZXIiKQ0K
PiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBTaWduZWQtb2ZmLWJ5OiBJbXJlIEthbG96
IDxrYWxvekBrZXJuZWwub3JnPg0KPiAtLS0NCj4gIGRyaXZlcnMvdXNiL2R3YzMvZHdjMy1vY3Rl
b24uYyB8IDM3ICsrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0NCj4gIDEgZmlsZSBj
aGFuZ2VkLCAyNCBpbnNlcnRpb25zKCspLCAxMyBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL3VzYi9kd2MzL2R3YzMtb2N0ZW9uLmMgYi9kcml2ZXJzL3VzYi9kd2MzL2R3
YzMtb2N0ZW9uLmMNCj4gaW5kZXggMGMyMjE0MjlmOTRlLi42ZDVhYTBjMzg4MTggMTAwNjQ0DQo+
IC0tLSBhL2RyaXZlcnMvdXNiL2R3YzMvZHdjMy1vY3Rlb24uYw0KPiArKysgYi9kcml2ZXJzL3Vz
Yi9kd2MzL2R3YzMtb2N0ZW9uLmMNCj4gQEAgLTE4Nyw2ICsxODcsMTQgQEANCj4gICNkZWZpbmUg
VVNCRFJEX1VDVExfRUNDCQkJCTB4ZjANCj4gICNkZWZpbmUgVVNCRFJEX1VDVExfU1BBUkUxCQkJ
MHhmOA0KPiAgDQo+ICsvKg0KPiArICogR1BJTyBCaXQgQ29uZmlndXJhdGlvbiBSZWdpc3RlcnMN
Cj4gKyAqLw0KPiArLyogT3V0cHV0IHNlbGVjdCAqLw0KPiArIyBkZWZpbmUgR1BJT19CSVRfQ0ZH
X09VVFBVVF9TRUwJCUdFTk1BU0tfVUxMKDIwLCAxNikNCj4gKy8qIE91dHB1dCBlbmFibGUgKi8N
Cj4gKyMgZGVmaW5lIEdQSU9fQklUX0NGR19UWF9PRQkJCUJJVF9VTEwoMCkNCj4gKw0KPiAgc3Ry
dWN0IGR3YzNfb2N0ZW9uIHsNCj4gIAlzdHJ1Y3QgZGV2aWNlICpkZXY7DQo+ICAJdm9pZCBfX2lv
bWVtICpiYXNlOw0KPiBAQCAtMjA4LDI1ICsyMTYsMjggQEAgc3RhdGljIGlubGluZSB2b2lkIGR3
YzNfb2N0ZW9uX3dyaXRlcSh2b2lkIF9faW9tZW0gKmJhc2UsIHVpbnQ2NF90IHZhbCkNCj4gIA0K
PiAgc3RhdGljIHZvaWQgZHdjM19vY3Rlb25fY29uZmlnX2dwaW8oaW50IGluZGV4LCBpbnQgZ3Bp
bykNCj4gIHsNCj4gLQl1bmlvbiBjdm14X2dwaW9fYml0X2NmZ3ggZ3Bpb19iaXQ7DQo+ICsJdTY0
IGdwaW9fYml0Ow0KPiAgDQo+ICAJaWYgKChPQ1RFT05fSVNfTU9ERUwoT0NURU9OX0NONzNYWCkg
fHwNCj4gIAkgICAgT0NURU9OX0lTX01PREVMKE9DVEVPTl9DTkY3NVhYKSkNCj4gIAkgICAgJiYg
Z3BpbyA8PSAzMSkgew0KPiAtCQlncGlvX2JpdC51NjQgPSBjdm14X3JlYWRfY3NyKENWTVhfR1BJ
T19CSVRfQ0ZHWChncGlvKSk7DQo+IC0JCWdwaW9fYml0LnMudHhfb2UgPSAxOw0KPiAtCQlncGlv
X2JpdC5zLm91dHB1dF9zZWwgPSAoaW5kZXggPT0gMCA/IDB4MTQgOiAweDE1KTsNCj4gLQkJY3Zt
eF93cml0ZV9jc3IoQ1ZNWF9HUElPX0JJVF9DRkdYKGdwaW8pLCBncGlvX2JpdC51NjQpOw0KPiAr
CQlncGlvX2JpdCA9IGN2bXhfcmVhZF9jc3IoQ1ZNWF9HUElPX0JJVF9DRkdYKGdwaW8pKTsNCj4g
KwkJZ3Bpb19iaXQgfD0gR1BJT19CSVRfQ0ZHX1RYX09FOw0KPiArCQlGSUVMRF9NT0RJRlkoR1BJ
T19CSVRfQ0ZHX09VVFBVVF9TRUwsICZncGlvX2JpdCwNCj4gKwkJCSAgICAgaW5kZXggPT0gMCA/
IDB4MTQgOiAweDE1KTsNCj4gKwkJY3ZteF93cml0ZV9jc3IoQ1ZNWF9HUElPX0JJVF9DRkdYKGdw
aW8pLCBncGlvX2JpdCk7DQoNCklzIHRoZSBvdXRwdXRfc2VsIGFsc28gMjA6MTYgaGVyZSBmb3Ig
dGhlc2UgcGxhdGZvcm1zPw0KDQo+ICAJfSBlbHNlIGlmIChncGlvIDw9IDE1KSB7DQo+IC0JCWdw
aW9fYml0LnU2NCA9IGN2bXhfcmVhZF9jc3IoQ1ZNWF9HUElPX0JJVF9DRkdYKGdwaW8pKTsNCj4g
LQkJZ3Bpb19iaXQucy50eF9vZSA9IDE7DQo+IC0JCWdwaW9fYml0LnMub3V0cHV0X3NlbCA9IChp
bmRleCA9PSAwID8gMHgxNCA6IDB4MTkpOw0KPiAtCQljdm14X3dyaXRlX2NzcihDVk1YX0dQSU9f
QklUX0NGR1goZ3BpbyksIGdwaW9fYml0LnU2NCk7DQo+ICsJCWdwaW9fYml0ID0gY3ZteF9yZWFk
X2NzcihDVk1YX0dQSU9fQklUX0NGR1goZ3BpbykpOw0KPiArCQlncGlvX2JpdCB8PSBHUElPX0JJ
VF9DRkdfVFhfT0U7DQo+ICsJCUZJRUxEX01PRElGWShHUElPX0JJVF9DRkdfT1VUUFVUX1NFTCwg
JmdwaW9fYml0LA0KPiArCQkJICAgICBpbmRleCA9PSAwID8gMHgxNCA6IDB4MTkpOw0KPiArCQlj
dm14X3dyaXRlX2NzcihDVk1YX0dQSU9fQklUX0NGR1goZ3BpbyksIGdwaW9fYml0KTsNCg0KSXMg
dGhpcyB0aGUgcGF0aCB5b3VyIHBsYXRmb3JtIHVzZXM/DQoNCj4gIAl9IGVsc2Ugew0KPiAtCQln
cGlvX2JpdC51NjQgPSBjdm14X3JlYWRfY3NyKENWTVhfR1BJT19YQklUX0NGR1goZ3BpbykpOw0K
PiAtCQlncGlvX2JpdC5zLnR4X29lID0gMTsNCj4gLQkJZ3Bpb19iaXQucy5vdXRwdXRfc2VsID0g
KGluZGV4ID09IDAgPyAweDE0IDogMHgxOSk7DQo+IC0JCWN2bXhfd3JpdGVfY3NyKENWTVhfR1BJ
T19YQklUX0NGR1goZ3BpbyksIGdwaW9fYml0LnU2NCk7DQo+ICsJCWdwaW9fYml0ID0gY3ZteF9y
ZWFkX2NzcihDVk1YX0dQSU9fWEJJVF9DRkdYKGdwaW8pKTsNCj4gKwkJZ3Bpb19iaXQgfD0gR1BJ
T19CSVRfQ0ZHX1RYX09FOw0KPiArCQlGSUVMRF9NT0RJRlkoR1BJT19CSVRfQ0ZHX09VVFBVVF9T
RUwsICZncGlvX2JpdCwNCj4gKwkJCSAgICAgaW5kZXggPT0gMCA/IDB4MTQgOiAweDE5KTsNCj4g
KwkJY3ZteF93cml0ZV9jc3IoQ1ZNWF9HUElPX1hCSVRfQ0ZHWChncGlvKSwgZ3Bpb19iaXQpOw0K
DQpBbHNvLCBkaWQgeW91IGNvbmZpcm0gdGhpcyBwYXRoIHRvbz8NCg0KPiAgCX0NCj4gIH0NCj4g
ICNlbHNlDQo+IA0KPiBiYXNlLWNvbW1pdDogMzFjOTEzMDFhYjFiMTAyODYxYmM3ZTdlZTQyMmQ4
OGZhMjQ2YjQ4Mw0KPiAtLSANCj4gMi40Ny4zDQo+IA0KDQpUaGFua3MsDQpUaGluaA==
