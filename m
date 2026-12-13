Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797159743;
	b=lUjYYOC2DbGoo9a7bME6/KmrauA4kPFZVBeMF6SFBwIvFDKtd4vUvLjrs6BViz/ibeIP
	 7sZFV6F0QynQatJDF2yOFhhw3J0uglqURHhsJQs+FIdGEw6EKKgzFa17SYeUQwp+khby9
	 VK3Izgr7vyjxCoa+Mk78na8ViaWdxsKLjf6UPQr/avabgLu23Llt0NzOzsW8khVL9aPLr
	 /Tzw750n/13S2mxIDT2bH1wMIR/Lq2MTd9fV2mqpCqAuTOBO3PJ6Cy/+0y6GsOaWHV0fJ
	 bvQztlbBOrIzG/ek0rddHiDBd9As1KIS+eqq8HcTVyQLpOsuFmTh2aFZCiJMzA8fRLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159743;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=R3q86oTlPg7gm/1IsDTQD9T28h0LJtDn/Cd8lOG7+DA=;
	b=ZqIvp5l/hmin9JfPSa+S7LXz3Lihe7/VS+2gar52M07OPNUjgrMLjlUO28ebKN090G0i
	 Sp3BoS83UDRBVFt0naxVIIBCSsI4Gbt8+WfjufYExfApUWrLzbIUcz5ePDdBXQxloais9
	 CfdlLKC8h7zWt2xmXX03UvEvVrFNYRYw5PE7pzNgubcYyoic+yPBXuVXOSt5sVOFNC2kq
	 cZqPgOUNix9XPgeZFSqcgmxbVzX8oFjIV2cdwNlky4MCUUzfrrpZtOPXekDy5ZQJCeIUl
	 PeaKoM5/HeCpPcBPALTK6kLUoCH67ympKCE0wT5/8w9f27Ohvd7U7QDX5vLpDoQMblw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hfyrm41o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8D5606A31D;
	Sun, 13 Dec 2026 11:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hfyrm41o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797159744; x=1828695744;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=R3q86oTlPg7gm/1IsDTQD9T28h0LJtDn/Cd8lOG7+DA=;
  b=hfyrm41ocxQbHY5544pfYzqlfB67jQ6mhWRTeC3FFpAFswJtqfQSxNM9
   wX8bgMDsHFH8kjI8vfqV9jSgAnj8h2aZC0qopbUzv0vxL7D2mRhfD8yaz
   llMvMYszU69hWRErzjNpYZNwr2fa2bPg5xcfWft4+eizolF0eVZkn9q58
   GG52K7lM9Xm1YpntsxFV3XhR692w+Zr+wSivfxT0yQNOP9MNfDFPi7uke
   C4XvjxKL+VXgN4tyO7nIt+q2UNQ0UQhC8mm0UEDghmCtohfWnLkpCCjwf
   kjjquieQPjcBg0X6BgT5bKKcaEn9pT5OmssZsZAjCDE7tCOybjVuztWSY
   w==;
