Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666634;
	b=ZCbpq16mrYdzb+47DsAJspJL1g4r+Xtp83aSoKTZQFCIBJxyg1nRHqDEDmGk2yFaV4pp
	 Du0I/1qXMYNr3v9euMk0mdUd8aTDMBD2mN9oMJdBEB2Hui8pE+Fs7/GsbUJWNbhjgVzbq
	 rgCpi2gIfHDTpXFHZxuXvRo20Oc8hIvGhWBlCPOOa1BW7sL/e2qvxRWAlOMapvrxNNnnN
	 egfZA1h2VVGMYT7vjkBgA14vki9ctXIbUtCiYgQSq6O5F8NLzBd5qIuScfXW8wJWfA88o
	 OPsy0tmEkoB6XtcFMJMiuzNn2rq3EFkr+lAzYl4/L0b87DPi+M0ppAoZg6UQ4AOEI0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666634;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=vu8hgxPjfb8eXEmESsvmB5Nm1COqvJw079uymDxeOxg=;
	b=K/pZr4lCr/ZxeXi53v4ly61KhajPwO4YoJHukHB2UPRI07sXJVrJ1tiCASL0IaaaiDxC
	 BybFhoqm8Dp7ROeGCD7ZCU8NMupfqQg1W0MMaVh45ksApppMr+99uXrayuUdYpJq7DaKw
	 RVrrg/A9f5DB61x0HCT6RfKKRmhfBQwMMbH1t+vL3LNf45ocMoFaaX+qp4mpPMstp25c9
	 ITWUrPXWO5JhRr9LYDTWcEAnsWOzlQjN4flp98MdEMEea8xnUmxKgynQyWKClW/GY+3qS
	 0Ing00iJoZI4tkwuvGGskYoM80RQWDAaL1X1peKCA2/xP+h0/AFsR1OMevVVDh1SO1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F+cy9Y0I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7880C606A330
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 18:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7880C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F+cy9Y0I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796666633; x=1828202633;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=vu8hgxPjfb8eXEmESsvmB5Nm1COqvJw079uymDxeOxg=;
  b=F+cy9Y0ITNnjzVKIRpRO70uxS3UbXzD/6gIrFX0OTn5J4fZLB4YeIGtK
   /yuqrYfuQSu1LFku3jqTznslXl3YOOqFBvlt6/LNYZn4iLpSbfSKnDsOu
   ZvTcejwLkKkcIk9D3eXU9Y3umWvwVvP+x85qecTCKE9fk1r2PMOKPtHyQ
   44T7vxMRiDIXVp4RlPEebtLqN/Qyo7g7rcDq9nLp0Z/fjOvTJmfjgT4sA
   8pFtsJoJGubTM/hWeOh0K6hR0pOTiLT13ZA9Q1H7Pak4gmqLT7M7bTAAM
   c/pYCAQnLRPPh0vxsmGipBoO815hOrV9z1bqCBcTsTO9+eLZbR30ihK+Z
   A==;
