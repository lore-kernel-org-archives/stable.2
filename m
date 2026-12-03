Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315893;
	b=WrES2dVpxKLgy9xGRq1+9fY0trkGEgmxDuVs5WnkrsGz1rQNzjzgHNc5Ba3rwWDXPQ5g
	 brMGhYnA0DVPEC6LCMPPTtND4BSUErat0G9OSQ78ShOcFtiW3JeN4y/W6j0Kkx42kGsDW
	 +DMIckA+YDsrZTwq6gkt1yMyo9oFpr1r8z9dDxaFyQb3L343e5Xz7ijv58/0RAK4Vha5C
	 X3C8bngEMi1CIm1yAaHQQyWWsxn4+rtMf/j34DVFDH5uvkV246CJuw2gT0SNMUlZngvtZ
	 V9PxWhTymjXXFb3S+fA3CodzeKFeLrcTU7VicGN0AHNIHpjyCr+PQujtc59G7i6oNuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315893;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WVbIJNCL7ZU5dkMSbt3WPUZs/yFjBxio+oKrRqBWn0w=;
	b=jBqod4SHihVMvf256b8yWL65kDMmvpAAT9QZajbPMQyUx1yvpSIMSyAjlwg/eiYd0hlo
	 eOcktms2/fIhmTVtF/IXkAngfuXoKlPNLcseVsct/liGHgF4J5To+ouDv/TKw9CtVQrxp
	 Rk8Ak2+Cf7xM+Ik/tHdp+w2XVSoFBEyt8Ex4H9HWtRUoDAG2EnThTamZ1R9YARzmaEZbT
	 hXcbO6G2JaZS/kEro/8B35grzlGOFtFl45V2djJrvdnVeAHj97LqbYmUe3gBtAeo5Cl8M
	 3cKCQJ4+CNtfs5SLYvZh2aopEqU+7emFZ5Q7neo6Ra9fYSWeF/NLTIEHnhV64XtB7lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=kNr7rgne;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=YC1rAMSF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA7B606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA7B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=kNr7rgne;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=YC1rAMSF
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fn7QG4109604;
	Thu, 3 Dec 2026 11:37:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=WVbIJNCL7ZU5dkMSbt3WPUZs/yFjBxio+oKrRqBWn0w=; b=kNr7rgn
	e5jZWl2Ow3lpXqDJlT27v0/NPg7LQG6XsQDrTaMcYT3OVq4ads/gy27dtPQ1mDAg
	s8Zj8d/J9XmA4m8tZbdCXcu15sBhVlJiCQgofQgsMKQM49Hz0EEEF5ZotUQQ31np
	twMWdyxku6v8RtWwVhZR0edwHh8vpn5CzZW4vZIlbIbJU0TPZ1YYk8Xy79csyR/m
	+IhlkgqGZMTy9DUVv+JzrBT5nFSYZ9lmvDtMni4a5AYYSIuf+tvfIidRqYaV6m0u
	xjCi3HZ3ntFVjNkiijMrYQi2/8FIA9PJmr6shJ3BNoV84zy6H0I2oSxNTkzBWTeD
	IEFG96W8f/UZmMw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=WVbIJ
	NCL7ZU5dkMSbt3WPUZs/yFjBxio+oKrRqBWn0w=; b=YC1rAMSFpSpWvkb4HiDx5
	gC63MbuyNoZF3kvXVtXfFBnx8YthGB6rX6niDktggMmlshZ/b95IhWS2HnH/tXXs
	ToWSzSEdFHbslG6fMFBieiKR4qWxUNldmtFJfPrqsXp0SgsO9hlwfr4voVTyvQH+
	NkE3ny8YGTl1pQHqMbf107ef96uLqsKjybKPlYIlBs0b4mdZhvXzQ+puGTae48jA
	lOaoENxTZRNNndjKRGeyrVfCzsP+o1UC7e8+qHHWjSLVMjQV6WCOplasbhVBxvdH
	qeGnU2W6CsMn0wFZV2U7Z93/vQsnwnW2D0H4UFJfv5E24LL1AmEseoh2z59iWCRT
	w==