X-CSE-ConnectionGUID: xddxA9xUQQ+LmUdbAlXFrg==
X-CSE-MsgGUID: HOjtOm66TyuYrLefT9RsJw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6093926"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6093926"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:02:23 -0800
X-CSE-ConnectionGUID: TcfECfjUQbqeYBpsNndrvQ==
X-CSE-MsgGUID: U6poOWsgRZmum+7+ewgkJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="17991784"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 03:02:22 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 03:02:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 13 Dec 2026 03:02:22 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.35) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 03:02:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=icJUNbq7EQcmEvDni/LfMvCwibiePX0hFR+atL82dCBFBiFIlGMnlfNZ+I6j1SKzdNC87j96tO8QdCzKkascgxQsmMLE5DADqQe0Xpph2q8D9JWRT++XHCniAosKsU/VQO9FpS0Ptvf3nHhbs2vYIbmJoprrhDAJxdMUC7FWzUzTncT30t95+Z9gIrgHXbAOcLsQWl81cBQThMZmCCUYMw8zcz9lTfowK0+kVlhDYTg+pP/waYtjtCBQJClQ1SqaMpItEt5cRBGw0uLwLllvNcKhvrqtoXDKE3ZRFfYnLja8w3ZT1qAyGaO2iC5vHLCYmKPBV6nsA910Eiz8qxIhRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R3q86oTlPg7gm/1IsDTQD9T28h0LJtDn/Cd8lOG7+DA=;
 b=hfm9YkKZCeBVPjNBUbz7KkzxaFhKuoH/JWAlmqoRh+Q2IuYHm61KOIE+e0ch3WEi94YSr4jvEydT0+yB9tUqsN3Im41s7kdAxQFXO0klLQwMtvWbXWBzyh927ypZTnxFfWWvDL2Ft9s/QrAePpNJawq/VPnyydA2QpONyPEX7alRMI8EW77ryG71YlS6IuEj2zsOtNR/n4znzps2t/KFW5jRT7+rh177neOds1XTYFVPMnSfydkTnaoZMoYtDo1sKiYgwKyYSVruttnPTth6UAftU5nxZYkBLL5Fe+gLupy73jzANEFTNnep4hrt+Cp+k8Y5Bmqb9SfTaObujbOpWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::814) by PH7PR11MB5796.namprd11.prod.outlook.com
 (2603:10b6:510:13b::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 11:02:11 +0000
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::a7e1:aafb:6bc1:fc08]) by SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::a7e1:aafb:6bc1:fc08%8]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 11:02:10 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
CC: Joe Finzel <joe@sudmix.de>, Arnd Bergmann <arnd@arndb.de>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Adin,
 Menachem" <menachem.adin@intel.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake
 point LP DID"
