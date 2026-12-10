Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899728;
	b=pSyBy7NsYDyFBjAR/0t5n5/SDvJxaPZHUyp8VmZIR2gzy0sz5lkDitNvNlYNy/umP96S
	 /P0ti7m6kyKVXw6a9wGcJgLnTltS4D5X0Nlo5EM/wD1oCOwvE06I7XOnCKijvwV09KzBn
	 5fbbWEFU0kwn1zYlWO3dYGpGPbhI0zeT4fMoxn8e11Z8CxMnZy+LMImVNA3YiOqRgttwZ
	 8GoZvMnd4YBjr4Z8NEBT/3zpoi1TTK1sLUJAXknipwMrD/6nvf3GpH8MSDmspjhbXyCQ3
	 b0L6yAIPAgQRdIkrg5mNVw0VjxLRoWBQPCuJdPUVIKCPtZdUynXQv1sgWxGRkMqsGLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899728;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Mm0TRWZoseubM5VK31Iycs1W1znK+uhkyhZQEocUviw=;
	b=UmkPuvQ9Wvwg3aBu5MNBknSCOEmDOap6SjE8NHw2PHZk3LAi0hcnmsfSwtVvLl20qWxx
	 DjZZh81PB927Nz7tGGHN9K6O71lpSupTETIEGB3e1SO32PQnX8TRqDtImmJRSnx2PgLGL
	 WkVxaxx7dEM6zbSG4RAUvQVHNLcd1Ij+hzzHe0rueNeLsykPmF9oW8LUtosXyAS9MtOkc
	 nkuqt2Rn6nSli5RzjsYzgOXX5Fnh+W2J8GCloEQddGmOaVtR0vLPERfbSoEd1W2aHsPM+
	 VYdtKWfp3kuTBWGZr4TV1Zat8cMWgp2Uc1JDNugHo+n/vIlZ0dGnMZTaKed3uxIcVDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=bhkKlfqD;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Mhc+0ywe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DDA606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DDA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=bhkKlfqD;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=Mhc+0ywe
