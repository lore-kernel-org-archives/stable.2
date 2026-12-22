Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797937533;
	b=tRnoSicyaej1VcZqX4k0ZuTmHfh+8rk3hGaNok4b9NwKHLHNNrViy72uM/hH01E6iOKv
	 OHUti95ir6Wqbm/Hk+PXWLH3HrY+T8LlHzndab7j7afgDoMNtNW3cX5ofypoKc/ls4PCZ
	 3cRcGSyc12aPCDMEhOHHX6q/UJLJb2IPz+ExBqwQG/6ArTNCnmgD+6RCymacAa/8WGJST
	 AYx3iOS0z42ULEOOqhAkbIyPNH38yoqEd3HNYHkk8WUG7xmlzqPs4uv6Mz7qU+BB9G0Xf
	 opi5c1NqmbnIT+ycOP4LsnLkRqlKr1OWrJYG6OvNV/0KFwkb9DiCvj7YBeyjMsn5WaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937533;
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
	bh=ru+NPfHKsSs6eUoGbGfNf67mV5efBV44/gulIV1ldBQ=;
	b=G2hKH3IiLLCazZK1qto6NqoE7eFBlyKkFvc3B9rWCfO+BJpy0CVYEz+xU+1QF5Yn8If5
	 iDQWshTMUEN0OuspXJWaAs5dGa0NETlAkhL26tsmWW9Vvfrgfp3GmyrAkUWZ4+YtbP2e0
	 x7BUMd9MXu5niIbJIQW3s/ADxnGLCvkxBM5wREUsv4H0kxoQD8KHEvyK6dDZPhcbmLOHe
	 v6lL5I4nY/r/75LaahmAG+fS7hFgn+ncevncoxkE8PzP4yGW313xe3SDgNSLT4ztmnisP
	 TE3YHyGV65YziDa6u0yOwbZDHsDsSMwaK8xcwd362aG4o+D2ius9kIVIMM4edKbhpdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WZcmFuQc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB877606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB877606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WZcmFuQc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797937534; x=1829473534;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ru+NPfHKsSs6eUoGbGfNf67mV5efBV44/gulIV1ldBQ=;
  b=WZcmFuQcpEtGEdnU7wEIThItCignC2At3lAjRpGNQTuui4wGwPLtnEpI
   TWvByxmSpyrYS9RrhgAEzD2fAZJQv5wefs6oNUEd0TRFdSDoD+skTvZT4
   wcbLa99NTZUaj+hZaR4pj3OsVTREQKrft98vh/KMke7a7KtxHPzto7RRf
   +DilsOLQI5mqZOEI0ndeKlKJm5ib0h2SBq35CVFWa97CdPbpIRYwzqEin
   Hs2sv9lTorZB9nr6BqR48NEk03xNe96FpMzh5Lo9xgmxElW3sNsZBYMhl
   Ka7484EZrJkiFz0Bi3aVHOWJ7/q0Rbr9njqfzQXe9d/dRUF4mAGJZaGbq
   g==;