Thread-Topic: [PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake
 point LP DID"
Thread-Index: AQHdWWTs+rKA5cq4WE+ivv57aOraBLdOqIOAgAALhYCAAWQBIIAJQKsAgAHW4WA=
Date: Sun, 13 Dec 2026 11:02:10 +0000
Message-ID: <SJ5PPF16CC3A0484219685641949F817629ED512@SJ5PPF16CC3A048.namprd11.prod.outlook.com>
References: <20261011-remove_adl_lp-v2-1-3da6f6f671e6@intel.com>
 <c66f4c14-ff30-418c-b8d3-537d505d9839@sudmix.de>
 <2026120502-nativity-sensation-5e41@gregkh>
 <DM3PPF2B3CC4BE4ED3841A0B1F8BC32590BED482@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
 <2026121207-skype-handset-64b3@gregkh>
In-Reply-To: <2026121207-skype-handset-64b3@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF16CC3A048:EE_|PH7PR11MB5796:EE_
x-ms-office365-filtering-correlation-id: 1c8997b8-1273-47c4-eee6-08df5908895a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|10070799003|366016|22082099003|18002099003|38070700021|10067099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261009223027099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: x20TwR2P1M7vtbN08EnlU2/mfQNvpWTKAZQssa7qD0dX44u0wAL4oxjXkrDrN70XpwduV6feQW1rOURoXJl0NiCAE0WaHPmASDncuPT8Zk8ZnnpHiNaiRiFYTynWHxfX/gJ6ensDaR5/Dz8QNsa3uOjGs0bcBLwWggrcwvfqvR4vqZZClMClLORzmaa9awZLik8en2kWUoBURSjQAinekbnxEtfNUKhkd5dDKYUXt1sJMv0laQfGmCNF4xXj7s7CNrORFIrT0mV2jrT5jENYgxIdos6CA6vD+kXGq09NUpoTi/nWQyVJcOkN9zWiTM52ok3R+ZzvFIaIb6OPTX0DfNN1TZH47UQgiG6/MOTBnPiD07yzuLJ1ltCTuX6NtWLtieYsK26OHwdURcRS7tJ4VsGpxEIybCHkG4GOH4Xyn+qIc9Zi5Jlyzacn/421Dfk/qPvQrqhN2D2/b4UMGOYeuNz5Tm6/INeBL1RbiSuyQ/05PEK694YCm11inmIq8NNYnPLiHKfU6uLaAzaHpSeWWkM9/F0Pbk0Zv0UjXOJtXO4NAWTXV7PoufcLXgbXZc81cVtzgFWpNtpz6ROR6bc3P70LEmifwWSqIc8H0ttP0xS6vha9sRj9QuNA8u4YOYEfs7gcJYsDLlMwhCUI7ZyWvMqL+Bk3mCdsEfSKLHFXEsA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF16CC3A048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(10070799003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VUl1WURwM2tUNm1Cb2pIM3daQ3g0djV2WTQ3RHBwdUdFYTY3YU15Sll0bERJ?=
 =?utf-8?B?d2U2NGRIdVROS3Y5bUZLUllBaEJBK2FCMkV6UlZGdFpsa3ZndHFOZ2ZzU2Rs?=
 =?utf-8?B?dTRRY2FBOVBlL0VXU0VqeERCRXUyMTUveHdHWmxyUVdkMUIzVUhlY2orTTFS?=
 =?utf-8?B?MW9VTmxlYVdld25WdWQ4Tlh3Q3NPQzNxUFQ0KzNRMEZRVXRPazU5MEphenVQ?=
 =?utf-8?B?NEFKSE5DWmNPSUJ2eHBFbi8xeCtmUnRiZTRDdjhnc29JcTR0b1VmTlY1aVV5?=
 =?utf-8?B?QXo1VU16YUJYbm1DVjJWaWlnL3ZuTE54LzJrWWpvSmVPejU5VGtrdXJJQ0Vw?=
 =?utf-8?B?eTZHSmltcWhjQ1RFeEVmYkpLWmxkZGNDYjZ2N3IwN2JDd3JEZVJ6dm1oYWJH?=
 =?utf-8?B?Qm1kYm9od2tKTnd3YkJIZVkzR1BKSlloMU9GQ3pYNWdLNGY2ekhxVk9nTktk?=
 =?utf-8?B?bWpUTklUMnJDZ2tUM2JRRFJ4ZWpRb0ZlR0h4TnN2czNsYmtsSldNK0ZVWXNq?=
 =?utf-8?B?Um9ZUXdzTmJ1dHQyVStJaWY0TStvVHB4SEQraWdXM3FyMU0zWTJMZnNwc0Fy?=
 =?utf-8?B?K3dRRDhaaFg4MmZUZ2dTR0x1VWNyVG9QdzIvbEV5RDdnWDJ5dEk3dHFpMWpi?=
 =?utf-8?B?UkNOVzZBdHA2WUVkcmhheUdYTnlPMFpobnpwYWRnTWlScHl5dEc0L3NScmpo?=
 =?utf-8?B?amF0VFY4RFdYRHYyVUV2emJvSjBNeEpIenNheGltSjVUWGliL2RBTW91SUNz?=
 =?utf-8?B?ZnZNZUhkeEl4T2x4ZnVUNFV5aThZdm5MTVcweURUdVV6RDY1eFI2NTBmY08w?=
 =?utf-8?B?N3FPaUFRcks3L2Rsb0RyNWFmdm5YTjBXM1NJWGJFMTlsM1YyUE45U2xYTGc1?=
 =?utf-8?B?SzYrSkhFNDdMaXZVK3JuYmpZUWtSRlR4VkJyd09TU1NHWTU3TVR4WUZLSEFL?=
 =?utf-8?B?dTRxQmwwRVdBNjBMUjBPN1AraU1Ub1BYdEp0WVBYM2JsWlVJSGl4cXJSWEFZ?=
 =?utf-8?B?by9JK0JYMHpad09nclovYTV6SWxzOVRvbG5wdjBCOTNMa0NuQ0h5bWJYNXE4?=
 =?utf-8?B?SVU2STUrNFV0Z2FRaXJVeVNHYTdmK3JUby9EYkVMdnB3aVdiY3VDNUdvOVN5?=
 =?utf-8?B?TDRFZDRpa0tvSnJRMkJ1Wno5alFDaHNsWmNuRUlNWVBXNmZ4N0pUU0o1cGF3?=
 =?utf-8?B?ZElzUXJkUzlMNzRjTHpBQXNrdmFYTWlNOGo5eTlMSWJ1SVZLcHBMVElnOWdu?=
 =?utf-8?B?K0dLRjhBSWQzSThlOURlNkovOVc4QjJ2YldERXR2NkM5emNVcExpNXBMeUI4?=
 =?utf-8?B?ZkVNN0RKd3pVTjN4QmY1TGNSRnR6WEtSQ0JwVFIyQlRLbkRvdzhIeFdqVlNp?=
 =?utf-8?B?cVFPUFQ0RVVXdlZ4U3dPVGl1cmNrKy9xQmt6SnFpUzNSczd6WnRtcHdqRWVy?=
 =?utf-8?B?dURUc0RPTjcvY09lU1RKc1JRak9PN0hNNlFybnVlNm53Umw3ZTZiYzA0V1VZ?=
 =?utf-8?B?aEtKRllvcFVrdFFpaUx0aHU0NjA0Z1FPV0tERldkN3hTbzJPcWc3K01CNVZz?=
 =?utf-8?B?Z0xtejlhQWhId2pwWXRoYkJpMEdyM2E3cWxXR2VLd2UrMDdObnBPdjB5bDkz?=
 =?utf-8?B?eGJXTHNyVlBkeE13ZEFvcWYyYWRwTFJ3YkJUdHRNTC85b0U2ZytwQkVMd0Zt?=
 =?utf-8?B?dlJCL2dmclI1cGxhRlhTcURlcnk1M1dPTTNVSEFVQzJKL0NLZWVnTzBkbElz?=
 =?utf-8?B?bDdmOFZJbG1udXE2NXI1a2x0VjY4MEVZekNnZTZhRTRpUERyNU5HcVk5cTFj?=
 =?utf-8?B?VGtBTGZXejM2QzhQUGpITEFDSXYzZFNEZHhmL3R3NUVDRHR6YjFnTGdWZFhE?=
 =?utf-8?B?azJiQ1lYQkJZbVZWVldWa3haclNTWjAxK0p2ZnB0TkdmRndyWFVZazM0MjBk?=
 =?utf-8?B?dS9NRlJLM3MzQXp1SDMrOTE0MnZXT0h4T0FhdGp0Tmx1ei9OcklPcGZwcFhi?=
 =?utf-8?B?YitBUW1jSHhSeWpsNU9wN1dpaVByRDN2aENCdVlhSXpjMkZvYmtZTTlBbnpI?=
 =?utf-8?B?N2dCNEM0aXg5eGV4dENhaCtBN3oveE9YdDJTUnBFcmUrODlDZWdJbDJFMk9Z?=
 =?utf-8?B?Q1J0RmZxQWdJYllZRlJCT2ZBN0N3aXFHWUg1Um5VR2x2RUFaMVEwdWJNSmlC?=
 =?utf-8?B?dVNCQklXR2w2djhTZE95Y1lZMzhFR0FZNnUxeW1ETGh4NmRuaks1c0dvS2Iy?=
 =?utf-8?B?dVNqbEJEVlh6RktnR0tEdDhwNC9IUmRMRmtsZUpuSjJnRlZTdTAzK0oxRldo?=
 =?utf-8?B?Sm9FZlM4UVlIbHVwVW9VZnZ2alVERE9XeGIrVmg4RkExRHhKNU5jMjNZN0g0?=
 =?utf-8?Q?nzQRnCMr2V9JVqmmfS1DTVKU230hbMEak3Cp96Rmv0orf?=
x-ms-exchange-antispam-messagedata-1: Q0movBCrTljqVKKxLUUcY6aDM+p18Z6r+Ck=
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
X-Exchange-RoutingPolicyChecked: RSGliYj/zJ3rY5kgr+EnAxDhnLOh8QzrJxFrQBxG3OhbKTfVzCVbZ4x+7mX8cDpYot2Fi1WBwY+1A39NhM5cSk+xEeJTCnnwNfxr4UeocPAJRgrC+rQ6f1L1VXb/q54+HGKTWVBjphiTfH56St1uc5X8/DB0iBuSZZGxyUfrFKArOysN9IuTTQ3s4OmpyPKPadtz50rAWWVKuA/zWUpsheGCoNysKalgkK1EmMFU6w+g8naFoWVke7yq4JeFJzk6fEEBFYDZFuIuR3epxfuZ9EsdtD1dC3jQ5yRmnzFrJ3hY9SfHwUmLeWt3kNOtZUy9PKGBYbk8iX2QypYQQMJtTg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF16CC3A048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c8997b8-1273-47c4-eee6-08df5908895a
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 11:02:10.8623
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WH2GZ1fuMh13K9O7C/+ms/Peyh3gOjt2Bnc5MeJBEMkkw/TFZrpGdljLZPqFHLvwGninlno88hbZfgqtepDMp+g5/ZMBhHV3B8cPrjcVqYQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5796
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBSZTogW1BBVENIIGNoYXItbWlzYyB2Ml0gbWVpOiBtZTogUmV2ZXJ0ICJtZWk6
IG1lOiBhZGQgYWRsZXIgbGFrZQ0KPiBwb2ludCBMUCBESUQiDQo+IA0KPiBPbiBTdW4sIERlYyAw
NiwgMjAyNiBhdCAwOTo0MDozMUFNICswMDAwLCBVc3lza2luLCBBbGV4YW5kZXIgd3JvdGU6DQo+
ID4gPiBTdWJqZWN0OiBSZTogW1BBVENIIGNoYXItbWlzYyB2Ml0gbWVpOiBtZTogUmV2ZXJ0ICJt
ZWk6IG1lOiBhZGQgYWRsZXIgbGFrZQ0KPiA+ID4gcG9pbnQgTFAgRElEIg0KPiA+ID4NCj4gPiA+
IE9uIFNhdCwgRGVjIDA1LCAyMDI2IGF0IDEyOjQyOjA1UE0gKzAxMDAsIEpvZSBGaW56ZWwgd3Jv
dGU6DQo+ID4gPiA+IEhpIEFsZXhhbmRlciwgR3JlZywNCj4gPiA+ID4NCj4gPiA+ID4gZ2VudGxl
IHBpbmc6IEkgY2FuJ3QgZmluZCB0aGlzIHJldmVydCBpbiBjaGFyLW1pc2Mgb3IgbWFpbmxpbmUg
eWV0DQo+ID4gPiA+IChjaGVja2VkIHRvZGF5KS4gSXMgYW55dGhpbmcgc3RpbGwgbWlzc2luZyBm
b3IgaXQ/DQo+ID4gPg0KPiA+ID4gSSBzZWUgbm8gY29udGV4dCBoZXJlIHRvIGtub3cgd2hhdCB5
b3UgYXJlIHJlZmVycmluZyB0bywgc29ycnkuLi4NCj4gPg0KPiA+IFRoZXJlIGlzIGEgcGF0Y2gg
IltQQVRDSCBjaGFyLW1pc2MgdjJdIG1laTogbWU6IFJldmVydCAibWVpOiBtZTogYWRkIGFkbGVy
DQo+IGxha2UgcG9pbnQgTFAgRElEIiINCj4gPiB3YWl0aW5nIGZvciBpbmNsdXNpb24gaW4gY2hh
ci1taXNjLg0KPiA+IElmIHRoaXMgcGF0Y2ggaXMgbm90IGluIHlvdXIgY2hhci1taXNjL2NoYXIt
bWlzYy1uZXh0IHF1ZXVlIHRoYXQgbWVhbnMgdGhhdCBJDQo+IHNvbWVob3cNCj4gPiBtaXNtYW5h
Z2VkIG15IGI0IHNldHVwIGZvciBzZW5kaW5nIHBhdGNoZXMgZm9yIHVwc3RyZWFtLg0KPiA+DQo+
ID4gSXMgdGhpcyBwYXRjaCBpbiBvbmUgb2YgeW91ciBxdWV1ZXMgb3IgSSBzaG91bGQgZml4IG15
IGI0IGFuZCByZXNlbmQ/DQo+IA0KPiBQbGVhc2UgcmVzZW5kLCBJIGRvbid0IHNlZSBpdCBhbnl3
aGVyZSwgaXMgaXQgb24gbG9yZT8NCg0KU3VyZSwgcmVzZW5kZWQgaXQgcmlnaHQgbm93LCB0aGFu
a3MuDQpGb3VuZCBwYXRjaCBvbiBsb3JlIHRvbzoNCmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL2Fs
bC8yMDI2MTAxMS1yZW1vdmVfYWRsX2xwLXYyLTEtM2RhNmY2ZjY3MWU2QGludGVsLmNvbS8jdA0K
DQotIC0gDQpUaGFua3MsDQpTYXNoYQ0KDQoNCg==