Received: from pps.filterd (m0516786.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8Xa433560423;
	Thu, 10 Dec 2026 05:48:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=Mm0TRWZoseubM5VK31Iycs1W1znK+uhkyhZQEocUviw=; b=bhkKlfq
	DQqjm9//Ar3TeW3ztjduMKuvxaUPxggQ5JMIDStO8i+MoWy+qeRIuGePJsdt9TJB
	Ll0S4ykjsWglNrM9IDTcbMnWFwb19UIS42Pmi0XSsd8Q1ULnNluuWsl9Mepgd+TF
	oRAa0kwv//SkmopY4TFffEGrEbrs5LZlVt5atZGmggn5J5Wg80d4tfjyFQtQfQTo
	y+B5FUAmOqzqJlNNGFwZlL+lowILvrXABhB6//Vic4SuXOIgHqc5b/AUWpPa41eR
	Xx6p6ajjqgMsRo50qMo5s28z/KLiIQbDg+o2TFfA2+cnfq4Bwkv57mYan5cHCn16
	TfV64XjvXrl1GUg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=Mm0TR
	WZoseubM5VK31Iycs1W1znK+uhkyhZQEocUviw=; b=Mhc+0ywe8g99jN15G9yRm
	1tjPAGS0zEJODlVSZQrYBEs1fH73qOqciEFy0U0Ge0/sd+WIbvgOP47v5QgmfgJd
	5rkwh4mdKRbrPBkswbJ2Edt7IDhmhCVDL6ygiBi0NP0112ayPeZntkofhLb5H0id
	aQmdHtX0h4DK5btOOh+9SsAxFflgeCcEPqrNLEfOC+qOf6BRAQMM4gC/UWHc9vBM
	f2BsB/EPI8unQCThuUSusGr85SEy1qe6U02OOwN6ypwQ338P32p3BxHD1jEGPib+
	UK9kyxZKeZuMxfxvAxN2SmOXGD/RhE1jRbH0A9R6sCTxIBjfdq7+4WorAtV9jBiE
	w==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011040.outbound.protection.outlook.com [52.101.52.40])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jf3kp63wf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 05:48:12 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O41UI9m6iXKpHwf54cZfwFcJMCAVKy6XcSnYw+V72RHENBQFH1no9CjIrtPaiNvdZUkDtrd5mhV0unclwnecY3u8IwaR12ZumdDOvCmD/zbF2YncLWuh1KbA1Ofw4NkThGxGgXLE7LoqfUoaRMP/7iab10deWL0aF3Xb3VfqrGgcVeU8gaAvqCA8Dux+md0x26h9RKs71xuXnRYwZTG1iIBB9OAp0f/olmAKsuj4mwCmIV/Xo8P52dZxcXlx/LqNX5Jrr3opdZpeFyUFvwyrBab0uMCRjz49kJ2tcmC+7YJAx+NsQE+/bUVTaE+eHSFO9lxNM+j5URvRlJ5NuNOUAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mm0TRWZoseubM5VK31Iycs1W1znK+uhkyhZQEocUviw=;
 b=liRTCx+ZLycGkenVW3Orj7oQHchmk/pXhIeouxmQbMdWyn6ZyTsE2mdFf+gWnhunit8zDNBVeN9Er5I3GB57chfhs9zEQaqFB81K8BzYQJxnXF6sb93297KMh8Ep9+TnR3nuzY8Fy1nnBDFk3e50FBttp6bVap9OJj8ibkRg6odgbcQcQmxqsGS09/Ek0WM3I5mM5/CH5A+0fyU0OBb4r5MFpLfVroYn/d2t0qJiDW5yXyWGpEph+5pEzearKNMv0JOsq3NgUXKsOhp42WjYZ1Hk6MW8sKIMNCCVmu4MJv9mxhCZD16lzxbGcJyGbb/8NJZ7RHcbXzQbybqv3HqBbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com (2603:10b6:a03:28a::17)
 by SA2PR03MB5914.namprd03.prod.outlook.com (2603:10b6:806:113::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 10:48:08 +0000
Received: from SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a]) by SJ0PR03MB5469.namprd03.prod.outlook.com
 ([fe80::2a19:76b2:e731:8c5a%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 10:48:08 +0000
Date: Thu, 10 Dec 2026 10:47:54 +0000
From: =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>,
        Takahiro Kuwano <takahiro.kuwano@infineon.com>,
        Miquel Raynal <miquel.raynal@bootlin.com>,
        Richard Weinberger <richard@nod.at>,
        Vignesh Raghavendra <vigneshr@ti.com>, linux-mtd@lists.infradead.org,
        Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
        gregory.clement@bootlin.com, maxime.chevallier@bootlin.com,
        thomas.richard@bootlin.com, Cheng Ming Lin <linchengming884@gmail.com>,
        stable@vger.kernel.org
Subject: Re: [PATCH v3] mtd: spi-nor: Ignore octal PP bits on < JESD216C
Message-ID: <20261210104754.e6245bdeb88fc721@analog.com>
In-Reply-To: <20261210102250.53510-1-paul.cercueil@bootlin.com>
References: <20261210102250.53510-1-paul.cercueil@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1P264CA0043.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::10) To SJ0PR03MB5469.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB5469:EE_|SA2PR03MB5914:EE_
X-MS-Office365-Filtering-Correlation-Id: 502577a9-bdf6-4e61-9e3a-08df56ab13de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|11063799006|56012099006|18002099003|3023799007|22082099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|10067099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	jbcaUP+Z8Mn7ouuYGrD6uB5alSKKiLlJFkGN8VBrvaKHIpIvd6XydVpE78WI6z45SZPvHPmJTxiu6piFumnY2/FxxUqWKYrdA9TPo0HPu/thH4q4B8oBDTUNiPn+g/uqkggzP4oWlFSywoW6GZZi2MqXvDxLWz70qBsIoZ7HPREBW4eFbnzT3uPLdNjFii50pcbVzHO52E78c98priKQo2ZU97f9VAOAK1zbhRasMOlB2CdP98u6FZNXvCIKX0ySe9EvZeeg8fQoPzRkH577a9ryQCnqPQjwB69AHDBR1DFzhZ0qMYsRzQsgOX/VxmLIuWP6/7dckmsg1p9Z2A8R7oCtHBhlt9n+1WB8OpBSG1hj7icxaVdea97bF9GzmKoCEfBxHpRZ67JJpnqbtYeQYKGIhD41wNcG4QvyL2YJMX2JwJnUNvqS7tNgKoY5iFFcL/p75/s+q3rSDfR7xOFnWCk42wsjZet2uKv7j5q1yXBWZJmJWmL5T4wyH/H6MSRyOChGoXXpmdC6TyO62y0XcMVGWsk5AI3h2WC0LdsIVp4cWWeafnf8tlR+ij+8tdZf2UouTG5vmRpGq20OtlnGB/va6rN+t/qpiTMeMM1RG1Wce9CmBqvdqAFkE6OATjwQ4ZQmfd45n2i29Xniv2LRtrLYTWfWrbB7LaljFCefKEg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB5469.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(11063799006)(56012099006)(18002099003)(3023799007)(22082099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(10067099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cmxJZENPYTZENmNQbjRraDhBL2xjbUVJUWlSU3hDT0I1TmhJcEJONUJQZVc4?=
 =?utf-8?B?ODQ1WEoxODFvdVNnS2lJRFFTODRNRDJXQ0NrNU9zUVgrakVjc0daemVhSVVZ?=
 =?utf-8?B?U0wwMG1MTFNxN04rbHlRY1BHazYvaVMvTU9OZmR5dzFRQ3diVzZPbVNpUFN4?=
 =?utf-8?B?UlhvQ3lhMkhKR2c1VlA2N2krUUdMK1FwcWpxVzZRSHYwL1UyV0NXNStKRmF3?=
 =?utf-8?B?dGwvRW1UMU4rYjhRdE5jeG1tVkQvbDR4RTh1ZWVoV25Ick1HcmVpTW1iNlpo?=
 =?utf-8?B?bGhleG9VN3RnTnJ1SnNpMmdjOG9UeUpPdXlZaEVyYitHYjBPWFhMNUd6aGJ6?=
 =?utf-8?B?cTFXSFY1VEs4MExROEF4d1orRFBiZHdXVVpWaWNIWnZBV25ySVNhd2paQ3Y2?=
 =?utf-8?B?Z0N2cGZPeEFad1VnL1BTQXpiendNQWUyVmdqdUhRQU83aXcwcEI5WW91eVBG?=
 =?utf-8?B?eGJUQ3N4MWdJR0g3RTFWTkwzZVJMcElWZGg0aG9tYUt6NTFFdmtLeU1uaHV1?=
 =?utf-8?B?T2cycTN4WXNkUFNzYmZqV0JXQmRXTVFzYk1CVnRETnVoRC9xVGpFMEZadVhU?=
 =?utf-8?B?RWRVanNMbjB4Z0ZGNWJBZ2FrZUVQVkFmeU54WjRHOGZxK2I1ckMyeUhISnJ2?=
 =?utf-8?B?MVplVEoxVjR0RUZ3S2ZscDNMd3ZDZ0RWSThaVVNPaGtldUdEdHg2NThLNGdo?=
 =?utf-8?B?TGt3cjlHVWtZWWJVZVczU0tZWHhrb0FkUTBaWXpiNTJpc2I3UjJNQ3A0TmFC?=
 =?utf-8?B?WjhEVkxIajFvYmpmSXVnV29FUVV1dlJCZmorekRhWmtINTJ0WmU2blhNRUtF?=
 =?utf-8?B?bm1hcXYrYlliV3ZUZ1Q5WlQxL3NERjV5NVZMd1pyV2RzSUxPYnVqbmQ5UnQ0?=
 =?utf-8?B?eGxKSHZTUElWeVVKTmxpYWVlVmlIM08vYm1lNVJtakN6a0F6MForV2N0YWZX?=
 =?utf-8?B?KzFMekRweW1CQnVWT1NoNEpIOUNLQlRBb2xzUTNRUHhuRHlDa1N4Tnkwc1ZG?=
 =?utf-8?B?QVFIU3hKd1M4V0RHcG00NStyU2J0TlJ1MmxZcXNjZEVsZUNvRm9tenk2ejU4?=
 =?utf-8?B?WG5LLzlSWk00STl6ODBVREZGZzNaNy9DTmFmTzR4K3czQm5Wd2xaVlVRcUNm?=
 =?utf-8?B?NGNXNHc0MlNpQWhha2FIS2dJWVZHSHd5QmxMd2piOGRpVDdHS1QvT2xJOFhk?=
 =?utf-8?B?eXBVcGp1dE9ONGUzSTU0cnNUQUV3WHRzNnI3bDVMZjI3V2VCSEk5TjNoQ2VQ?=
 =?utf-8?B?TDM4MkU2UEhWTWU4WmpjUDR4YzB4SUdsY0dFdlVKdHBEVnlVWVZoNHNFdkQw?=
 =?utf-8?B?RUt6TkhVeUhwSVJJenBtVHBXa3dwOE8vSGlPVlZDS1JvWlRNMDRjd0pIVkdi?=
 =?utf-8?B?em51dUNtTytsSmVEcFBLUWxEbmprTVRrNnl4bnJqbmhYRDhRcHg2RG1yempj?=
 =?utf-8?B?UE1OY1hsYTRyRUNFTkFZQ2x4VnNrMDQ0cHVDVFNJdVZXS0ljMXN1cW9vVExH?=
 =?utf-8?B?Q2wxMUw1dzVlZVZlWVdTVmxtSlNPamZUVGFmaGNtZzEzUUU3ZG0vQzlMWlZV?=
 =?utf-8?B?VWRyaEVGMy9iT1BIOU5nOHZiKytRWGNWMGp1dEtXQ0l2ZEZCYXcyU3QydTY3?=
 =?utf-8?B?bHNxSG5Jd2NYZ1Z3QWtnc3o2MDVTb1UyaVY3eUlQejUvNGxsdXQzbjRtSm16?=
 =?utf-8?B?a1FaOXBxTlBlZ1Z5OWo4bDJHcFV5RHpHcnMrTEViVXBXVm16VFhmbDZYZU5F?=
 =?utf-8?B?djdDa3VBMjhyWGN0SGxnQVQ3aUMwQjJtWUtSM3RzUzh2aFVkZHFFYjRmZy9X?=
 =?utf-8?B?b3c4VEQvZlVqeXYvSGo1a1VBcVF1WkdvOUI2dWwxNnBlZTNpNVlvZWNEWENW?=
 =?utf-8?B?YldwQ2xwYzluemliQzNCQVhsdEw4eEduaENvQ01ubGNYeHFoVitiWm8xMHdI?=
 =?utf-8?B?SzUvM0dWMUpQZUVmOE56V2k1SWhsTjBKRU1IRys4UEl4emdUdFlLM21kWHRN?=
 =?utf-8?B?U3NMcU9iSWFBZmVRRjhIRllwbS8zN1hsL01FKzVGRDlySXpudUpJSnV2MzRo?=
 =?utf-8?B?aVhEK0d0SXEyS3d1WkJBVnhra0R3cjQxdG04b1dNM0hYSTU1WkZTMEJISk1s?=
 =?utf-8?B?YnVTd1NCVGNFUVhGbFB4RUJLZHJLRzJOYjlSMElGS3VEVUxaeXNnaDI0U1Zv?=
 =?utf-8?B?VG11bGlzNkVXb3cwYVBsRzRFOFRFU0piK25WV2twdnFKWm91b01qc3NibE5z?=
 =?utf-8?B?S0ZoNXJ2Vm5mMkFYd1lzbWIvU2NEMzhIR1d4SHorYUhUVGVzYkxHK0M2NEpx?=
 =?utf-8?B?RC84K3lvUjJHeGYrTWY0bUc1YjQ2NlVHTDg3QkkwWXhNbW92aXViZz09?=
X-Exchange-RoutingPolicyChecked:
	YsGMYgKsbSKfIWDyxCguFL3Wz9VuXoUnrYCqPeIwWwOq9+JQ9Ukc2A0EXor7jYUrXwsEiBJmegpW6LrirHyn+8TT09g8Ks637uDB47qtCsGbIAw/4SZexWfVj3CUm7VQbRgYnbrWX9ofpIAswVmulH+sQ0avqMXEmQQlvSFxE/HiaKCfxPdM/KaqkzCy3/0i0mkT//PKPAl4gzEqRd6u65YYL8gMzmSdm0LXeVf4sGgNYwWxw9zkTtsk5p51WVF1pkYmK0Ceu3gOVm07226YqGC8SHTPhF2W55mJtmOinUrX+YEg7tj6eAqyBYgYZW/gj+MFwkCu+VX2TzX59qeV/Q==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 502577a9-bdf6-4e61-9e3a-08df56ab13de
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB5469.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 10:48:08.5970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ttK06QrrhulnkxxR9parwlNlpJ1rldHrkI1rtpzIecqAhbPAYXPNUwT5PFgsZMJ4CeejY2m8ly7kPJpZBlswhQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR03MB5914
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1a836c cx=c_pps
 a=u7dnV0yUwpVRNDUrCOcuvQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=ZQxX5BWu6Z8IJBb2zLX7:22
 a=VwQbUJbxAAAA:8 a=P-IC7800AAAA:8 a=gAnH3GRIAAAA:8 a=EDTkbybkvP5e5gDVhCoA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX19CWsI36wADg
 jgFhOh5b/hy/Zo0fhOJyC3TGxDBCWOY0XjqcejruUK4nZy/LBWneV/radDdSESVjCdD741ynzkj
 R+AAZhGJnKdfxT0nTOL/LMUBrI0eRXCcj2gGaeUZCVRj2lqqR/W+
X-Proofpoint-GUID: 1hwRTdgRcn5xp6V5uczegF_TlnbpQwxX
X-Proofpoint-ORIG-GUID: 1hwRTdgRcn5xp6V5uczegF_TlnbpQwxX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MiBTYWx0ZWRfX6Q7YWVxy0PqU
 F0VP07xJRRWtD+LI2qHhZT+ROM03pLCnZ6k9c6xCdzqsZUgz/4QzaV3o95ARYRF3lFkbbV5yTTz
 AuS5puNvrpoLx9StFJKG8dLeqcOGoutx9fHY65E6s2JptBbiEWSguVl3eHqL39qOYU47iEJHf5E
 7LD5+i7/+n+9SyxvHRY4LeQmaUeRnWq46lODVQ8qdKi5ZfDigXNvIpUX9VbKJ8kruJO/654dykD
 o4aqFZtHYkKGNwCcKBTWmgWAbl8yStlc5+An7R73HOxXOEXZIFW5FOPb9Vc040NgHcDEvlJJeH7
 NvEea4m/Kca3XDwpRt+fFdcst+IaR5ZPg1lUkrSti83Ydp44HxIZXRuOTqV7USlmLivHcIZM+J4
 7QbLExUSVKObxZKB7wCtjFqDDa9qz+Xq1s3A6QN6TvNIZevJaDqzBg2UWhR7UjbFsnYLhj1iXrX
 ysKX1+BtY/wZuLpzdcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1011 spamscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100042

On Thu, 10 Dec 2026 11:22:50 +0100, Paul Cercueil wrote:
> Octal page program support was added in JESD216C. Before that, the bits
> were marked as reserved. Some chips like the Winbond W25Q256JW have some
> of these bits set, which caused octal PP support to be incorrectly
> detected.
>
> Fixes: 68d7115d77a8 ("mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT")
> Cc: stable@vger.kernel.org
> Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
> ---

Reviewed-by: Nuno Sá <nuno.sa@analog.com>

>
> Changelog:
>
> v3:
> - The octal PP bits appeared in JESD216C and not JESD216F.
>
> v2:
> - Skip these bits when parsing the 4BAIT.
> - Check the top-level SFDP header version rather than the BFPT header
> - Added Fixes: tag
> ---
>  drivers/mtd/spi-nor/sfdp.c | 8 ++++++++
>  drivers/mtd/spi-nor/sfdp.h | 1 +
>  2 files changed, 9 insertions(+)
>
> diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
> index 4d77354ee1b2..39b0c530ad4c 100644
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
> +		 * The octal page program bits are reserved before JESD216C,
> +		 * so skip them entirely.
>  		 */
> +		if ((program->hwcaps & (SNOR_HWCAPS_PP_1_1_8 | SNOR_HWCAPS_PP_1_8_8)) &&
> +		    sfdp_header->minor < SFDP_JESD216C_MINOR)
> +			continue;
> +
>  		discard_hwcaps |= program->hwcaps;
>  		if (dwords[SFDP_DWORD(1)] & program->supported_bit)
>  			pp_hwcaps |= program->hwcaps;
> diff --git a/drivers/mtd/spi-nor/sfdp.h b/drivers/mtd/spi-nor/sfdp.h
> index 1e49ed548a7e..a6f35d80a4a2 100644
> --- a/drivers/mtd/spi-nor/sfdp.h
> +++ b/drivers/mtd/spi-nor/sfdp.h
> @@ -12,6 +12,7 @@
>  #define SFDP_JESD216_MINOR	0
>  #define SFDP_JESD216A_MINOR	5
>  #define SFDP_JESD216B_MINOR	6
> +#define SFDP_JESD216C_MINOR	7
>  #define SFDP_JESD216F_MINOR	10
>  
>  /* SFDP DWORDS are indexed from 1 but C arrays are indexed from 0. */
> -- 
> 2.47.3

