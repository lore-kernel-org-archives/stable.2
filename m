Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797101402;
	b=X6jdFhF+ECLQchyrw8B90bKCQXlqbpn6KfzVxRlwu87OzHu/0NSmMcjB9KYmygxu4+OD
	 /PwZ/E9+CMvL2M4c9o+gMGbm2lyzStcT5m2buzsT6lvjnRpdSUhkpSzcp/HuY+f1MVUH7
	 ce0lVVZVAtUfwWcUVzDLWJrmqlrIa7idkAZn80DvMcx71TpSvhP/oeJf4WhPoTSjBIzqI
	 tzaLZuP4uRvUM7EXEGdtUVfE7+/Vnpyiz+xW4NE6yHqW4ufFX9BMLa78pvLAzwKKNTg/M
	 7E2udZuC0/UE0dcQzc5qFv2zLhR0LHJx1Wb4/mVP8dLHJ03tJzTLeGkp5YG0LZW+esw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101402;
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
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=kG6dehCH6FB3P7ijxm8p8ssbzo8zEq//FfJ+jOJxl2E=;
	b=hL7IGjxPwGgN8pgihlOqArSrfujW7mvxvDfSSqdShw7O+PZPQ5m3HGUw5GMt8YB/7unk
	 3MMfoacdv+U+NoQ70SshD52Hzita0qmGZkZWoEC5PyIh2+/jLvN8rerLX6Ycow52ghmbq
	 qSe9+N4WM8fGrNEjNtsFyvML/tLQt+xEsVoA6/2dvu9AEhpX0/ECcBDrvotNqoiUT8m90
	 M0cKk6eFSMMPexkL+dHj3xCamiEB2Dfdsz6BsmR0JXEF9h7fyGfk2/pnX97BF11beYg1C
	 rQdBGnPFWABOnnNNZ53Xi4QmbN/Uy1MJoa386Q7qy5IuB4A1L1RlM8yUImkArvBeyMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gQ+g5Zcr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C53606A31A;
	Sat, 12 Dec 2026 18:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C53606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gQ+g5Zcr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797101402; x=1828637402;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kG6dehCH6FB3P7ijxm8p8ssbzo8zEq//FfJ+jOJxl2E=;
  b=gQ+g5ZcrOLn4gAdmSLTAR1DVSworq07YGWGH1rLWPdVAHShJF8gJ9crE
   wYFbFCM5Uo/s02CdeP+BXunsj0EYrgAxGlaJH1C4JbXjzyicUK6ySUKUP
   WkNWO2R6myAJ8EtbfxSQpgYzmFyREFaP6P88fokpgtFvb9d55XL4lWMQe
   j5nyHmWxilyY2DPqeUbcOZE/iseQ8cex4AHKXPb7W+urF9Kw5NE+asRrM
   DOIsTY3nRFELz6FsNhg3qtrYzu90S8d3md+wKPSrbTDRPb6d28vgP2xdu
   kw/ttraOYUS6ubY/6tXocttfBs6Pi+NPrywjdr8ef9yk4mb0HgJrM+oO/
   A==;
X-CSE-ConnectionGUID: mElM/gcuTIqqHahVVf0ajA==
X-CSE-MsgGUID: Exp46KOaSiW0tww8drduUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6053839"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6053839"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:50:01 -0800
X-CSE-ConnectionGUID: MvdrPODdSiKtd2nEPDl+zg==
X-CSE-MsgGUID: lCFpsmRzT42rKcOwh85qSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="18139954"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 10:50:01 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 12 Dec 2026 10:50:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 12 Dec 2026 10:50:00 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.15) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 12 Dec 2026 10:50:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SZF1YfLbOLLxft7kRvIprPPtXwSL9H1QaTrGz92Dpm/m61jpOQziXqTu+jx735a9n7tAVLaXx3g5NRUPL8O3QcszoTxpWmCDk2rIDYRNCUzw4YGNj5bQRNzrV/By5O8ubE7pktOHtQ5hTtKjKmJdKSSye+qM6VzuO2zMRoVf+xcgqYz6N5e0eFZnIiba+qIIBwXIrsz6Az/zIkHLLPK8bxV196zfjUjGSAp+nVeeaPthJUdlEzaa6QPgdDn7PK3JXOkmAnfLndTCB1+NuQqDbHf3hBMrDEHs1du7S3qwMSCSryvk6qs8TNGEgoYmJtZ9zQAwzGYNz3ZqzZaqcUrFvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kG6dehCH6FB3P7ijxm8p8ssbzo8zEq//FfJ+jOJxl2E=;
 b=MDGmFGbUsDf89eYUyfAFMT6Q3dzlNm8k+kvfDprNl5zrcML0VKmCvRl2rikj56geaXnXx+WX1kD4FoZH3fNJ8wlEj4YigFLX/JjLV9WpPaiLiUHLgD/LT0QlPAFpJdwv32EAuODpAcpxFqFk53/imG8zDoIAIDOE9Ey3DkMzM2h03LSno6ZB7NJILzA1AoGbOJw16qKT7Mqn0Qvn/KA8rbJl1jyK1/LAXgm/vp+jwwuUmN8lYEJJIRC23ET0hl3u26J3DsAhmylscVGSnh2+Si1o+uoJN5myhMME8qD770gSZ5YAhPu/HJyHsnxKLZPVeOu0xqgbyUmg8coMigTNdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by IA1PR11MB9470.namprd11.prod.outlook.com
 (2603:10b6:208:5af::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sat, 12 Dec
 2026 18:49:57 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%5]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 18:49:57 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: "adisveletanlic@proton.me" <adisveletanlic@proton.me>