X-CSE-ConnectionGUID: dYPAWebUSoirPtSWJ35G0g==
X-CSE-MsgGUID: z7+mdF0uR32v9Dpg7QStfg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="228630"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="228630"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:05:33 -0800
X-CSE-ConnectionGUID: FhsQdkOCT6Wzt/111FUipA==
X-CSE-MsgGUID: GKp2239GRey7gBQkayzBxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20969600"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 03:05:32 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:05:31 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 03:05:31 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.2) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:05:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NJHMzvAbZB72gYMr4JJQHIxJDa8CW+sMI8wi6A3ZRv5DTxDJFDXW3kh74JxUE5v00x9Sbsidkl0CswhLg2wiC46x6z2D0bl69kfk3lDzPhEyBrIojxrBgX3vzL0L+AhcyztjdoTUQVqHA60tJjiuek+14TR0KSywAtK33HuNNrP/G128zF5IlZLfOG88Fz5lpoRPlMD6mHxL5bsgswtPJeLBRnVKVKGobX9A1lHIZSBOwZ7tzhRKp2jVftfM7ypwl1yRAojsn9DChbz/q5HPazSeJoAYLPil/g/fdNYvhp9rWAL2/PDuf7exTwqrgWPzAPTjitdEUpXA6/NEhyFnjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ru+NPfHKsSs6eUoGbGfNf67mV5efBV44/gulIV1ldBQ=;
 b=MQHXTezJOhNqNnthttTToXsqwJKV5iIQOYs7mBCR6/n1GPgSnjGyVlbh5y8AXdcbytTQ2Shxae+cvSaxx1jWQMM+IrWXA+WwLm0NxjNWjdU+tFYJyATddc4IZeWc9kbygyswAUqSDa5SQ2onopfQmNk1whbx2cfK26ayVEzFxachUlO4kWHBwvfKrM4ij1CX7kh6Q6uv2uimnhFk1V04Q+/zbaYju2KspOuUk5LpsqDlNOv8OkuTP0a8s3V/xKP/iXOpfm4A9mp8LT3aQ4dfy0XZU7aazjT4wN/XYx3rX8j9x4qz3Ph0xxj7Vn5TMulwQAO/wbKJW7ajOhPbn8N9yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by EA8PPF8DD15FF6B.namprd11.prod.outlook.com (2603:10b6:30f:fff5::795) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:05:28 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 11:05:27 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Hogander, Jouni" <jouni.hogander@intel.com>,
	=?utf-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 2/4] drm/i915/psr: Keep planar planes in the selective
 update area
Thread-Topic: [PATCH 2/4] drm/i915/psr: Keep planar planes in the selective
 update area
Thread-Index: AQHdeNVvmvWNajwoDE2jxlKvjgy1DbdpFvQw
Date: Tue, 22 Dec 2026 11:05:27 +0000
Message-ID: <MW4PR11MB6570E9338C6F8943DA0E8EC1EF58A@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261120095541.1325118-1-jouni.hogander@intel.com>
 <20261120095541.1325118-3-jouni.hogander@intel.com>