Received: from dm1pr04cu001.outbound.protection.outlook.com (mail-centralusazon11010038.outbound.protection.outlook.com [52.101.61.38])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jb4jd25t5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 11:37:35 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=usgCIBc1wyiSMuJg0+U0yks9zSicwp1mJJji5dO6O5Ji/rrSHAOjryYtDq9M7Roc5/e10umycstK9IU9l5uG1uTjue2zvXV8kthhwIQGUnEo2ubJ//BlKphnj0M+lc5oBhn5AQg7I5P/Ky0irRXdmDFsuiQaGszk/jDJ1oRJAxxOPvBJwUsWYZlA32krRJsTKTEHylUiuJ/d8Wg3s4CyWgFSJmpfwggCxvbi3meEg61qGPxZxV81OgKqjwiAN7B3+FwO4lqjYsbBScI5CcdvGKnD5fRLSn4FEgFBYHzCPRzragImYDLJ3WQ0w0AzgaOVCZDOP/fWqCGQBPIJ99llUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WVbIJNCL7ZU5dkMSbt3WPUZs/yFjBxio+oKrRqBWn0w=;
 b=dain1fLCaeHvfVG11QOPhzM5Qpdnei3g+irz70td2m5XGAd/FyIu3UdGU0lWL+kWG/WF6r72MyuGpsT6cK5eSPKIx85R7lxOZ+jARIjDR5ypGC6jC4s7YXgmOvOcs7x6/95sGBeLIHQnqNRO2mhq50GPm68H/8LrZ1bCUG3ntcbz1MYbspauVDXMsrNkaxDWrpI110gsA5c3/Nz52zwE2jyRl/hs9H63/tB+a2f2jeCo2E+DvEUej4NSKkEVS0Cdn6bWfAFYDnBEZ5tkF5F+mW0uyhgcwRDegyzT+O7n2wZamG7SFWyPKf1l8aOYGDQfsxR76VbZ7RbZMSYunU+9/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by MN2PR03MB4992.namprd03.prod.outlook.com (2603:10b6:208:1aa::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Thu, 3 Dec
 2026 16:37:30 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 16:37:30 +0000
Date: Thu, 3 Dec 2026 16:37:26 +0000
From: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Takahiro Kuwano <takahiro.kuwano@infineon.com>,
        Miquel Raynal <miquel.raynal@bootlin.com>,
        Richard Weinberger <richard@nod.at>,
        Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
        gregory.clement@bootlin.com, maxime.chevallier@bootlin.com,
        thomas.richard@bootlin.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] mtd: spi-nor: Ignore octal PP bits on < JESD216F
Message-ID: <axGaKdTMDqdsz3o5@nsa>
References: <20261203154644.144198-1-paul.cercueil@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203154644.144198-1-paul.cercueil@bootlin.com>
X-ClientProxiedBy: MA3P292CA0031.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::18) To SJ0PR03MB5469.namprd03.prod.outlook.com
 (2603:10b6:a03:28a::17)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|MN2PR03MB4992:EE_