X-CSE-ConnectionGUID: HS3C2BH2SC2IhJWRKL7lzw==
X-CSE-MsgGUID: 0hO6+nLVTZGxiLMKp+GyFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5452185"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5452185"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:03:52 -0800
X-CSE-ConnectionGUID: TRhwxPrEQRu26v1/2Gk0ew==
X-CSE-MsgGUID: kz+gR3FhS2aORtLN5yq91A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16404473"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:03:52 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:03:51 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 10:03:51 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.39)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:03:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NGXED4qDV2C4xnnB0WtDzaIIt6yXB35talNBNTSJXJQd5OsDzegtI4ShkzTFHY6vHuqQZ0UdKBPZqbLA9v14oBR1PGLksuPzV9yP+r6fLECyvT0tamcnDqbv1e/CxEBZ8mUTJ8sx9Pi9pJNVOqli4fbHgzx7PrfE/c+Esztx6RTEI9SD8k+HChMzSMFpJG4crSjZ5RLMvzxwo+zVssQrvjNQzUF6990U2mjEDJCXUWuUHedu+wsP9eI+nNtSc4R3XCGOAd7KYgrdBk6KZXtMxlmyRdvYkdR/ugRQ+oL4SRQmZInhsI6L2393c/YCTA/MUKJBp84bbJvXC0p8T9a51Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vu8hgxPjfb8eXEmESsvmB5Nm1COqvJw079uymDxeOxg=;
 b=qeGL7BdJCawvfElaUZvPn/MwBptjqO6U1IjyoGdnIf+ixPTtemG51LIehDy9BWoTffbg8J1/FfjNLYuZZJPTP94S5uN2DhwG0v9d9rJ6vapqRjhC9py01jRt4MU+5G23H9ykqFjFwES2zqLCO7CpmaGCV/o4Av4R2vMw0xRzigeLk823Ge/huzdtve3W0pz/ySh+MccrWcyAT174NMnFUpJVzuBRfwIx07Uh/RSsUGlwAvyHupBn6FWXyxvVqyZaGn9AxQ6LqibAYDXcTWMUJEKh62XUQCzqqHxRlInMVSTRQwt1fPz5HqQKDMkR+yhTSRVCvBjjcysKoLFmgx1Bxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by CH3PR11MB7938.namprd11.prod.outlook.com
 (2603:10b6:610:12f::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 18:03:47 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:03:47 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "nik.borisov@suse.com" <nik.borisov@suse.com>, "x86@kernel.org"
	<x86@kernel.org>
CC: "mingo@kernel.org" <mingo@kernel.org>, "kees@kernel.org"
	<kees@kernel.org>, "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"Annapurve, Vishal" <vannapurve@google.com>, "suzuki.poulose@arm.com"
	<suzuki.poulose@arm.com>, "naveen@kernel.org" <naveen@kernel.org>,
	"arnd@arndb.de" <arnd@arndb.de>, "mpe@ellerman.id.au" <mpe@ellerman.id.au>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Thread-Topic: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Thread-Index: AQHdg07rMHf1M4I+n0urRnOpz6rz0rdL78sAgAVmnoCAAI2SgA==
Date: Mon, 7 Dec 2026 18:03:47 +0000
Message-ID: <b5704f54b9bc9e2e7c5222b37a045f127e5a093f.camel@intel.com>
References: <20261130120003.136771-1-nik.borisov@suse.com>
	 <72e1cc61ffc87dbae62a56681803af0b6c1ccc4a.camel@intel.com>
	 <56acde72-5432-463a-ac88-e8ccb9630c2a@suse.com>
In-Reply-To: <56acde72-5432-463a-ac88-e8ccb9630c2a@suse.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|CH3PR11MB7938:EE_
x-ms-office365-filtering-correlation-id: 3cef586a-172f-4435-4942-08df548c70c5
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|11063799006|4143699003|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|38070700021|22082099003;
x-microsoft-antispam-message-info: naJiF8+NL5SPnocfv7Bv9ndOXFc5sDB60pxHPin0BYPwyYZYNXyLy6XG8nghiFrKgTkqFqtTDkVYpdSb/7jYrufbJDsphh2zfbjeUycFsOLOU/SQ+HmYz7kIonw9TFl1kICcCTUT2Utx86c0w/bm3phIS/q2GzIlKnj82kVUZnQHGj2nidePJX97d1v4VO0e1563hL8532mfXqgi6oo6wgo5KYLsN6jf6PmTDjvK8FTBmxEtfaF2yds2gSEiE9pRUd+1jYEDegzSwqQ+Thx/6qX/ApkH8oU739RTHkiJi1Z4Ri1hbV/1zcgc0CG+hKxGzcJs2rZINNUBL/dcH+/p4VEwVasPMQM6aIO1wzjcYQET/0AvDCWC6TkoCDPWN2D566i3ehck2gfABhJLfoKbOuz58s0vsHEkB1s9wVPcRxPFyw72GI86+LB01tVueHM6sVvm5ofDDaUP2tl+DAO1dcmC7ktjMoNNhXM9+LeC4b4fuy971Dp1WZuMxNvCZ1P8NoUEeiQJI3JdlqAp6QlQXQBYSNwLCz/X2Z8P73y4qw59bmyEQs2yrRmy7iJhNSvlsj7lb7rbJIEoLBzT0DhksCk73zLl1MG8J6zmtQeP4lGrUdrJ19j1EfzI54bUFGYSVJ1kxdex+ZzW2J66Iu61GbQbh2NB/taRW1HxaQ7B1YXi9CDYGHWWWft3/ju9MYYXFEmPMQbdchloMwetEmnJl9gkbwez/+osxwYp/kD3LXE=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(11063799006)(4143699003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(38070700021)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dWtYcm4rKzRUa1FNRWNFR1FhT2VQNkxJL2d0eE9DQnhRWnprYUFXbmRCRW1J?=
 =?utf-8?B?VTBIUzV0ZEwxR1VJbTR2YlBYa1N0NHVuSktSTzBMUkpFTXFkeEtCczl1V1FT?=
 =?utf-8?B?OTBvM1FiVTNTQkc5ZXRxRUFLSzd1YjNOcFJ6OWNWeTI2UkVPOUxJM2FuZzNC?=
 =?utf-8?B?dlVmeFA4SzM1RGRtdW9vcy83am1ZNlVUZi9yY2x0U0JBTFNZRW5UQytBa2Ey?=
 =?utf-8?B?UGZaTlNreENzdEtmdWZZWE1sNW5oN1JmTTNJSmY0SlVaWE51djkwMm1DTEQ5?=
 =?utf-8?B?VUZjOWxOeWdsU05Nai9vd1pCVER2bWduQ29yOUdQa2drMkt6QXV6bFhpTjJa?=
 =?utf-8?B?cWJiUE9KU0ZucENHSXllUmNWdUMvMmNhL1BGM1pUdzNLT0NUY1owWWowbmZB?=
 =?utf-8?B?cHNEbjVrRlVTWnlNMEZPeDloTEhpYmk2dmxyaXB6c0JFQWsyQzFVUXJKazNM?=
 =?utf-8?B?MWFWamdBNFdKWDlvSWV6S1IvaWJ1YzRRa2t6NW14YjB3eEpwMFViVVlSejBD?=
 =?utf-8?B?bi8vcTR5Q1E5R29OcHNrQndYejRBdnphdFhiVzJlVklSSWlKc1dId2F6cHNJ?=
 =?utf-8?B?b0JoQk4zQ3NSUmp3UmdMOHlTSkhqY1lKaStRVjc2VHd6d1Y2clBOTVdBUExH?=
 =?utf-8?B?VkZGOC8ySzkwTDVDMUpRVGtqeVVBSWRScFRJMDZmeU5LQmZoQ0N0VTE1RmJy?=
 =?utf-8?B?SUtCbTNFdWhGcklwWk9lRWhlak5jSElhcVlnZjlseDZQK0c2VXVNRGN2ZkN1?=
 =?utf-8?B?YVk4VndNejNYeUV3Vm95Mmx6aVpGYzZST3Z6M1Y2QStWaWczbzRHZkJCcXN3?=
 =?utf-8?B?MGI5cENCN0xPWTlYME9uT2ZLTE9Ja2hLOHVMTmtUaWg3b3RnUDFRN3BpQndJ?=
 =?utf-8?B?MXBhYkFsSDEybys0SDl0eWZjUTBSSzFhUjNOSE55U2RSRnQwV2c1anRFV1VW?=
 =?utf-8?B?VTdxRDdabHRWUUlPRUhrSGFCeEpRclN5aXpEd0c1dS83cnB0Nm5YTEkvRksw?=
 =?utf-8?B?d2hUUHZYRjFqT1hnb2pDWEVVSEdLS2pvbE13bEd4Ykp3NzNvOXlIQUtocTJY?=
 =?utf-8?B?bkR4Tlg5aTdKcXFwdEVSUFlOcmhNVlNOMkhiMTVuZ2RoM0duVk53SDA1bUlC?=
 =?utf-8?B?TFFIcFdjL2RjSEZxSmc4RkpKSEc1anFLYjI1eHprZCs2L3FxZTIveU1hRVFo?=
 =?utf-8?B?UnV3MVQrZDlrV3g0OFFnc3hKNVdDQ0hINDhlS0tRWkJLbEtBSjlHZFJjVDJT?=
 =?utf-8?B?ODlMcG52dlp0cUtvbzZrenVXWlN4SnRMdWhtYk5MNk1wcVNKR0hMQWRGbTlT?=
 =?utf-8?B?SEVYZFE1bjFmQndBQXBvVnErTFp4dVVOQzdWZ2ovSDdtMEZoNHVDSDdYQkE1?=
 =?utf-8?B?TFNZLy85dndLbTJhMUp0TlVWRW9SNTBPSDlWb0JHNWorVllwenNtTWwxdkxn?=
 =?utf-8?B?Y2NoQ3RvdER2elJHd3JKdU93SVQ5VUpCRzduWnBJTlh5UnFTakdFQWJsdUQy?=
 =?utf-8?B?Ull1ZDNoSjloRkovUTd6RDJCZzBQa3c5ZlNpK2JmcVNlaWxnNnRNY2VOUjJM?=
 =?utf-8?B?bGhyNGtTZW5FbFNERS82T3BGVVk1V21GQmpFVFJQM3h6VE9PUjkrcno2VW9p?=
 =?utf-8?B?L0NNWHoyZEhqdVpMZE82ZTJNbGVNQ2YwWjNmblpuSTJxcUhPdlo5VGN2bmp0?=
 =?utf-8?B?RDJGQkVDb3NyamkzeWFNM21EdEtaUW14VEhrWHhBelFpU2VFU3BlUGhoTDAr?=
 =?utf-8?B?VjJuUVlYOUlCWkxBL1UxZHNraStHVmpxS2k1ODQxdGRFSTJXSzh4Y3ZvMWhW?=
 =?utf-8?B?WEtGSURyQXZXTHl5L1hQaG01YmdBZ1FSc0xYZzFiN0FUNnY2U2NrOHdXejZ0?=
 =?utf-8?B?WmR1T0tIZGd2NVFsWk1kK0RxTHR0aFNkQXJpRWdRbTlKYW9uU2RnQ3EzY2pB?=
 =?utf-8?B?WHhOcEt5M1Jkc0Z3bUd1Q0Jlc00yb1BnZVpSTngybDg5YU41dzlZTmUrTGxX?=
 =?utf-8?B?K0ZSNk9VR01xSm5LdHVERVVNc3lJejBSam1UaW56NHNqRFRpV3JpNjBhem95?=
 =?utf-8?B?T3p0ajgvclM1MW5FMUM3aVBPNEpLajQzWmZPS0FJUExMRlZNbjRpOTJ1am14?=
 =?utf-8?B?ci90VWVHdUdWOVdsbjhvY2tmeGRXdks3dGFvaU9vNXZqZTBDZy85VHFPZ0hW?=
 =?utf-8?B?djRqb3dkeExoelZWanUxSXFZSzA4dW1CUkREWk15L0RKekVFTk40bzlJN1Ew?=
 =?utf-8?B?OHM5YStjS0tjY1BIQ0NYcUZZaEpnUkh1ZWFuc3JVREZFUkx5YXB3UmgrZTBR?=
 =?utf-8?B?QUdQUC9BWDZhbUthd0RCT3Zac1NXRlZTZUNCVUpvWk56VTdhN1lra2h4bE9I?=
 =?utf-8?Q?RmEmdLP23NDlmvZk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8FD8AF402127E449BDC4C2E68A240C2C@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: mIIdIpDNysA+HeDTjQWt6uIkGW4jkaGX/hDn5SYVcubHG6H5q9GK0lOXQJiEblX5FL6a4hCIOO78snacH08kJw6phZ10+xCix449cUmYIeL58quZ/F04dmxInTCfPbrc3i08U3M2jyugymWZuURvWyA+Zlf9QcgK54zjKY95lChAUDFR5TIJ6FY7o/9R92LPOWIiLeS2fxG3LLSgWjR6t2fnMUSrEDJ0+Xwon0ZPMNEjgfeXtYWyMtaN82TcBH0/kAKIpkH4lPRwTYcEsl6OTpdFy+SM09A80h/8xCZO8FZfBmOe0tD64gmy9vvn53u9BD2IrV2HYBFnhuxqNiv2iw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3cef586a-172f-4435-4942-08df548c70c5
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 18:03:47.4012
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gQ9271AWwp1Wo2SXNdYqSra+KycKW+8tmpaT0L4J49cnYm2m06PlEVd+WFwk7lmDBWdEIl3KnUg3f6sDe0Qj5pN11U+5Isoh6ug80oPB0FA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7938
X-OriginatorOrg: intel.com

T24gTW9uLCAyMDI2LTEyLTA3IGF0IDExOjM3ICswMjAwLCBOaWtvbGF5IEJvcmlzb3Ygd3JvdGU6
DQo+IA0KPiBPbiA0LjEyLjI2INCzLiAxOjA4INGHLiwgRWRnZWNvbWJlLCBSaWNrIFAgd3JvdGU6
DQo+IDxzbmlwPg0KPiANCj4gPiANCj4gPiBBdCBhIGhpZ2ggbGV2ZWwgdGhlIGhpc3Rvcnkgb2Yg
L2Rldi9tZW0sIGlzIHRoYXQgdmFyaW91cyBpc3N1ZXMgd2VyZSBmb3VuZC4gVG8NCj4gPiBwcmV2
ZW50IGJyZWFraW5nIHVzZXJzcGFjZSB0aGV5IHdlcmUgZml4ZWQgYmVoaW5kIG9wdGlvbmFsIEtj
b25maWcgb3B0aW9ucywNCj4gPiB3aGljaCBiZWNhbWUga2luZCBvZiB0aGUgZGVmYXVsdCBjb25m
aWcgb3ZlciB0aW1lLiBSaWdodD8gTm93IGFub3RoZXIgaXNzdWUgd2FzDQo+ID4gZm91bmQgd2l0
aCB0aGUgQklPUyByYW5nZSBhbmQgbW1hcCgpLiBUaGUgcHJvcG9zYWwgaGVyZSBpcyB0byByZW1v
dmUgdGhlDQo+ID4gL2Rldi9tZW0gYWx0b2dldGhlciBmb3IgY29jbyBWTXMsIGluIGEgcG90ZW50
aWFsbHkgYmFja3dhcmQgaW5jb21wYXRpYmxlIHdheQ0KPiA+IChvZmZsaW5lIE5pa29sYXkgc3Vn
Z2VzdGVkIHRoaXMgaXMgbm90IGxpa2VseS4gSSBjYW4gc2VlIGl0KS4gQnV0IHRoaXMgbWFrZXMN
Cj4gPiBjb2NvIHNwZWNpYWwgbWFuZGF0ZWQgYmVoYXZpb3IsIHJlbW92ZXMgcG9zc2libHkgd29y
a2luZyBjYXNlcywgYW5kIGRvZXNuJ3QgZml4DQo+ID4gdGhlIGlzc3VlIGZvciBub24tY29jbyBW
TXMuDQo+ID4gDQo+ID4gV2h5IG5vdCBmaXggdGhlIG1tYXAgaXNzdWUgaW4gdGhlIHNhbWUgd2F5
IGFzIHRoZSBvdGhlciAvZGV2L21lbSBsb2NrZG93bnM/DQo+ID4gDQo+IA0KPiBBY3R1YWxseSwg
dGhlIGlzc3VlIGJlaW5nIGZpeGVkIHdpdGggdGhpcyBwYXRjaCBhcHBsaWVzIG9ubHkgdG8gQ29D
byBzbyANCj4gSSBkb24ndCBzZWUgd2hhdCBub24tY29jbyBwcm9ibGVtcyBhcmUgYmVpbmcgbGVm
dCBvbiB0aGUgdGFibGU/DQoNCkkgZ290IHRoYXQgZnJvbSB0aGlzIHBhcmFncmFwaDoNCiAgIFdo
aWxlIHRoZXJlIGlzIGFuIGV4aXN0aW5nIG1pdGlnYXRpb24gdG8gc2ltdWxhdGUgYW5kIHJlZGly
ZWN0IGFjY2VzcyB0bw0KICAgdGhlIEJJT1MgZGF0YSBhcmVhIHdpdGggU1RSSUNUX0RFVk1FTT15
LCBpdCBpcyBpbnN1ZmZpY2llbnQuDQogICBTcGVjaWZpY2FsbHksIFNUUklDVF9ERVZNRU09eSB0
cmFwcyByZWFkKDIpIGFjY2VzcyB0byB0aGUgQklPUyBkYXRhDQogICBhcmVhLCBhbmQgcmV0dXJu
cyBhIHplcm9lZCBidWZmZXIuICBIb3dldmVyLCBpdCB0dXJucyBvdXQgdGhlIGtlcm5lbA0KICAg
ZmFpbHMgdG8gZW5mb3JjZSB0aGUgc2FtZSB2aWEgbW1hcCgyKSwgYW5kIGEgZGlyZWN0IG1hcHBp
bmcgaXMNCiAgIGVzdGFibGlzaGVkLiBUaGlzIGlzIGEgaG9sZSwgYW5kIHVuZm9ydHVuYXRlbHkg
dXNlcnNwYWNlIGhhcyBsZWFybmVkIHRvDQogICBleHBsb2l0IGl0IFsyXS4NCiAgIA0KRGlkIEkg
bWlzdW5kZXJzdGFuZD8NCg==