In-Reply-To: <20261120095541.1325118-3-jouni.hogander@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|EA8PPF8DD15FF6B:EE_
x-ms-office365-filtering-correlation-id: 16150031-59d1-4944-de28-08df601b7c4e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|4143699003|56012099006|11063799006|18002099003|22082099003|10067099003|261022115727099003|261022105027099003|261009223027099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003;
x-microsoft-antispam-message-info: Q0HJfofaowC5eWrjFm/3v044wuFZN+5cpoBP7ysoA1s4a5eRAKUAz/6zbYpkEdRLY0notMxUdjrraxJDC0mPHxnWfjo9zCL+wal5A7UCANLB66HHm9FiZsGvOsmOBRaYuCkbywsTS0/idQNBXZZTqcnr93wzH5v24lH5FK4i2zVoi3y/ZyHIx4Vp+Qy3RNy37wZHrbmpQfaHqx9isitgkebzedoSTDruQUZuRYXFjNzIo3DT0AoO4YW8X8eCimQMNmuu0Cxuz++KmbwBHSOTpmMBp0upCmYKWOfSfX3nj/fsGj0TuT7/6Xne4IYv0NkecwB0anjzJL+WED3axPL/YNN+zYjKxw4zbMMD4UEw2Wsc/3KAg6MTRBudNrHkBttAT8Ewm+J2R+O5ftAYYCKddwpmc6a4IwSAd6n+KEeDwOcpSXpMQ4rdP7pvNUyh0SS8KCuIKv/dBdLdYPy7AXy/dLHhhoepdEpijcA8XX1+Uw56WhpEpKc/k5X7PC4ceQVD78aT2NMfAUcDaultZehxJaeZAtBTW4RoxSEVAye1/HFQZP7tlHiefuAK2PUxQqErsAoueUXEFftk/Q47R+6KgeldrvzMtm4ted0eSysfl8mFOkd/ehogJCpIi4HCbZBwO6zEbdW8qqRggucEPSlp4Ev3litMVhOR4vCVzp6WWlJF6ZXUFFH8ZSW2ahrLrasoVAr7wOMXBk9aWPtOA28dC8nBqQKwCDx/77kzSlOlzcs=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6570.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(10067099003)(261022115727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VkFnVStUdW96ODltMTYwM3hnUVR0d3Y0MW4xTGF1blRKaGFiTE9IaEdkc2Vs?=
 =?utf-8?B?d1VzY1g2MW0rNEdhT3FwRFlwaS9zcWFmUko1M1B1emgwcWdxZ1QxUGQrTjVr?=
 =?utf-8?B?YlJJUDUwN1NaMi9Ed1lOY001clFaU1FhWGx0OHpaRjNWK09ieWNxOTVLK0tn?=
 =?utf-8?B?SVpCcXV3VkhGYXNUM29OQU02aW8vQXhieFJyaDRNTURvZkloSmdaakFUclg0?=
 =?utf-8?B?UStheHU1dm1IVHdqZU1tQUJ4TE96SlhySmwzbmdQWXlKQkM4eWVqdTZKQnk0?=
 =?utf-8?B?VWkyNGFTeFRoYTV5K0FaQTZDajNRWXVCYklPM3hUSTRlWWVzQWwzWThxNEd0?=
 =?utf-8?B?V2hJWjcydHJyTU5tUmtwS1FKdHpOZFhOVnZkTG5Dd3FaR1ZCZDY3Z01Ocm5S?=
 =?utf-8?B?RC9DNXJUWGpueTJ6VmRoUGFXSlI1czM0allCQjIyNVFSem85UlQ4SzViYnBt?=
 =?utf-8?B?MER0S091TGtaaFhQa0ZMaFI3TkRxU2Nwb3BBV1FqWldFeER5YnRjRWE5L2Ja?=
 =?utf-8?B?a2MrcndMdXhxYTdmODJ2TEdnQ2JJYWxjcDVhdDhGYVVFRndBNzI2ckhUbWF4?=
 =?utf-8?B?VkhZM3UxOUdBRDZZMjF4VXNIMW5RTmhMdFdCNVZVNzNiSDI1c1RnL3U1aFJq?=
 =?utf-8?B?dzJXSzVVN244cWwvTWhBS1BPNGlTVGYrZGR2OUQzTVVTKzJzLzRrbE11Sk1t?=
 =?utf-8?B?OFhuMXFacXpERW1scHcreU83ZHkzUzdkZnYrR0dGRGdXQ0FoVWp2UG0rcTV5?=
 =?utf-8?B?VElSYzBPUlFTZ1BXL3VWY3hrWExIMHlmUk5nOUNHWTZNckx3NE44dFZoSks0?=
 =?utf-8?B?SE42cXpodHMvY3NZMXR4YWRIa1BFZERWMXAwL1N2MG9WNUZxRGpCb2tkSVZ6?=
 =?utf-8?B?c1NUWUZ6UFBTRDZvSHQwZDJMTVB4T1pwd3djckVLR2dxNGZNNEFnOXl4d285?=
 =?utf-8?B?U3dkRHBNY01paHFQMGxHa1gwNm1JTTlubWVINWdUS00rYndWWFQ1TnNCUUFT?=
 =?utf-8?B?NW4xOGpEekxsM0szMGs4VmRObE1nL1ZpekxvSDJydkxzOWxYVmtVWEJ4RnhC?=
 =?utf-8?B?VEpNZVRGd0dDeStsblgvM1JQSlZ4MFlISFArUjJXaGMwcm13S0VNdXRva1p0?=
 =?utf-8?B?alAvd3JkWVVCQ2FFUjdQcmQ4Y291MzZRYzBzdVlKZi9kczU1eDZjei9ySkF6?=
 =?utf-8?B?S0NyWUpnc3M3ZkpEdzk5cmlGOFdkd3BveGNRYUlkZkNHdWNWQmwxOHZDS2lh?=
 =?utf-8?B?b1ZzNXlVcHpFSzB0dkEzcnJaWG8vK0cwanVZWkNvMEdTaExUY2FkSEdvUkI3?=
 =?utf-8?B?MlB2SHFxV3ZjUFBFbXZBeHY4SGsvVFhHU0Rwb3RpWjN0eGYwMUJUR1kwcW9B?=
 =?utf-8?B?SU5pMVhEMSswNURKNklWSzg5TkFhTkpHZnkzejdCaFRJdzBjbWZnc1BpV21x?=
 =?utf-8?B?OXdORmpkLzQxNFlycUpMRE54UTRzVkxNcEcyNk81MDBYUmlzcEI1RVpmaGM4?=
 =?utf-8?B?eDZ3WXJmL0NHUnpwa2U2Zy9GOXJsVDdIQnl3RUpzVzJ3cE1xZ0svVFNwRGUy?=
 =?utf-8?B?ei9TWkU4S0l3RkduY1NsOE1BaVVqTWFVWVpEdzlYV0VQNFBxZU54YVQyUzha?=
 =?utf-8?B?K2tITHk0MnJyY2YvUFZkd3JEWndmU1BjOExldGYrV24xalpBNkRSSDFPckM5?=
 =?utf-8?B?Uy9IWktSNUdrM0FrN3A2My9POE9xb0VTcnZ5cjFLd2xUYm1DWHdWWmtzZHBs?=
 =?utf-8?B?enpRV3VJemFGeExZaUhFU0ZsT2dONFFYbmhlODFyM05BWXdONkZ3c0NYRTJr?=
 =?utf-8?B?bWIrZ2hBYnJRWjVDS1ZrYTBFL21hN1Rqb2xSdkIrbDV2RWs4SDdUb1R6dGhT?=
 =?utf-8?B?NndwQXhRQkdLa2c1NWpxWTFVNzRZWjdUcU9XaTNITlhwS1BQSmlUamFUejhL?=
 =?utf-8?B?bEF5QUhEMVhnUWVjR0FnSnQ3UVNaenlMMXFYTk9SYzdwTC9wQ3BCNThtaUF4?=
 =?utf-8?B?YkgwT0wxZERkT05RTk9uM21zNzdPai80Vnk5dFJ2SkEzWWxwbmlkWlFKangv?=
 =?utf-8?B?R2NuKzdJdDMrYWdma2VEMy96OGs0M1A4Y0JqSGlpWDRidWZxYzBpUnVxK1dK?=
 =?utf-8?B?aU1zcU5Md2ZEdURsMm1UT1ovT1d5QzVOTjhTL3pSdnNnRTQ1YmRsanJHeEM2?=
 =?utf-8?B?RkJDN2JKR3NzQ1I1Q1N5QmxUREN4aklCRC9CSmlUNkhMRnU4bVR2MjZrd2px?=
 =?utf-8?B?MUlpc2FZdko2ZWhyT05OdzlOQkx1eGJGZkFUQVpTZDBZS0JCNUFqV2ptT3Zn?=
 =?utf-8?Q?pGcALL8Lg/UXVunxZE?=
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
X-Exchange-RoutingPolicyChecked: Pc44sY7dQfy5S25BXF5BX/+kvA+ktGprxHOMUsztrNHVTxq+r477Fsl+j6W6Kly1ztyU4vdtSdtBoZVLglAyPaEFjzAHaaY76s+8K+xmqzDzjhZhpEbCHmAEqrU99EpgYjaVAXFjPzYVX+NLzjK5nLW7Wlup0Yh+oXXDR415Y9IbEiSFHzvppP0yu9vNMGnkAIZerStXeeyEcKfg59WDZ3mL+H7TkQgkorGKmR4V5joGUg5w7dHUaAX/ZYLXG+7KKCxVK3tLRkeRC5gOsF53TwXHXsLTNFH0mEOyxD7ofju50JICUCvHY69Ry0yEnh1vpl0GHCpm+P1OBiWryzKkOw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16150031-59d1-4944-de28-08df601b7c4e
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 11:05:27.5718
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Fdfog0BkUN7zeT4Amd8rkIELXwOQBi6GBIuXEGkvGnFqE+XX+235rhr1uN8TL47IIXncQaDWPoSPoXxq8JC+Kw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA8PPF8DD15FF6B
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC1nZnggPGludGVsLWdm
eC1ib3VuY2VzQGxpc3RzLmZyZWVkZXNrdG9wLm9yZz4gT24gQmVoYWxmIE9mIEpvdW5pIEjDtmdh
bmRlcg0KPiBTZW50OiBGcmlkYXksIDIwIE5vdmVtYmVyIDIwMjYgMTEuNTYNCj4gVG86IGludGVs
LWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGludGVsLXhlQGxpc3RzLmZyZWVkZXNrdG9wLm9y
Zw0KPiBDYzogSG9nYW5kZXIsIEpvdW5pIDxqb3VuaS5ob2dhbmRlckBpbnRlbC5jb20+OyBWaWxs
ZSBTeXJqw6Rsw6QgPHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPjsgc3RhYmxlQHZnZXIu
a2VybmVsLm9yZw0KPiBTdWJqZWN0OiBbUEFUQ0ggMi80XSBkcm0vaTkxNS9wc3I6IEtlZXAgcGxh
bmFyIHBsYW5lcyBpbiB0aGUgc2VsZWN0aXZlIHVwZGF0ZSBhcmVhDQo+IA0KPiBUdXJuaW5nIHNl
bGVjdGl2ZSBmZXRjaCBvZmYgYW5kIGJhY2sgb24gZm9yIGEgcGxhbmFyIHBsYW5lIGNvcnJ1cHRz
IGl0DQo+IHdoZW4gaXQgaXMgbm90IGF0IHRoZSB0b3Agb2YgdGhlIHBpcGUuIFRoaXMgaGFwcGVu
cyB3aGVuIHRoZSBzZWxlY3RpdmUNCj4gdXBkYXRlIGFyZWEgc3RvcHMgYW5kIGxhdGVyIGFnYWlu
IHN0YXJ0cyB0byBpbnRlcnNlY3QgdGhlIHBsYW5lLg0KPiANCj4gQXMgYSB3b3JrYXJvdW5kIGV4
dGVuZCB0aGUgc2VsZWN0aXZlIHVwZGF0ZSBhcmVhIHRvIGNvdmVyIHZpc2libGUgcGxhbmFyDQo+
IHBsYW5lcyBmdWxseSwgc28gdGhlaXIgc2VsZWN0aXZlIGZldGNoIHN0YXlzIGVuYWJsZWQuDQo+
IA0KPiBGaXhlczogYTRmNDc3ZTZhYzE3ICgiZHJtL2k5MTUvcHNyOiBBZGQgcHJvcGVyIGhhbmRs
aW5nIGZvciBkaXNhYmxpbmcgc2VsIGZldGNoIGZvciBwbGFuZXMiKQ0KPiBDYzogVmlsbGUgU3ly
asOkbMOkIDx2aWxsZS5zeXJqYWxhQGxpbnV4LmludGVsLmNvbT4NCj4gQ2M6IDxzdGFibGVAdmdl
ci5rZXJuZWwub3JnPiAjIHY2LjgrDQoNClJldmlld2VkLWJ5OiBNaWthIEthaG9sYSA8bWlrYS5r
YWhvbGFAaW50ZWwuY29tPg0KDQo+IFNpZ25lZC1vZmYtYnk6IEpvdW5pIEjDtmdhbmRlciA8am91
bmkuaG9nYW5kZXJAaW50ZWwuY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfcHNyLmMgfCA0MyArKysrKysrKysrKysrKysrKysrKysrKysNCj4gIDEgZmls
ZSBjaGFuZ2VkLCA0MyBpbnNlcnRpb25zKCspDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfcHNyLmMNCj4gaW5kZXggMmM3NTlmOWU4MWZjYS4uMTFlMzE4OTM2MGYyOCAx
MDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0K
PiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+IEBAIC0y
OTI2LDYgKzI5MjYsMzMgQEAgaW50ZWxfcHNyX2FwcGx5X3N1X2FyZWFfd29ya2Fyb3VuZHMoc3Ry
dWN0IGludGVsX2NydGNfc3RhdGUgKmNydGNfc3RhdGUpDQo+ICAJCWludGVsX3Bzcl9hcHBseV9w
cl9saW5rX29uX3N1X3dhKGNydGNfc3RhdGUpOw0KPiAgfQ0KPiANCj4gK3N0YXRpYyBpbnQgcHNy
Ml9zZWxfZmV0Y2hfYWRkX2JpcGxhbmFyX3BsYW5lcyhzdHJ1Y3QgaW50ZWxfYXRvbWljX3N0YXRl
ICpzdGF0ZSwNCj4gKwkJCQkJICAgIHN0cnVjdCBpbnRlbF9jcnRjICpjcnRjKQ0KPiArew0KPiAr
CXN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5ID0gdG9faW50ZWxfZGlzcGxheShzdGF0ZSk7
DQo+ICsJc3RydWN0IGludGVsX3BsYW5lICpwbGFuZTsNCj4gKw0KPiArCWZvcl9lYWNoX2ludGVs
X3BsYW5lX29uX2NydGMoZGlzcGxheS0+ZHJtLCBjcnRjLCBwbGFuZSkgew0KPiArCQljb25zdCBz
dHJ1Y3QgaW50ZWxfcGxhbmVfc3RhdGUgKnBsYW5lX3N0YXRlID0NCj4gKwkJCXRvX2ludGVsX3Bs
YW5lX3N0YXRlKHBsYW5lLT5iYXNlLnN0YXRlKTsNCj4gKwkJc3RydWN0IGludGVsX3BsYW5lICps
aW5rZWQgPSBwbGFuZV9zdGF0ZS0+cGxhbmFyX2xpbmtlZF9wbGFuZTsNCj4gKwkJc3RydWN0IGlu
dGVsX3BsYW5lX3N0YXRlICpuZXdfcGxhbmVfc3RhdGU7DQo+ICsNCj4gKwkJaWYgKCFsaW5rZWQp
DQo+ICsJCQljb250aW51ZTsNCj4gKw0KPiArCQluZXdfcGxhbmVfc3RhdGUgPSBpbnRlbF9hdG9t
aWNfZ2V0X3BsYW5lX3N0YXRlKHN0YXRlLCBwbGFuZSk7DQo+ICsJCWlmIChJU19FUlIobmV3X3Bs
YW5lX3N0YXRlKSkNCj4gKwkJCXJldHVybiBQVFJfRVJSKG5ld19wbGFuZV9zdGF0ZSk7DQo+ICsN
Cj4gKwkJbmV3X3BsYW5lX3N0YXRlID0gaW50ZWxfYXRvbWljX2dldF9wbGFuZV9zdGF0ZShzdGF0
ZSwgbGlua2VkKTsNCj4gKwkJaWYgKElTX0VSUihuZXdfcGxhbmVfc3RhdGUpKQ0KPiArCQkJcmV0
dXJuIFBUUl9FUlIobmV3X3BsYW5lX3N0YXRlKTsNCj4gKwl9DQo+ICsNCj4gKwlyZXR1cm4gMDsN
Cj4gK30NCj4gKw0KPiAgc3RhdGljIHZvaWQgcHNyMl9zZWxfZmV0Y2hfY29tcHV0ZV9zdV9hcmVh
KHN0cnVjdCBpbnRlbF9hdG9taWNfc3RhdGUgKnN0YXRlLA0KPiAgCQkJCQkgICBzdHJ1Y3QgaW50
ZWxfY3J0YyAqY3J0YywNCj4gIAkJCQkJICAgYm9vbCAqZnVsbF91cGRhdGUpDQo+IEBAIC0zMDA4
LDYgKzMwMzUsMTggQEAgc3RhdGljIHZvaWQgcHNyMl9zZWxfZmV0Y2hfY29tcHV0ZV9zdV9hcmVh
KHN0cnVjdCBpbnRlbF9hdG9taWNfc3RhdGUgKnN0YXRlLA0KPiAgCQkJY29udGludWU7DQo+ICAJ
CX0NCj4gDQo+ICsJCS8qDQo+ICsJCSAqIFdvcmsgYXJvdW5kIGNvcnJ1cHRpb24gd2hlbiBzZWxl
Y3RpdmUgZmV0Y2ggaXMgZGlzYWJsZWQgYW5kDQo+ICsJCSAqIHJlLWVuYWJsZWQgZm9yIGJpcGxh
bmFyIHBsYW5lcyBieSBrZWVwaW5nIHRoZW0gZnVsbHkgaW4gdGhlIFNVIGFyZWEuDQo+ICsJCSAq
Lw0KPiArCQlpZiAobmV3X3BsYW5lX3N0YXRlLT51YXBpLnZpc2libGUgJiYgbmV3X3BsYW5lX3N0
YXRlLT5wbGFuYXJfbGlua2VkX3BsYW5lKSB7DQo+ICsJCQlkYW1hZ2VkX2FyZWEueTEgPSBuZXdf
cGxhbmVfc3RhdGUtPnVhcGkuZHN0LnkxOw0KPiArCQkJZGFtYWdlZF9hcmVhLnkyID0gbmV3X3Bs
YW5lX3N0YXRlLT51YXBpLmRzdC55MjsNCj4gKwkJCWNsaXBfYXJlYV91cGRhdGUoJmNydGNfc3Rh
dGUtPnBzcjJfc3VfYXJlYSwgJmRhbWFnZWRfYXJlYSwNCj4gKwkJCQkJICZkaXNwbGF5X2FyZWEp
Ow0KPiArCQkJY29udGludWU7DQo+ICsJCX0NCj4gKw0KPiAgCQlzcmMgPSBkcm1fcGxhbmVfc3Rh
dGVfc3JjKCZuZXdfcGxhbmVfc3RhdGUtPnVhcGkpOw0KPiAgCQlkcm1fcmVjdF9mcF90b19pbnQo
JnNyYywgJnNyYyk7DQo+IA0KPiBAQCAtMzIzMyw2ICszMjcyLDEwIEBAIGludCBpbnRlbF9wc3Iy
X3NlbF9mZXRjaF91cGRhdGUoc3RydWN0IGludGVsX2F0b21pY19zdGF0ZSAqc3RhdGUsDQo+ICAJ
am9pbmVkX3BpcGVzID0gaW50ZWxfY3J0Y19qb2luZWRfcGlwZV9tYXNrKGNydGNfc3RhdGUpOw0K
PiANCj4gIAlmb3JfZWFjaF9pbnRlbF9jcnRjX2luX3BpcGVfbWFzayhkaXNwbGF5LCBqb2luZWRf
Y3J0Yywgam9pbmVkX3BpcGVzKSB7DQo+ICsJCXJldCA9IHBzcjJfc2VsX2ZldGNoX2FkZF9iaXBs
YW5hcl9wbGFuZXMoc3RhdGUsIGpvaW5lZF9jcnRjKTsNCj4gKwkJaWYgKHJldCkNCj4gKwkJCXJl
dHVybiByZXQ7DQo+ICsNCj4gIAkJcHNyMl9zZWxfZmV0Y2hfY29tcHV0ZV9zdV9hcmVhKHN0YXRl
LCBqb2luZWRfY3J0YywgJmZ1bGxfdXBkYXRlKTsNCj4gDQo+ICAJCS8qIE9uZSBwaXBlIGZhbGxp
bmcgYmFjayB0YWtlcyBhbGwgb2YgdGhlbSB3aXRoIGl0LiAqLw0KPiAtLQ0KPiAyLjUzLjANCg0K