X-MS-Office365-Filtering-Correlation-Id: 76702930-9ad2-4037-e27e-08df515bb973
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|7416014|56012099006|10067099003|261021121427099003|261022105027099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	qlYIxefZZqhTBq8FM+mK/McqGaw5RZh+mLwtPrXZLbsdongl6uwGK960B4q7XjsIETd1jgVUkmXix635v5LjtJjfGQg4Xx23MNUMYK0hNodHLhS6OEn1asU56LaDEwDTl2PH8IuVkvtgSjbgROqBlWJdSmFr6hwIg4Y8ILMhGFOGlRj3xsPK36Iof1Salaovnqri2V5CkHTTaCYf6x6IetvVupv1Zu3bSrZj9/J7n5Ke2fR6qaLEmDxY4Z7CFGMppdPRk+IdFMByC0AEI/yhVhDgXetCNCc+5guEjk3VENf0BYO4vn+7xOCjIHjJXpcBDiZPaNJpVfi13JNTrsO5FeC09iBNVlWqJTOODXP7+pFXx42ztYxkWT7xzsSGed3A39K6ykOrZdAb94J1aS35bGbaxqOm+qxpsw87jUPQR6gkej3WyeqByYN9pnb4JAqsK7G0TbAuPtszoF+Hh99Lp9bpQQhJXM6Db+Fy5QaWM+DDeTTGydVrHTNpHJofAqXSgtmuRwOIWHrnRA+C9eelDtGZ37PCGRG3btTI9o5WD9gpYXrjQ3j1P++7VwsSrYdBL6Y8ZV5QiMtbH+FMmxypVCfjcv7Hn4jrLouEaaBEsOzEUlL/LNc2UARlJ6Y1U/fJEEfVAE4BZTlm2R6S456bjeSGrS42/CAP459+nDOkjFU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(7416014)(56012099006)(10067099003)(261021121427099003)(261022105027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VHozRmM4eEJxR3dMZDk1UlpwRFExZ1lhMnpHdmRVb0daZUhvSlRGRHIrS3Ra?=
 =?utf-8?B?clI2UlQ0L1JQMHBwV3NXcTNUa0tsclRXYVBBdDVnRlFUSE5YUVc4WFNKUkRR?=
 =?utf-8?B?QjNSQ1B4anIvbjRGUHRrM1VqL1BJb05wNjVrZzdBWXF4OTFtK0VlWjRhQUUx?=
 =?utf-8?B?ZVYrc0dwd2Rsbk90ckZYSzl6bm0vWVBQNXUrd0NDaUxkaHQ0LzlXRHZCUzBn?=
 =?utf-8?B?ZXliR0JqT3RlcGppbXBMM2dkZjhqaVdNSFc2aFEwcEJBUDB4akVaak96YlFm?=
 =?utf-8?B?Sk1VRVNvWnBraVQzdk1QQW1kbHN2YW9iNnlnZklxdnNySjNuSEV3TTdzRlFt?=
 =?utf-8?B?bTdnMlViVjhRb1VJL2lIbFVneUJNc0VBNjNSamU1ckN4NEdJSVd1QTRIeEta?=
 =?utf-8?B?UExqdERMTjVtbmZmRG95QndnT0E5ZmpKYTNJK1NCYXRaakhyc2R5Q2lFMFYr?=
 =?utf-8?B?bzBXZFVYR2oxSzB2TjA3VmtsM24vMjArWUg1OVdWeVg3UCtKcG5hMm5GTllM?=
 =?utf-8?B?NGhLREs5WnhER0FjeDE1SnA2WFNPKzZlaU5BNis4MmhoS1ZIbU5xQUJYREtR?=
 =?utf-8?B?cmFVVDBET2VIRnJDWjNVQzVlV0FBYXVyQk5INVdWeGNPY0M4ckhhRnl4blpa?=
 =?utf-8?B?UHBKVVR5N1BoYW9PWWlyVmZtWkVDRlNhU3JSdlQ3NWFhWTNvN1p4Z2MzSU92?=
 =?utf-8?B?VEFMR1ArbUNsbHMwaERCSkw5ZU00TkJ4WXhGamFXTjZHanV5WFVJWHZoejY1?=
 =?utf-8?B?UXdtRUUwTndQTlBaRWIybDdwY0hxOVIveUxUUTJzZTRLMVoycm84WlhEN0Jo?=
 =?utf-8?B?ajlHdzlTK2FaeHJmWmJEeHdTa3Y2bnptM21VZTNTQkxFMkIrOGJxZlRRQUR2?=
 =?utf-8?B?dE5jN0hDMkNuVWV3bHdYUERpWkw5WmZ3K3ZnUkY4Yko4ejd6V0M2RWRVVlNm?=
 =?utf-8?B?Z1IzRmlHbTlaNW9yMDBoY0EzM1pFdThmMit2a2toejYrU1lrVEZ1TERteTNC?=
 =?utf-8?B?T1QwekEySGxZWWFxRDFla0FRdHYwZ2tOTjBtWnl5M0QwNVA4Qis3SGN2Rk55?=
 =?utf-8?B?c0U4TmVPQVkrK0ZjbFAvM1ZWZC9sYVdvQjFlZmRQSzJDSmRKY05CNlk3Nk53?=
 =?utf-8?B?cTVoK1c4N2hPKzMyT3hEUzd0OVpwMit2eVQyMWlUUzFTWHdQVitlOHYwdm1v?=
 =?utf-8?B?UFJ1N0hYK3lVZ0dVL21GUmhiQmNhMC9sSDhRYWRSdDZvNnZtUHd6NHppSUk1?=
 =?utf-8?B?dWdpVEtnQmRpYUtBYk5MYlNJZUxhTmxwbWJXZEg4Vmc2RjV5TTYrQmhBQk03?=
 =?utf-8?B?SGhNU052ZDJxNlhtaXRVRVdXaFhxR0s5dHU2U2Z5Qk9XVFd0QWo2MlpOSXIy?=
 =?utf-8?B?eTlMVDFuMG9IdTBoTW1vMWV6VUxZbGViYVp4OHJBTkIxNDNhWG1UL3BPMUdP?=
 =?utf-8?B?VEw5YlBBWTRPUmVkS3ZVbnNxT05uMkwvRXh3YnJlcEQwdEF1dG94cm5NQlNY?=
 =?utf-8?B?ZkNqdFB1MEVEMSt1Q2Z1eHB1c1prUWp4cTY0eUNHN1Q3VUQ3MWc3OG8yN0F4?=
 =?utf-8?B?V1kwQ3B3SGt1MEhDUytCZ0hZMVI2WTVqeXorNFk2WmE2QnZJczF5bW55T2Yr?=
 =?utf-8?B?cEpod1hrQWF5cFNQZU9JMnA1Y0pvaVNuZnYrT2RJbXltYkp2YittTlNkUGdV?=
 =?utf-8?B?dUtKdlJ0bGF4dk1tZzQ5Qk11VlpMd1RYc1ppWnY4RHhSSWJINmNwU1BkYXQx?=
 =?utf-8?B?dHZRdzFVSC9aMmRhaVZYQWRFL1d1OEhyVkc1S21qejdxb0puVHNWeGMzenl5?=
 =?utf-8?B?R2dpLzAxNGJ2dTY1OTdJdEE3bGdsM3dpRFNpdXVMaFFTUjlYTXhzNUN0QlZW?=
 =?utf-8?B?aUFTTWFtRmNWYVE1UjZpOHUxRTZwUTh6UENMSUpjWCs3UHpaL0diN2YyNVh2?=
 =?utf-8?B?b1pXTlg5L1hzZnc4bmhyUFdGa1dEWTBDM2xoTnpPK2N2V3NUQTh3d3hyZ2w3?=
 =?utf-8?B?QjBzMzk2MFVvb1N3T2pScytnbHp1UW92djVreVgvdkdXOWR1L0Z2VC8xZkNS?=
 =?utf-8?B?WUhzMnBkeWxxT045a01TVlkyaXNUb2l1L1pERzU4UDRTaWM4YkpzdWdLeEV1?=
 =?utf-8?B?N0VSL3BDMWVvNkZRL1c1OU5VZGQ1djVzVE5ielZxcjRLRDJGeStpUFRWYnUw?=
 =?utf-8?B?MlY5Q1FLUFdWeTJzWW1KbFBuMHFxU2lBSTFmaGFrTndJRGpPN1dpdkE1V21z?=
 =?utf-8?B?eGd5YXFKOWdRc0lRMUFJLytKR2JUekVLS3pZd0srWFFsTTR3dWc0V3p4bytW?=
 =?utf-8?B?em5Bd2lVQ0x5NWlNeGI4clBEZHJqbThNaHB0NG1lTmcrR08zaUFJZz09?=
X-Exchange-RoutingPolicyChecked:
	JL3KmMeJnsH+bNXYCGPL32nqWmJucqYjuwsVFRDnsYvE2D/E/A63O2h9tzZA2Sm4w4nCg0vBgCgUGHQ9J7AKht3VzrClhnbEemlD6Z1nqjO5Y5lJ6GTbbei1gDhX4YIdvpnCkSDzgwYB3EZw31mwqZ84w9oed2RMG2LYk0UjT0+Or+Li2wVRJ0H74fbCnuBXfKB921NelAZvUbr7tRu/KyeaTGcmxclzyb9lV4h4yh4kzpbUZsT2Ry3x9XLW2LcNY4nKJ8UfrtxaLqMyzkzVVoIVhS6I/JSjd0ACxXofdDBSdBwL1+2ODwjBdFHljoxsX/S9a2zR2Raugz3ccGRyPA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76702930-9ad2-4037-e27e-08df515bb973
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:37:30.6976
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fayPAfIeebtnGEa2cZUpoRKR11QzYpkj6QgyrzZ07KEWL/s+bxuudueDwNyZN8SiVxZSJk9+5kuZ4kuhldAFuA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR03MB4992
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX7mdRnAQTsPr7
 UFyd6xuK60Vhk/m+gq91OQ+sf5+MC/R+u6TFN2/QYk5KnMuNeFOj9u4swvv72kSFBsAoY8D7mTD
 AMPyGKUMp+ezNyiRPKnFQ41t185uTL6lOcljAXVx4oM/ZL6diK8N
X-Proofpoint-GUID: R2Ji_WLcf-x3b9ehljtqdp54DBLb-AUb
X-Authority-Analysis: v=2.4 cv=Ws2+otfv c=1 sm=1 tr=0 ts=6b119acf cx=c_pps
 a=uwUl5xS/OuIXHPkYzYKLCw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=VwQbUJbxAAAA:8 a=P-IC7800AAAA:8 a=gAnH3GRIAAAA:8 a=MPCeo1LyuqJcQsAYN-AA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-ORIG-GUID: R2Ji_WLcf-x3b9ehljtqdp54DBLb-AUb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfXzeIhdd6VJqtq
 8iiRMRbvtQH7BpNqKODhMsiUQzn1nNXaxCkC2HxTZsQ7Ly0s2oRh1ij/omVHyf0raSd33upf+EC
 32Tl5meL9f0aRi8ONe5jU9FEznVpwerZfCvXPkgdNwsQZ4n9iImHICDd2zppTPoCjvBKzNzicDb
 HjNj3+uW82C8dzTeS48BpT51FoP27riwQD3ojik7u3m2mzgYHMgSulSuCwtAc8D3NjV3HV0nH0d
 y9MwMfg/18Z9w7i/SKnymQhq4HEMM2oEdLZqCbaotNFeMR1Rl4weZC/lHZ5xmz6ItDl6y02dsBS
 ULBPPaPW5ZVX52H81hTcC1sq2Aww9LbZqfKh2SfGbBNMI5j0XwCO8S4zr57P3mCiqI4mLf26Z9T
 Y9qp7F4bqwMFKTA9jAo6GIcTkZCGcnBzwA7C8+gctVvuQOvkKbWxXLNIJm0PUS+Quo92fbu1iy7
 A19A6+m7QzKhuG3wD3g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 spamscore=0 adultscore=0 malwarescore=0
 clxscore=1011 lowpriorityscore=0 priorityscore=1501 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030066

On Thu, Dec 03, 2026 at 04:46:44PM +0100, Paul Cercueil wrote:
> Octal page program support was added in JESD216F. Before that, the bits
> were marked as reserved. Some chips like the Winbond W25Q256JW have some
> of these bits set, which caused octal PP support to be incorrectly
> detected.
> 
> Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---
> 
> Changelog:
> 
> v2:
> - Skip these bits when parsing the 4BAIT.
> - Check the top-level SFDP header version rather than the BFPT header
> - Added Fixes: tag
> ---

LGTM,

Acked-by: Nuno Sá <nuno.sa@analog.com>

>  drivers/mtd/spi-nor/sfdp.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
> index 4d77354ee1b2..f86dae8019fc 100644
> --- a/drivers/mtd/spi-nor/sfdp.c
> +++ b/drivers/mtd/spi-nor/sfdp.c
> @@ -1103,6 +1103,7 @@ static int spi_nor_parse_4bait(struct spi_nor *nor,
>  	struct spi_nor_pp_command *params_pp = params->page_programs;
>  	struct spi_nor_erase_map *map = &params->erase_map;
>  	struct spi_nor_erase_type *erase_type = map->erase_type;
> +	struct sfdp_header *sfdp_header = spi_nor_sfdp_get_header(nor);
>  	u32 *dwords;
>  	size_t len;
>  	u32 addr, discard_hwcaps, read_hwcaps, pp_hwcaps, erase_mask;
> @@ -1156,7 +1157,14 @@ static int spi_nor_parse_4bait(struct spi_nor *nor,
>  		 * SFDP table that indicates support for Page Program Commands.
>  		 * Bypass the params->hwcaps.mask and consider 4BAIT the biggest
>  		 * authority for specifying Page Program support.
> +		 *
> +		 * The octal page program bits are reserved before JESD216F,
> +		 * so skip them entirely.
>  		 */
> +		if ((program->hwcaps & (SNOR_HWCAPS_PP_1_1_8 | SNOR_HWCAPS_PP_1_8_8)) &&
> +		    sfdp_header->minor < SFDP_JESD216F_MINOR)
> +			continue;
> +
>  		discard_hwcaps |= program->hwcaps;
>  		if (dwords[SFDP_DWORD(1)] & program->supported_bit)
>  			pp_hwcaps |= program->hwcaps;
> -- 
> 2.47.3
> 