CC: Johannes Berg <johannes@sipsolutions.net>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH wireless] wifi: iwlwifi: mvm: fix self-deadlock in WoWLAN
 key programming
Thread-Topic: [PATCH wireless] wifi: iwlwifi: mvm: fix self-deadlock in WoWLAN
 key programming
Thread-Index: AQHdTnShPQQaHSanIE2N0kwoaLx90rdaNdmA
Date: Sat, 12 Dec 2026 18:49:57 +0000
Message-ID: <IA3PR11MB7213139394EE01F99DD21EF0E8A3522@IA3PR11MB721313.namprd11.prod.outlook.com>
References: <20260927-main-v1-1-660ffbc9837c@proton.me>
In-Reply-To: <20260927-main-v1-1-660ffbc9837c@proton.me>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|IA1PR11MB9470:EE_
x-ms-office365-filtering-correlation-id: 0485c474-5bb6-4842-5390-08df5880b7f9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|6133799003|261021123027099003|261021135927099003|261021121427099003|3023799007|38070700021|22082099003|18002099003|56012099006|261022075727099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261022115727099003|10067099003;
x-microsoft-antispam-message-info: WOnyrXlVbMugNwpend1GyAvO19Qt2i0YrgyYelxmyjzpusqpKWrePHPzvZh+FnJsHwM21YZ3L+EbVJSg1qzKRzoVYP+ZrJQXsyixX8QrKPkdl98H3Y0d1kImGLhcGABEhsUo+KNF/LWfMof7VHK04bVpNTdtsblpbBh0OmDuEgfjIW1IV5k1gFvYQh1l77oYuy4cuk1lUqZxbx2oUW9HOJ3t3+3Y1M6pLJM5mdZnvMwQ/rcaNEbDGFvfPPUS8kAdMf2I+VKrWGKef4kObvr9HfZbqxHTaM8k6x8kRhyIlPt9FpwS2pnvUdZP7X/eUlIhbrnTymijoM1sDKCCofAl7xrJcrYSPqUSPqxSWsfMonDjj4tEf+yVOaFyOl7GzkOhsn23D/G+bfNdDV42ODqsSU6/l+B1gVv7oGE15ZZrEJ/VtTpzsq79LbP8/rVD1m2FTjEI4g+OdeWFQb2x7skNkHCVbmh0h4IO2+C40iUDE3zaatLktulC6ixupEAA8LlSJk0l8Z7cIACzq2MmPInMKz6DsKhoEKynZkx1y1QgmqOStFj83AhlmeuEgS+KbVdPC8okGs/k5KLeLO8xpJ81EGDsQzGUD0ROZZNJrwZWap1yHIVOn4OV9z3U6VoQgAes4QEZjJk3lFNpaTh6sUrB+dDFOdvBzhf0yddcevxrMu1bvf2YxoomkRAmChDZtGENInMRfD0jRP6rY+RshE9jZIvNpUy8nbuHB6oUpRkV0fk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(6133799003)(261021123027099003)(261021135927099003)(261021121427099003)(3023799007)(38070700021)(22082099003)(18002099003)(56012099006)(261022075727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022115727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NGh1SWY4UjBDRC90eFVGRDJtVW1hUjhQcW1OWDFXbXhCN3JjajF2Znc2Sisz?=
 =?utf-8?B?L0lyNDNOdzFIbUQ5VGVLSGNjOWRlV0dTRTVGYnY4QVZUR3JSUXdEdWtpUTlP?=
 =?utf-8?B?WXEzQmlENEtUK25pY2N0VHlQR0t2RmlzYWQvL1QzdGVxdi9XOEUwaVdydU5O?=
 =?utf-8?B?WDFzcEpoY3YwZDV3dnZvT2NWNndycHJ1YndQazJrbk8rZFB2UlVDYWg2U29o?=
 =?utf-8?B?bUxpNmdIeEUxaFl1bVBMd01GVWc3NmZkNnFVeDF6eTQ1dEQrTGptSHk1Nnpm?=
 =?utf-8?B?OEJmWkN0RnduYzh0VGVQYS9uUlVyT1lXbVdwaUw5L1A0TngwRG8rV09HU3NP?=
 =?utf-8?B?UzRpZUpyUEdrRFJaUFJuWjNvR0RPZDk3cHN4Nk1QdGE0TmZJNVREdm5PbWcv?=
 =?utf-8?B?cEQvOUMwVk44c2hUdzFFNU9RUVJqTWUvbWs0N04xV1FCWThLQmZkcWgrQkFa?=
 =?utf-8?B?R1oyb0VHOFpLaE9uVk9HRkxZZzNOV1ZjRFRrMEVYdndieHFuOEJ0aEFTU3lm?=
 =?utf-8?B?M25ZL3ZXQ25ycmNDTHRTb0JObXBacnVTT2VHa3F2b0J0aFRmUExnR01MOEg1?=
 =?utf-8?B?KzdDc2pyR2ZJOVgway9Ca1lUejFMVUNvamRkOHZ4ZGdsc0prMWR5K1FTNlQw?=
 =?utf-8?B?ZGx1QXpMVGdtUTNZbHpSNjVESm9KTXFmb1hSSUNHSUxSMGdqWlR3MG11a3ZJ?=
 =?utf-8?B?MzBJYU44M3JSdU1BV0o4aDR3c2dlcGU3ZjVYdlJ2L2tudDB0eFZyZ041cTVh?=
 =?utf-8?B?VVhlQmlEaTBDMDZhTHRLRjN4S09OOVNNa3l0Zk1JYm56YmhHRTVwQTk0dTFs?=
 =?utf-8?B?TVRuSmg2OVE4Sm1aUlR0MXRHQ1N5YXViV21ZNlN1WmVkTG9Zdzd0dVFrQi9o?=
 =?utf-8?B?aVFMUGpyWWtBbjFCejBiZFhrZk5NRFo0QUpGMGF2emxkTmN6Mm43WXAyUGZO?=
 =?utf-8?B?SmRHS1g4eWJIZG5qZVdnMFhzVEUyTUV1TFIvNGJtN2dJeDVMOVErTWJpUUNk?=
 =?utf-8?B?Mng1RHo2NEhqaFNKSHRTdzFpVVh2ZlRYbU1jVTdtMlgrYmp3UGpWRkNZMWxJ?=
 =?utf-8?B?K29vNkRmZ0RvbU9ja0tNeDNxRW9MYkJ4NUFJbitUM1NzS1ZjdjhKTWFLcjZZ?=
 =?utf-8?B?UllYVUdTdkRJcnQ4RTBEbktEUHRSWGEyQUJNZlV2N3RneFFRVW03dExld2VQ?=
 =?utf-8?B?ZUtXR2lFT0U2REdQR2ljbk1CMGFVYVdTYVFDSTA2L2gyQUJDODlVckFmbmg4?=
 =?utf-8?B?NDFNN0pNM1hGRGVjSWZtUkN5aUlpMUgvaDRybWQrTTNyY2JoSjRkQURJb21s?=
 =?utf-8?B?a0ZvMlJCcjVtNXdwMy9XWEYyM2NYQXpkSXhpQ1cyell3anhKRlNsUncrZTNG?=
 =?utf-8?B?aHIwV2NJUXdJZUdnWVZKYzVWU0VOUlZUOFpGdzlhL1VLL3dYZERNMktoaHFH?=
 =?utf-8?B?akRUcUdOSXRDQ3VNMjdPS2JlODZsZURBOGpJZjJTYXZHQ2ZRMit0c3N6NnVh?=
 =?utf-8?B?YXVJMjh2YlYzazJMdjVVa0tGMzhNcEpweTVtR29HUTZOeDJyTEdIMDdteCt3?=
 =?utf-8?B?N3BOQ1JTRUl6NXFWQUFwYWlwVjVYRy9NSFYzNUNLWXU2T2tOT3pWcXhhQW1I?=
 =?utf-8?B?TnlFdWNsNE0vM29RZ1FFRmJKdExtNlRqWEhmRU9MQUZYOHJsVGxJOWxsdGhP?=
 =?utf-8?B?Zit6MjFMaHFxcFE4dVcybWhOdXZJbDF5SmlySEVUVG5OZzY5bXRzS2RWSjQ1?=
 =?utf-8?B?VWNJZEszMHRsaWxKRjdxQnlpbXhlRUt0V3U2M0Z5OEtkUk1xN05PSDVYSWNo?=
 =?utf-8?B?eEpFdTU2aEh1d1g4OEM5ZUY2NzE1R0V4a2hvdlpZRU1yYm5ONktYeTBrWUli?=
 =?utf-8?B?WEJTbk5tdzFhR1MvY0FZdmJMcytQcW1DTWJWeFZxcmFiREUvbjRLdnYvbjZh?=
 =?utf-8?B?cFp0Mzd5VjJyTlBjaEhMTGFuMEV6MHRNOU9UOXd2MzU5ZDBXTE9yNEJESE1D?=
 =?utf-8?B?dU5wdG5mZ0lYMHZyOEZ0MmgxVk1COUtSS3gwU2UrRUt6MTR5V0hxcGgzalAv?=
 =?utf-8?B?VDVtOGt6aGhvVTZ4dHkxTXhzK1VyVUh0UFVFNVBUR0VmWlFreXFReXh1SzVk?=
 =?utf-8?B?ZEJqOWZ5SEdqSUVMWFNTNFRwd2Q5OURodjAxR2pLeEdncG85bTA1NXBYSjlj?=
 =?utf-8?B?UkNveUZqdElVdzlVUk9RM2o4VXpubElmc01scW5SM1ZjdjNqejlBb1lVS0tD?=
 =?utf-8?B?cUNqNEovK09kZkZCRGhRS2Z5bG1IY1BtQzVieVE1cVdJWVQvNDkvS0RDRXdv?=
 =?utf-8?B?QnJFdDJqbjJBOWFzQnhmSXFXUVBvY0pCWVV1NWw3YzF6ZjNhMVR1NDVoMXpw?=
 =?utf-8?Q?9vPS2EeqtitVTAls=3D?=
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
X-Exchange-RoutingPolicyChecked: SbazxzBOxIe5kbSuTL9w7dv2k3dHIM5mJ1HxdCj3vIFkFcE97fof8E6MYVVGZAQKVZPFZJwpfoxjcCxin+RWm/16ZhirPhFtu0DD9lHU/K0Cj+uD+sN6ErhVktpd3NLlzAxOyC8GxZ1HVBDoRT3FWAo7cEEkKaV3FURBy/H0m2IpS5OeDOm8NF3j8lOKmlZCteUx3fxnNQ4y+lRKPNMy5/Xi15GvEQG4P8OOHx5btyVHRQSk/7ij+/GHF/yofjNPBnAEwI1782/CH3hxH8a9dlNJRvzkbMV7XYd5s1KOBZTFJE3S+J74YSLBhpR85gUpYGQD6jVH9Y03y+6nnkFOoQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0485c474-5bb6-4842-5390-08df5880b7f9
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 18:49:57.5376
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MSMoOrrRoFpZlvUhOmrECfzVqqzVYEivIPKifz8p8fJOLwUKXoS3LjncfHqeyEV/+ZxckQh2L+jTzG+EQLo8OGzUQu/ZR9UZbIdQIj4tXht5xiyPlZ32mi7XEqPueAMy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9470
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQWRpcyBWZWxldGFubGlj
IHZpYSBCNCBSZWxheQ0KPiA8ZGV2bnVsbCthZGlzdmVsZXRhbmxpYy5wcm90b24ubWVAa2VybmVs
Lm9yZz4NCj4gU2VudDogU3VuZGF5LCBTZXB0ZW1iZXIgMjcsIDIwMjYgMjozOCBQTQ0KPiBUbzog
S29yZW5ibGl0LCBNaXJpYW0gUmFjaGVsIDxtaXJpYW0ucmFjaGVsLmtvcmVuYmxpdEBpbnRlbC5j
b20+DQo+IENjOiBKb2hhbm5lcyBCZXJnIDxqb2hhbm5lc0BzaXBzb2x1dGlvbnMubmV0PjsgbGlu
dXgtd2lyZWxlc3NAdmdlci5rZXJuZWwub3JnOw0KPiBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwu
b3JnOyBzdGFibGVAdmdlci5rZXJuZWwub3JnOyBBZGlzIFZlbGV0YW5saWMNCj4gPGFkaXN2ZWxl
dGFubGljQHByb3Rvbi5tZT4NCj4gU3ViamVjdDogW1BBVENIIHdpcmVsZXNzXSB3aWZpOiBpd2x3
aWZpOiBtdm06IGZpeCBzZWxmLWRlYWRsb2NrIGluIFdvV0xBTiBrZXkNCj4gcHJvZ3JhbW1pbmcN
Cj4gDQo+IEZyb206IEFkaXMgVmVsZXRhbmxpYyA8YWRpc3ZlbGV0YW5saWNAcHJvdG9uLm1lPg0K
PiANCj4gX19pd2xfbXZtX3N1c3BlbmQoKSB0YWtlcyBtdm0tPm11dGV4IGFuZCBob2xkcyBpdCBm
b3IgdGhlIHdob2xlIFdvV0xBTg0KPiBjb25maWd1cmF0aW9uLiBCdXQgb24gZGV2aWNlcyB3aXRo
IGZpcm13YXJlIHRoYXQgaGFzIG5vIHVuaWZpZWQgRDMvRDAgaW1hZ2UNCj4gaXdsX212bV93b3ds
YW5fY29uZmlnX2tleV9wYXJhbXMoKSB0aGVuIGNhbGxzDQo+IGllZWU4MDIxMV9pdGVyX2tleXMo
KSB3aXRoIGl3bF9tdm1fd293bGFuX3Byb2dyYW1fa2V5cygpIGFzIHRoZSBpdGVyYXRvciwNCj4g
YW5kIHRoYXQgaXRlcmF0b3IgdGhlbiB0YWtlcyBtdm0tPm11dGV4IGFnYWluLiBUaGlzIGNhdXNl
cyB0aGUgc3VzcGVuZCB0aHJlYWQNCj4gdG8gYmxvY2sgb24gYSBtdXRleCBpdCBpcyBhbHJlYWR5
IGhvbGRpbmcgYW5kIHN5c3RlbSBzdXNwZW5kIG5ldmVyIGNvbXBsZXRlcy4NCj4gDQo+IFRoaXMg
d2FzIHNlZW4gb24gYW4gSW50ZWwgV2lyZWxlc3MtQUMgMzE2OCAoZmlybXdhcmUgMjkuMGJkODkz
ZjMuMCkgd2hpbGUNCj4gYXNzb2NpYXRlZCB3aXRoIFdvV0xBTiBlbmFibGVkLiBXaXRoIENPTkZJ
R19EUE1fV0FUQ0hET0cgdGhlIHN0dWNrDQo+IHRhc2sgaXM6DQo+IA0KPiAgaWVlZTgwMjExIHBo
eTA6IFBNOiAqKioqIERQTSBkZXZpY2UgdGltZW91dCBhZnRlciAzMCBzZWNvbmRzOyAzMCBzZWNv
bmRzDQo+IHVudGlsIHBhbmljICoqKiogIENhbGwgVHJhY2U6DQo+ICAgPFRBU0s+DQo+ICAgX19z
Y2hlZHVsZSsweDJjYi8weDc0MA0KPiAgIHNjaGVkdWxlKzB4MjcvMHhhMA0KPiAgIHNjaGVkdWxl
X3ByZWVtcHRfZGlzYWJsZWQrMHgxNS8weDMwDQo+ICAgX19tdXRleF9sb2NrLmNvbnN0cHJvcC4w
KzB4NTNhLzB4YTUwDQo+ICAgaXdsX212bV93b3dsYW5fcHJvZ3JhbV9rZXlzKzB4MWExLzB4MjIw
IFtpd2xtdm1dDQo+ICAgaWVlZTgwMjExX2l0ZXJfa2V5cysweDc3LzB4MTYwIFttYWM4MDIxMV0N
Cj4gICBpd2xfbXZtX3dvd2xhbl9jb25maWdfa2V5X3BhcmFtcysweDVmLzB4MzkwIFtpd2xtdm1d
DQo+ICAgaXdsX212bV93b3dsYW5fY29uZmlnLmlzcmEuMCsweDliLzB4MTkwIFtpd2xtdm1dDQo+
ICAgX19pd2xfbXZtX3N1c3BlbmQuaXNyYS4wKzB4MWM3LzB4MzQwIFtpd2xtdm1dDQo+ICAgZHJ2
X3N1c3BlbmQrMHgyNS8weGMwIFttYWM4MDIxMV0NCj4gICBfX2llZWU4MDIxMV9zdXNwZW5kKzB4
MWQyLzB4MzAwIFttYWM4MDIxMV0NCj4gICByZGV2X3N1c3BlbmQrMHgyNS8weGUwIFtjZmc4MDIx
MV0NCj4gICB3aXBoeV9zdXNwZW5kKzB4OTUvMHgxODAgW2NmZzgwMjExXQ0KPiAgIGRwbV9ydW5f
Y2FsbGJhY2srMHg0YS8weDE0MA0KPiAgIGRldmljZV9zdXNwZW5kKzB4MjEyLzB4NTMwDQo+ICAg
YXN5bmNfc3VzcGVuZCsweDIxLzB4MzANCj4gICBhc3luY19ydW5fZW50cnlfZm4rMHgzNC8weDEz
MA0KPiAgIHByb2Nlc3Nfb25lX3dvcmsrMHgxOTIvMHgzNTANCj4gICB3b3JrZXJfdGhyZWFkKzB4
MTk2LzB4MzAwDQo+ICAga3RocmVhZCsweGZjLzB4MjQwDQo+ICAgcmV0X2Zyb21fZm9yaysweDE1
My8weDE3MA0KPiAgIHJldF9mcm9tX2ZvcmtfYXNtKzB4MWEvMHgzMA0KPiAgIDwvVEFTSz4NCj4g
DQo+IEFueSBvdGhlciBkZXZpY2VzIHRha2luZyBydG5sX2xvY2sgaW4gdGhlaXIgc3VzcGVuZCBj
YWxsYmFjayBibG9jayBiZWhpbmQgaXQgYXMNCj4gd2VsbC4gVGhlIGl0ZXJhdG9yIGlzIG9ubHkg
Y2FsbGVkIGZyb20gdGhpcyBwYXRoLCBhbmQgdGhlIG11dGV4IGlzIGFsd2F5cyBoZWxkIHRoZXJl
Lg0KPiBSZW1vdmUgdGhlIGlubmVyIGxvY2svdW5sb2NrIHBhaXJzIGFuZCBhc3NlcnQgdGhhdCB0
aGUgbXV0ZXggaXMgaGVsZCBpbnN0ZWFkLiBUaGUNCj4gb3RoZXIga2V5IGl0ZXJhdG9ycyB1c2Vk
IGZvcg0KPiBEMyBkb24ndCB0YWtlIHRoZSBtdXRleCwgc28gcmVzdW1lIGlzIG5vdCBhZmZlY3Rl
ZC4NCj4gDQo+IENvbW1pdCA2YmE0MGNkM2E5OWIgKCJ3aWZpOiBpd2x3aWZpOiBtdm06IGQzOiBh
dm9pZCBpbnRlcm1lZGlhdGUvZWFybHkgbXV0ZXgNCj4gdW5sb2NrIikgcmVtb3ZlZCB0aGUgdW5s
b2NrL3JlbG9jayBhcm91bmQNCj4gaXdsX212bV93b3dsYW5fY29uZmlnX2tleV9wYXJhbXMoKSBi
dXQgbGVmdCB0aGUgbG9ja2luZyBpbnNpZGUgdGhlIGl0ZXJhdG9yLg0KPiANCj4gVGhpcyB3YXMg
dGVzdGVkIG9uIHRoZSAzMTY4IHdpdGggV29XTEFOIGVuYWJsZWQ6IHBtX3Rlc3Q9ZGV2aWNlcyBh
bmQgYSByZWFsDQo+IFMzIHN1c3BlbmQvcmVzdW1lIGN5Y2xlIGJvdGggY29tcGxldGUsIGFuZCB0
aGUgY29ubmVjdGlvbiBjb21lcyBiYWNrIGFmdGVyDQo+IHJlc3VtZS4NCj4gDQo+IEZpeGVzOiA2
YmE0MGNkM2E5OWIgKCJ3aWZpOiBpd2x3aWZpOiBtdm06IGQzOiBhdm9pZCBpbnRlcm1lZGlhdGUv
ZWFybHkgbXV0ZXgNCj4gdW5sb2NrIikNCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4g
U2lnbmVkLW9mZi1ieTogQWRpcyBWZWxldGFubGljIDxhZGlzdmVsZXRhbmxpY0Bwcm90b24ubWU+
DQo+IC0tLQ0KPiAgZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9tdm0vZDMuYyB8
IDEwICsrKystLS0tLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDYgZGVs
ZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwv
aXdsd2lmaS9tdm0vZDMuYw0KPiBiL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkv
bXZtL2QzLmMNCj4gaW5kZXggNmIxMWZhMzJlYTVjLi4wMmIzYWJiNDcyNTMgMTAwNjQ0DQo+IC0t
LSBhL2RyaXZlcnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbXZtL2QzLmMNCj4gKysrIGIv
ZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9tdm0vZDMuYw0KPiBAQCAtMTE3LDYg
KzExNyw4IEBAIHN0YXRpYyB2b2lkIGl3bF9tdm1fd293bGFuX3Byb2dyYW1fa2V5cyhzdHJ1Y3QN
Cj4gaWVlZTgwMjExX2h3ICpodywNCj4gIAlzdHJ1Y3Qgd293bGFuX2tleV9yZXByb2dyYW1fZGF0
YSAqZGF0YSA9IF9kYXRhOw0KPiAgCWludCByZXQ7DQo+IA0KPiArCWxvY2tkZXBfYXNzZXJ0X2hl
bGQoJm12bS0+bXV0ZXgpOw0KPiArDQo+ICAJc3dpdGNoIChrZXktPmNpcGhlcikgew0KPiAgCWNh
c2UgV0xBTl9DSVBIRVJfU1VJVEVfV0VQNDA6DQo+ICAJY2FzZSBXTEFOX0NJUEhFUl9TVUlURV9X
RVAxMDQ6IHsgLyogaGFjayBpdCBmb3Igbm93ICovIEBAIC0xNTAsNw0KPiArMTUyLDYgQEAgc3Rh
dGljIHZvaWQgaXdsX212bV93b3dsYW5fcHJvZ3JhbV9rZXlzKHN0cnVjdCBpZWVlODAyMTFfaHcN
Cj4gKmh3LA0KPiAgCQkJd2VwX2tleS0+a2V5X29mZnNldCA9IGRhdGEtPndlcF9rZXlfaWR4Ow0K
PiAgCQl9DQo+IA0KPiAtCQltdXRleF9sb2NrKCZtdm0tPm11dGV4KTsNCj4gIAkJcmV0ID0gaXds
X212bV9zZW5kX2NtZF9wZHUobXZtLCBXRVBfS0VZLCAwLA0KPiAgCQkJCQkgICBfX3N0cnVjdF9z
aXplKHdrYyksIHdrYyk7DQo+ICAJCWRhdGEtPmVycm9yID0gcmV0ICE9IDA7DQo+IEBAIC0xNTks
NyArMTYwLDYgQEAgc3RhdGljIHZvaWQgaXdsX212bV93b3dsYW5fcHJvZ3JhbV9rZXlzKHN0cnVj
dA0KPiBpZWVlODAyMTFfaHcgKmh3LA0KPiAgCQltdm0tPnB0a19pY3ZsZW4gPSBrZXktPmljdl9s
ZW47DQo+ICAJCW12bS0+Z3RrX2l2bGVuID0ga2V5LT5pdl9sZW47DQo+ICAJCW12bS0+Z3RrX2lj
dmxlbiA9IGtleS0+aWN2X2xlbjsNCj4gLQkJbXV0ZXhfdW5sb2NrKCZtdm0tPm11dGV4KTsNCj4g
DQo+ICAJCS8qIGRvbid0IHVwbG9hZCBrZXkgYWdhaW4gKi8NCj4gIAkJcmV0dXJuOw0KPiBAQCAt
MTg2LDcgKzE4Niw2IEBAIHN0YXRpYyB2b2lkIGl3bF9tdm1fd293bGFuX3Byb2dyYW1fa2V5cyhz
dHJ1Y3QNCj4gaWVlZTgwMjExX2h3ICpodywNCj4gIAkJYnJlYWs7DQo+ICAJfQ0KPiANCj4gLQlt
dXRleF9sb2NrKCZtdm0tPm11dGV4KTsNCj4gIAkvKg0KPiAgCSAqIFRoZSBEMyBmaXJtd2FyZSBo
YXJkY29kZXMgdGhlIGtleSBvZmZzZXQgMCBhcyB0aGUga2V5IGl0DQo+ICAJICogdXNlcyB0byB0
cmFuc21pdCBwYWNrZXRzIHRvIHRoZSBBUCwgaS5lLiB0aGUgUFRLLg0KPiBAQCAtMjA2LDcgKzIw
NSw2IEBAIHN0YXRpYyB2b2lkIGl3bF9tdm1fd293bGFuX3Byb2dyYW1fa2V5cyhzdHJ1Y3QNCj4g
aWVlZTgwMjExX2h3ICpodywNCj4gIAkJbXZtLT5ndGtfaWN2bGVuID0ga2V5LT5pY3ZfbGVuOw0K
PiAgCQlyZXQgPSBpd2xfbXZtX3NldF9zdGFfa2V5KG12bSwgdmlmLCBzdGEsIGtleSwgMSk7DQo+
ICAJfQ0KPiAtCW11dGV4X3VubG9jaygmbXZtLT5tdXRleCk7DQo+ICAJZGF0YS0+ZXJyb3IgPSBy
ZXQgIT0gMDsNCj4gIH0NCj4gDQo+IEBAIC0xMDEyLDggKzEwMTAsOCBAQCBzdGF0aWMgaW50IGl3
bF9tdm1fd293bGFuX2NvbmZpZ19rZXlfcGFyYW1zKHN0cnVjdA0KPiBpd2xfbXZtICptdm0sDQo+
ICAJCS8qDQo+ICAJCSAqIE5vdGUgdGhhdCBjdXJyZW50bHkgd2UgZG9uJ3QgdXNlIENNRF9BU1lO
QyBpbiB0aGUgaXRlcmF0b3IuDQo+ICAJCSAqIEluIGNhc2Ugb2Yga2V5X2RhdGEuY29uZmlndXJl
X2tleXMsIGFsbCB0aGUgY29uZmlndXJlZA0KPiAtCQkgKiBjb21tYW5kcyBhcmUgU1lOQywgYW5k
IGl3bF9tdm1fd293bGFuX3Byb2dyYW1fa2V5cygpDQo+IHdpbGwNCj4gLQkJICogdGFrZSBjYXJl
IG9mIGxvY2tpbmcvdW5sb2NraW5nIG12bS0+bXV0ZXguDQo+ICsJCSAqIGNvbW1hbmRzIGFyZSBT
WU5DIGFuZCBydW4gdW5kZXIgbXZtLT5tdXRleCwgd2hpY2ggdGhlDQo+ICsJCSAqIGNhbGxlciBo
b2xkcy4NCj4gIAkJICovDQo+ICAJCWllZWU4MDIxMV9pdGVyX2tleXMobXZtLT5odywgdmlmLA0K
PiBpd2xfbXZtX3dvd2xhbl9wcm9ncmFtX2tleXMsDQo+ICAJCQkJICAgICZrZXlfZGF0YSk7DQo+
IA0KPiAtLS0NCj4gYmFzZS1jb21taXQ6IDI0NDVlODNhNDM0YTE5NjRlNTc0Zjc5MmJkNGI4ZTky
MWNiOWQ1NGQNCj4gY2hhbmdlLWlkOiAyMDI2MDkyNy1tYWluLWI2YTUzZWQ0MzljMQ0KPiANCj4g
QmVzdCByZWdhcmRzLA0KPiAtLQ0KPiBBZGlzIFZlbGV0YW5saWMgPGFkaXN2ZWxldGFubGljQHBy
b3Rvbi5tZT4NCj4gDQoNCkhpIEFkaXMNClRoYW5rcyBmb3IgdGhlIHJlcG9ydCBhbmQgcGF0Y2gu
DQpBcHBsaWVkLg0KDQo=
