Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438338;
	b=q6tLM57Wz25ZnAd8VxcU1NucR4wk24300ksR9sEK6xxn12perP0YEwaNEAjKnAVnkr6f
	 6szfEeUJYqX2qney8qZMWDlm3MRitQ77zn3vv4ER0e1hh2mKdpKzYefBIUh978XvhIieC
	 V0WaBVB5rtZ3lkUd5UdtgUQSEVUHvpLPN6jiqSTw4+hP4HlWSRiZBy6sJujzreG2Iv5su
	 kqaPmuEVFAW4Q/FVRwb2ZtYsmycPbgfN8up+ikwGG/E2uG1AzPDisTUQs3OrOB0fjFC5E
	 QSxVaXJCoj5tG/T0pHbm/Bz5UbYzkKHDiV+NdhIE6R3e0+klTI20qn2Ielu+aNVCLGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438338;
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
	bh=Zi3Jb4bZjMfXWOcE/MKcG96GDzTHbgxbpHfDgdWmnd8=;
	b=ivnL06Y0GT7jkPjXV72cOrvXhOQXHEh5x6uu42T8thZFQh0iDqJi0UKwnQA6a7CvriEy
	 Gt7qucJkJbyfHg90k+W7RaUbH2XTmC4Tm6Us2LYvlhl/wyV9xLlQ33SxuMQSWsSXwTrD1
	 A5lv3wdfcDY4i4H0HqMf3+i41uq12quoDCq4s6C7FXLqZqebeIPpVK0yXUHZJ54McCACJ
	 HTZb3/S2eaPlalfZZ3HmcJVn/NaKCdd5m+ZrRsr480vfuU+F1DlQKPQ16bek0D/c9yYxF
	 7OJMF/QKC9RE8177l+R7+lkNDDKh6cNcAYl3+TDpE7zpADpLDYoT9EeGYHikiq2ZSYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMcS0cRQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7857D606A31D;
	Wed, 16 Dec 2026 16:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7857D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dMcS0cRQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797438338; x=1828974338;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Zi3Jb4bZjMfXWOcE/MKcG96GDzTHbgxbpHfDgdWmnd8=;
  b=dMcS0cRQ5k8v98fyZkawmWFBcbaZeiJSNLQEP3u4ra6HM4HDiLEKx1mR
   Ki3f85zrwqRydjZ78QDOtBAfJZUPNO0zHekl2RE6yhOZP5Q1Oa8xVXHry
   k9q8Fqp4TZo3XUr61LbsKoDsFSI7WJFJ0nQDT2AZKECVTJjx/b2YeKdtd
   JBtDMbZGScpYduRwed84G5voD+6EK3VyoeZHJrpYsbOYsN6qJ/dgIeMIS
   ESq1NF+iL9UoRhkrnUex+1gNaK1w6Y7vobYduCwawPdRqHC41M4yHbdfO
   WXIfb7LKntKWnLOn96lz0wOA6wQKwPgqwG4zQWT3ytRlpMh6735UkwCik
   g==;
X-CSE-ConnectionGUID: JRY45DFTS4GIvqgnzxeUjQ==
X-CSE-MsgGUID: OF2UJ1RISo+DJkk1PoSzDQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6534069"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6534069"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:25:21 -0800
X-CSE-ConnectionGUID: yWX+py8+RO+FMhM2xk1eNQ==
X-CSE-MsgGUID: 9w2rHcSQS8GDAP//vmi2xg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17498622"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 08:25:20 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 08:25:19 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 08:25:19 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.28) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 08:25:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EmCNn7Gy3g0SqUBPRocTaw5m0xS1AH7jse+50CwZx0ZxxDxMCr38f31w/w91oc8sJ5+M4nhcJ+WS4s9H5hgRDrtaQie2EjIoBOvsiXWQbxgUqT0n2TT4ZmT66XMAkiR7KeYwLqeP39c5toJe+SjMxscu6D+g+k6HSzoLpAq7XjVXaAqSN5Ex/Zm1h+yi4o5yGT/pzu23DMqBsKAw4/t0craA61wrdD6xt8qs7QPJatamjiZGgJfwK981R3lnptCGXqKLWPGwgmDEHksgo7AcevFBuP7uT3cBC8olIv/Oi+KzHiV7jVLz/MSiwjD4eY8KQahRqBSV7RGAkwUEpH7Inw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Zi3Jb4bZjMfXWOcE/MKcG96GDzTHbgxbpHfDgdWmnd8=;
 b=SMw+u4tNSNT35Ajct3BD74o8M7rNwUjdSH4WgvzjZuETZfaHgxRONimxe4LHyxYItg2ex9f+W1TIf8vqgMItuzmc+JllQxjYLh0Xz+BTN+ttB6dcBbB1nJZtzMdb2IJh01TRtJkbfBfWV/e+CKNBP8qYx0mJZNx1QtxwBi+UZmeMFdqGTxg0D8YBB2ztscr07unvsw9NEGfHkvH81ew0qC0yPr8J2h1i8iZC2GNILAqh+kt6Ys8CY+vFdlcwClJrrgnS+jMxRoxeApd+XL6mQ5CKXLbA82O1fhzJIwFDMb7kw9JViioC6QxvhkYKT0QM+MKoJHxXJwu85iv+AFFV3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by PH4PPFEA867D452.namprd11.prod.outlook.com
 (2603:10b6:518:1::e6f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 16 Dec
 2026 16:25:17 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 16:25:17 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: "serafin.leschke@hexagon.com" <serafin.leschke@hexagon.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Oliver Facklam
	<oliver.facklam@hexagon.com>, Markus Staeuble <markus.staeuble@hexagon.com>
Subject: RE: [PATCH wireless] wifi: iwlwifi: mvm: fall back to non-A-MSDU TSO
 when no subframe fits
Thread-Topic: [PATCH wireless] wifi: iwlwifi: mvm: fall back to non-A-MSDU TSO
 when no subframe fits
Thread-Index: AQHdjK3BeuZ73Lc1XEy+DDf5Mk2h4bdf1u8Q
Date: Wed, 16 Dec 2026 16:25:17 +0000
Message-ID: <IA3PR11MB721313F119BEBA322CB7160D3DA35E2@IA3PR11MB721313.namprd11.prod.outlook.com>
References: <20261215-mvm-tso-zero-subframes-v1-1-4b472c8792f8@hexagon.com>
In-Reply-To: <20261215-mvm-tso-zero-subframes-v1-1-4b472c8792f8@hexagon.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|PH4PPFEA867D452:EE_
x-ms-office365-filtering-correlation-id: 043d8485-a903-455a-fcae-08df5b912bf4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|5023799004|11063799006|6133799003|261009223027099003|38070700021|22082099003|18002099003|56012099006|261021121427099003|261028144727099003|261022105027099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|10067099003;
x-microsoft-antispam-message-info: DjlvlBts02VELzPuFMXRrMYXihOEfyGbc3sNFhWZwSiT0XlhzpUGPa/n1xbPSjOxseqZLO47YGB0bak8f8IKjUY97CtQcBcxshHJUtQxjZ3vKe9ycy1EZEia3+LF9+LeOj/+eitT6jpo9J9pBctfH6xD2indwS+CJa+Eq5OCllPf0FvEZwnkUq+gp5wzpuU167BRR7rpHdp6W31mE3J5GAcbGMNuBE8GxEz14WfE3CC8BZ5Tyr9E19eMZAeS88SLWHsugztPgoPopd9N8ZbSra7uN99hRmTFyA1IpyWSSFIkb98iPQpEFNP5cVaU+uOoUMXAnN6gcCeef4jVy6rRqHwz56K0hUpK2OuvbnuepGRQBCWD3z3x9HW8Y2Y+3nD/gv9l1v3jhrlz/7Y55F+SYyIlSOIiFFQ6z/OdUJSSC5GcuSlr9Bk2QCZVZkWbsQBI+rN8nvIBSbbpYUMDtbsjufNtKzbTmSNXqcU0UQ8NQqlm2oJI7Fm48ghmVS7HGTSVi2X/HJdZYJv50teykVBzUeVlA5pz+WibRJKXAFQf4ls09zl0Yaajx3COz7wgu1YO3McyBDNp7QpvJKQif3zsifFOZ3qNldt0FdzrPnPdneLV4mWtV+FrEQR6VF2CIP949CLkGdxxx8eHZy6Si/URQxqagQ0BBI5pLw4Njpk34QPMv0atQiGNslvvjs1lrrFGChUpMH7PKtbCSiVrtqaG/EMfRbK++w/PNsK/aVgNIr0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(6133799003)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(261021121427099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?V0NjNGVrVkh5T2ZsOTMvZ1Q2aERvTFdqOUlyMGNzbDFMeDhEeWlGeEVDQVRs?=
 =?utf-8?B?Q1lrS0pQYktmZGdSakdqN3dIbWdXWnJlbFU5RU9pMnVocnA1OEwySElnamg1?=
 =?utf-8?B?Q0FocHJzenhScVJNN2szOWpxY3cxMHNsTS9IbkFNcVptSWF0U0FYdzBZMWY5?=
 =?utf-8?B?NE1LSi9sdjRZWmloaFBBcFRWb2syVmVVbktlM0swWkZDUzRQek42YTNRWUNp?=
 =?utf-8?B?NyswL3NlU2Rib2ZFeE11RHQ3SWdRdXAxSWIwVW1uYnVpSktkSUlmN2JTNzZN?=
 =?utf-8?B?TzZxL0lFZEZnNTlkQkVmMStkbTgvU1F6VjFWeG14K1BLamhxZEJCZmgxb1U3?=
 =?utf-8?B?L0NhcDQyNytzT3hpUDFocloxbVhxaURLWkkrcisrTjJzcndQUWg1czFrWDJx?=
 =?utf-8?B?amJuTHRTeWk1YytlRVErZEhITzIwM3ZhWkd3SmFYSDFVckQzYVE4RWNvYmdz?=
 =?utf-8?B?enV4ZW9LVDFmT0lwNFJaTGZqZmgxYTJ0Q2srKzgzVXJQOTVpN0srYUh0M1Z0?=
 =?utf-8?B?RzZHYnVObGp2bEt0c1BUNzFSaEo1WDBiZTVhL0JwdWl0cGtFQXJoZDhXS3Z3?=
 =?utf-8?B?QWZZMUFHSFNodWRtQXJwNDFiTFl5bWFoVk9yeW1rVXZqMzJUTDhDd0JGUnVR?=
 =?utf-8?B?NHR0d2hGbjg4QlVncGJsMW50U2F2UXdpOXNwYVdMNnc2MWxVYTE2L1Q5K2VV?=
 =?utf-8?B?RFgyczdKaGxMREZkb0RDQ2VuMk9lcDRTc0dKb3RWZ0ZoMWtSQXNGdmIrNG5a?=
 =?utf-8?B?YXJVSG4rbGxiTC9BVnhDU0pTcjA5L044RlF1TDErUzdybDFSK3JOK1haUkxY?=
 =?utf-8?B?NlVDSDhXMk16TUlMaFRRTFkrdjY3bFY2TWh2N0xVc3piQ0J6RHBQcW05K0dl?=
 =?utf-8?B?T2RmaUtDTWRjRFJtb2lPajRqc1JLbzlZTzRUNUErVFpURi9Bb2N5QVlaL1Fp?=
 =?utf-8?B?TjRaeVZxbzBobmJtcFZWTGI5T1dCNnJaS0U2bGl2Y0wvVXc1bzEzclNqMVhE?=
 =?utf-8?B?Z1VMR2pVM1FoTTZDckdyN1N1ZklLYnlKQ1JyVVAyM28xNG5yM2paQnNOKzIz?=
 =?utf-8?B?ZjBCa21zVWZKdkhCRGZBT3RMTzhlQmlPWnI5ck5iZGlGYXlSK2NYek5WUU0x?=
 =?utf-8?B?MjVybWc2NVFXaE9Jb0NwUmhhSktsMTdGcVNSTDgyUk54NkVEeFVGQmtYRUs4?=
 =?utf-8?B?ZUtlRGZzbUtDMCtKVDlIQy84QWY2RFZYbjczSTd0WEhvUkQ5NUplUm0rc3Aw?=
 =?utf-8?B?L1M5R3BKSWJvRnNqRXZ6VDlVa0lSRXB1a2lGWU1GTlJ0R0R1RUV5YnhhcnJP?=
 =?utf-8?B?bHA5ZWZsYnBBMVdodmFIQmRkdkxPUTFjVnY4RGRxS3IxSi9OWEllTlErbVBV?=
 =?utf-8?B?S3o3b3lIdzlQUkxnNU4yZmlDbzJmbDhPbGRjdUo3S1RITmJnSVlKL0pwY0pW?=
 =?utf-8?B?d29pT3Y4VDVSRTRTY0VtWDFrSHFOQUtLSWJ4VVNESG1mVkRZRjVhOFlLOE5L?=
 =?utf-8?B?czA1VWtvSG9TRlZuQzlmZFNoZlViWE1QVG8rOENxb2k2NzVBQ3RxUTVxZmpU?=
 =?utf-8?B?NmE5djRUY0NLaldIemYzVkRUSktlbXQ4MHhheHdhTkgyT0xZNlhKVUlEZmhE?=
 =?utf-8?B?c2JFRFk4amVCUnJiMkZ1SzZTQTluQ0NYOTBUbWdiQVRZaUN0QUt2WWhnd0Jt?=
 =?utf-8?B?MTZrVDJXRHFrUlpWdHZBUlBxaVU5Tkt4U2hieWlEMGhhQkNqcml3RVBmRnZl?=
 =?utf-8?B?blFVQnhmU3hnVURXdDZHb0xDY2NmUzNFdGJLVWV6OXFQTHA1Y3FJai81Q3FX?=
 =?utf-8?B?cm9tZnI2S1dhb0VrZ2NhZzJUaUxUaUJPZkluQlZaNStZZTc1SEdFYW0wR1JM?=
 =?utf-8?B?MkRDTUhIQk9qck9mYTBHakx4d0NaYUNqRHF2ekEyTC9pNWNRNlFUeEN3YjJ1?=
 =?utf-8?B?cWI2NHNzSmw5cjBWNmNaZ05jOGJhbDBYc0NjSGtpYnVSY2E0YTVNc0g1OUhV?=
 =?utf-8?B?Sy9vSE9CQWowQXpJRGpYUFBaOG1NU1pxb2ZSV2hSc2VTOEdzWVk3KzVFcmxk?=
 =?utf-8?B?ME1aTEJlWis1L25rYTRxanBhcndtOXdsazVXWlNPcEF1NTEwODBsNy8wNm5E?=
 =?utf-8?B?ZGhRb1g4OXl6eHo5NHlGZUtETHNuWDQwNWZhMGw2eDRTMFVWbUxyQUdsMnhk?=
 =?utf-8?B?RXZ1TEZybEw1UWErWEJ5VE56Y2JQRkhqOTVaR3VNRDJOb2VmcHY0VlNaellT?=
 =?utf-8?B?bjdTbG96YVRPSi9Obng4TUZXZUhkQUNtNFExUWlTdUkzelo4bXNRY2V3NVF1?=
 =?utf-8?B?OWpmUnErZVRUYmFCbmRVOU8wWnFIdG1ja2Q5Sm5IVnE0VnB0YzBKNitlRExB?=
 =?utf-8?Q?FW0aWr8anJnhXBV8=3D?=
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
X-Exchange-RoutingPolicyChecked: Z3JqBm9MQ+gLSLpJEXKfUF5msccT1NCNQ52nt/AqekKG0XnEk3TvOaVFG56kArhETKHgDm5sjvIabLcUQuZgR6nx0+NcK5OfD/c6V7V1kcYdm6E2Ke+q7me2s5dg1sUO8XC+bLPB79woSV1q1WR3RTzn+od9bJTndxdgmut+7eL7TdqqPoEpDbGUxcS86dMjQAOWMJRIE3QJZusTxpFMkEgIb4/Zr3GiGKkoWX67r5F1V3L4eD498OgDX5jGWrDpVbRmGp0esxStEpu12DQObwWygGSPcIcDaIrdnPreiiF/3LLPn8+9Td0qNSHgXZskPNo0aTdxC7AiQetFj4aRZQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 043d8485-a903-455a-fcae-08df5b912bf4
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 16:25:17.5441
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fBgxBPsolVkjN5pk8GiaJIkAm1fI+xBYy6JXcqQH2s/6qTJ8QhgqE7+XFZZ+ic+zmwx/27jlWAoVZT/8R0BQnHiCHWeam240ogXanzCbCOnQfmwoKyJJ5zuNe/QNJc4h
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH4PPFEA867D452
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogU2VyYWZpbiBMZXNjaGtl
IHZpYSBCNCBSZWxheQ0KPiA8ZGV2bnVsbCtzZXJhZmluLmxlc2Noa2UuaGV4YWdvbi5jb21Aa2Vy
bmVsLm9yZz4NCj4gU2VudDogVHVlc2RheSwgRGVjZW1iZXIgMTUsIDIwMjYgNjowMiBQTQ0KPiBU
bzogS29yZW5ibGl0LCBNaXJpYW0gUmFjaGVsIDxtaXJpYW0ucmFjaGVsLmtvcmVuYmxpdEBpbnRl
bC5jb20+DQo+IENjOiBsaW51eC13aXJlbGVzc0B2Z2VyLmtlcm5lbC5vcmc7IHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmc7IE9saXZlciBGYWNrbGFtDQo+IDxvbGl2ZXIuZmFja2xhbUBoZXhhZ29uLmNv
bT47IE1hcmt1cyBTdGFldWJsZQ0KPiA8bWFya3VzLnN0YWV1YmxlQGhleGFnb24uY29tPjsgU2Vy
YWZpbiBMZXNjaGtlDQo+IDxzZXJhZmluLmxlc2Noa2VAaGV4YWdvbi5jb20+DQo+IFN1YmplY3Q6
IFtQQVRDSCB3aXJlbGVzc10gd2lmaTogaXdsd2lmaTogbXZtOiBmYWxsIGJhY2sgdG8gbm9uLUEt
TVNEVSBUU08gd2hlbg0KPiBubyBzdWJmcmFtZSBmaXRzDQo+IA0KPiBGcm9tOiBTZXJhZmluIExl
c2Noa2UgPHNlcmFmaW4ubGVzY2hrZUBoZXhhZ29uLmNvbT4NCj4gDQo+IGl3bF9tdm1fdHhfdHNv
KCkgY29tcHV0ZXMgaG93IG1hbnkgVENQIHNlZ21lbnRzIGZpdCBpbnRvIG9uZSBBLU1TRFU6DQo+
IA0KPiAJbnVtX3N1YmZyYW1lcyA9IChtYXhfYW1zZHVfbGVuICsgcGFkKSAvIChzdWJmX2xlbiAr
IHBhZCk7DQo+IA0KPiBhbmQgaXdsX3R4X3Rzb19zZWdtZW50KCkgdGhlbiBzZWdtZW50cyB0aGUg
c2tiIHdpdGggYSBnc29fc2l6ZSBvZg0KPiBudW1fc3ViZnJhbWVzICogbXNzLg0KPiANCj4gbXZt
c3RhLT5tYXhfYW1zZHVfbGVuIGlzIGNoZWNrZWQgZm9yIHplcm8gYXQgdGhlIHRvcCBvZg0KPiBp
d2xfbXZtX3R4X3RzbygpIGFuZCByZWFkIGFnYWluIGluIGl3bF9tdm1fbWF4X2Ftc2R1X3NpemUo
KS4gVGhlIFRMQw0KPiBub3RpZmljYXRpb24gaGFuZGxlciB1cGRhdGVzIG12bXN0YS0+YW1zZHVf
ZW5hYmxlZCBhbmQNCj4gbXZtc3RhLT5tYXhfYW1zZHVfbGVuIHdpdGhvdXQgc3luY2hyb25pc2F0
aW9uIGFnYWluc3QgdGhlIFRYIHBhdGguIElmDQo+IHRoZSBmaXJtd2FyZSBkaXNhYmxlcyBBLU1T
RFUgYmV0d2VlbiB0aGUgdHdvIHJlYWRzLCBtYXhfYW1zZHVfbGVuIGlzIDAgYW5kDQo+IHNvIGlz
IG51bV9zdWJmcmFtZXMuDQo+IA0KPiBza2JfZ3NvX3NlZ21lbnQoKSBpcyB0aGVuIGNhbGxlZCB3
aXRoIGEgZ3NvX3NpemUgb2YgMC4gT24gYSA2LjgtYmFzZWQNCj4gUFJFRU1QVF9SVCBrZXJuZWws
IHNrYl9zZWdtZW50KCkgbmV2ZXIgYWR2YW5jZWQgYW5kIGFsbG9jYXRlZCBzZWdtZW50cyB1bnRp
bA0KPiBpdCBmYWlsZWQgd2l0aCAtRU5PTUVNLCBzdGFsbGluZyB0aGUgd2hvbGUgc3lzdGVtIGZv
ciA0MCB0byA3MCBzZWNvbmRzIHdpdGggUkNVDQo+IHN0YWxsIHJlcG9ydHMuDQo+IA0KPiBTZW5k
IHBsYWluIE1QRFVzIGluIHRoYXQgY2FzZSwgdGhyb3VnaCB0aGUgc2FtZSBwYXRoIHVzZWQgZm9y
IFRJRHMgd2l0aG91dCBBLQ0KPiBNU0RVLCBhcyBjb21taXQgOTJjZWUwOGRjNGYwICgid2lmaTog
aXdsd2lmaTogbWxkOiBmaXggVFNPIHNlZ21lbnRhdGlvbg0KPiBleHBsb3Npb24gd2hlbiBBTVNE
VSBpcyBkaXNhYmxlZCIpIGRvZXMgZm9yIHRoZSBtbGQgZHJpdmVyLg0KPiANCj4gRml4ZXM6IDA4
ZjdkOGI2OWFhZiAoIml3bHdpZmk6IG12bTogYnJpbmcgYmFjayBtdm0gR1NPIGNvZGUiKQ0KPiBD
Yzogc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiBSZXBvcnRlZC1ieTogT2xpdmVyIEZhY2tsYW0g
PG9saXZlci5mYWNrbGFtQGhleGFnb24uY29tPg0KPiBTdWdnZXN0ZWQtYnk6IE1hcmt1cyBTdGFl
dWJsZSA8bWFya3VzLnN0YWV1YmxlQGhleGFnb24uY29tPg0KPiBTaWduZWQtb2ZmLWJ5OiBTZXJh
ZmluIExlc2Noa2UgPHNlcmFmaW4ubGVzY2hrZUBoZXhhZ29uLmNvbT4NCj4gLS0tDQo+IFNlZW4g
b24gSmV0c29uIEFHWCBUaG9yIGFuZCBPcmluIHN5c3RlbXMgd2l0aCBJbnRlbCBBWDIxMCAoZmly
bXdhcmUNCj4gODYuZmI1YzlhZWIuMCkgaW4gc3RhdGlvbiBtb2RlLCBydW5uaW5nIE5WSURJQSdz
IDYuOC4xMi1iYXNlZCBQUkVFTVBUX1JUDQo+IGtlcm5lbC4gV2l0aCB0aGUgcmF0ZS1jb250cm9s
IGRlYnVnIGxvZyBhbmQgYSBrcHJvYmUgdHJhY2UgZW5hYmxlZCwgb25lIHN5c3RlbQ0KPiBmcm96
ZSAxNyB0aW1lcyBpbiB1bmRlciBmb3VyIGhvdXJzLiBFYWNoIGZyZWV6ZSBmb2xsb3dlZCBhIFRM
QyBub3RpZmljYXRpb24gdGhhdCBzZXQNCj4gdGhlIEEtTVNEVSBzaXplIHRvIDAgKDM5NSBzdWNo
IG5vdGlmaWNhdGlvbnMgdGhhdCBuaWdodCkuIFRoZSB0cmFjZSBzaG93cw0KPiBpd2xfbXZtX21h
eF9hbXNkdV9zaXplKCkgcmV0dXJuaW5nIDAsIGFuZCBhYm91dCAyIHVzIGxhdGVyIG9uIHRoZSBz
YW1lIHRocmVhZA0KPiBpd2xfbXZtX3R4X3Rzb19zZWdtZW50KCkgZW50ZXJlZCB3aXRoIG51bV9z
dWJmcmFtZXMgPT0gMC4gT24gNi44IHRoZQ0KPiBXQVJOX09OX09OQ0UoKSBvbiB0aGUgc2tiX2dz
b19zZWdtZW50KCkgcmVzdWx0IHRoZW4gZmlyZWQgd2l0aCAtRU5PTUVNDQo+IG9uY2UgdGhlIGFs
bG9jYXRpb25zIGZhaWxlZDsgY3VycmVudCB0cmVlcyByZXR1cm4gLUVOT01FTSB3aXRob3V0IGEg
d2FybmluZy4NCj4gDQo+IFRoZSBkb3VibGUgcmVhZCBpcyB1bmNoYW5nZWQgaW4gY3VycmVudCBt
dm0sIHNvIHdpcmVsZXNzL21haW4gaGFzIHRoZSBzYW1lDQo+IHdpbmRvdy4NCj4gDQo+IFVubGlr
ZSB0aGUgbWxkIGZpeCwgbm8gV0FSTl9PTl9PTkNFKCkgaXMgYWRkZWQ6IGluIG12bSBhIHplcm8g
cmVzdWx0IGlzDQo+IHJlYWNoYWJsZSB3aGVuZXZlciB0aGUgZmlybXdhcmUgZGlzYWJsZXMgQS1N
U0RVIHdoaWxlIGEgVFNPIHNrYiBpcyBiZWluZw0KPiBwcmVwYXJlZCwgc28gaXQgZG9lcyBub3Qg
aW5kaWNhdGUgYSBkcml2ZXIgYnVnLg0KPiANCj4gUmVhZGluZyBtdm1zdGEtPm1heF9hbXNkdV9s
ZW4gb25seSBvbmNlIHdvdWxkIGNsb3NlIHRoZSByYWNlLCBidXQgd291bGQgc3RpbGwNCj4gcmVs
eSBvbiBubyBub24temVybyBsaW1pdCBldmVyIGJlaW5nIHNtYWxsZXIgdGhhbiBvbmUgc3ViZnJh
bWUuIFRoZSBjaGVjayBjb3ZlcnMNCj4gYm90aCBjYXNlcyBhbmQgbGVhdmVzIGl3bF9tdm1fbWF4
X2Ftc2R1X3NpemUoKSwgd2hpY2ggcmF0ZSBjb250cm9sIGFsc28gY2FsbHMsDQo+IHVuY2hhbmdl
ZC4NCj4gDQo+IFRlc3Rpbmc6IGNvbXBpbGUtdGVzdGVkIG9uIHdpcmVsZXNzL21haW4gKGFybTY0
LCBXPTEpLiBUaGUgc2FtZSBjaGFuZ2Ugb24gdGhlDQo+IDYuOC1iYXNlZCBrZXJuZWwgaGFzIHJ1
biBvbiBlaWdodCBvZiBvdXIgc3lzdGVtcyBmb3Igb25lIHRvIHNldmVuIGRheXMgd2l0aG91dCBh
bg0KPiBSQ1Ugc3RhbGwuIEZvdXIgb2YgdGhlbSBoYWQgbG9nZ2VkIFJDVSBzdGFsbHMgaW4gdGhl
IHdlZWtzIGJlZm9yZS4gSXQgaGFzIG5vdA0KPiBiZWVuIHJ1bnRpbWUtdGVzdGVkIG9uIHdpcmVs
ZXNzL21haW4uDQo+IA0KPiBUaGUgYW5hbHlzaXMsIHRoZSBwYXRjaCBhbmQgdGhpcyBjaGFuZ2Vs
b2cgd2VyZSBwcmVwYXJlZCB3aXRoIGFuIEFJIGNvZGluZw0KPiBhc3Npc3RhbnQgKENsYXVkZSkg
d29ya2luZyBmcm9tIG91ciB0cmFjZXMgYW5kIHRoZSBkcml2ZXIgc291cmNlOyBJIHJldmlld2Vk
IHRoZQ0KPiByZXN1bHQgYW5kIGNhbiBhbnN3ZXIgZm9yIGl0Lg0KPiAtLS0NCj4gIGRyaXZlcnMv
bmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvbXZtL3R4LmMgfCA0ICsrKysNCj4gIDEgZmlsZSBj
aGFuZ2VkLCA0IGluc2VydGlvbnMoKykNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC93
aXJlbGVzcy9pbnRlbC9pd2x3aWZpL212bS90eC5jDQo+IGIvZHJpdmVycy9uZXQvd2lyZWxlc3Mv
aW50ZWwvaXdsd2lmaS9tdm0vdHguYw0KPiBpbmRleCBkM2MyZmU4MzA0NzcuLjJmMTlkNjJkNDMx
ZiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9tdm0v
dHguYw0KPiArKysgYi9kcml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL212bS90eC5j
DQo+IEBAIC05NjIsNiArOTYyLDEwIEBAIHN0YXRpYyBpbnQgaXdsX212bV90eF90c28oc3RydWN0
IGl3bF9tdm0gKm12bSwgc3RydWN0DQo+IHNrX2J1ZmYgKnNrYiwNCj4gIAkgKi8NCj4gIAludW1f
c3ViZnJhbWVzID0gKG1heF9hbXNkdV9sZW4gKyBwYWQpIC8gKHN1YmZfbGVuICsgcGFkKTsNCj4g
DQo+ICsJLyogTGltaXQgc21hbGxlciB0aGFuIG9uZSBzdWJmcmFtZSwgc2VuZCB3aXRob3V0IEEt
TVNEVSAqLw0KPiArCWlmICghbnVtX3N1YmZyYW1lcykNCj4gKwkJcmV0dXJuIGl3bF90eF90c29f
c2VnbWVudChza2IsIDEsIG5ldGRldl9mbGFncywgbXBkdXNfc2tiKTsNCj4gKw0KPiAgCWlmIChz
dGEtPm1heF9hbXNkdV9zdWJmcmFtZXMgJiYNCj4gIAkgICAgbnVtX3N1YmZyYW1lcyA+IHN0YS0+
bWF4X2Ftc2R1X3N1YmZyYW1lcykNCj4gIAkJbnVtX3N1YmZyYW1lcyA9IHN0YS0+bWF4X2Ftc2R1
X3N1YmZyYW1lczsNCj4gDQo+IC0tLQ0KPiBiYXNlLWNvbW1pdDogMDhkMGQ1N2M4YjRlM2JiODgw
Zjk1OWQyZWY5NGM2N2Q0Y2NlOGE0MA0KPiBjaGFuZ2UtaWQ6IDIwMjYxMjE1LW12bS10c28temVy
by1zdWJmcmFtZXMtYTI2OWQ1YWFlMzVmDQo+IA0KPiBCZXN0IHJlZ2FyZHMsDQo+IC0tDQo+IFNl
cmFmaW4gTGVzY2hrZSA8c2VyYWZpbi5sZXNjaGtlQGhleGFnb24uY29tPg0KDQpIaSBTZXJhZmlu
LA0KDQpGaXJzdCwgdGhhbmtzIGZvciB0aGUgcmVwb3J0IQ0KSW50ZXJlc3RpbmdseSwgRW1tYW51
ZWwgR3J1bWJhY2ggZnJvbSBvdXIgdGVhbSBmaXhlZCBpdCBsYXRlbHkgaW50ZXJuYWxseSwgdGhl
IGV4YWN0IHNhbWUgd2F5IGFzIHlvdXIgZml4Lg0KVGhlIGZpeCB3aWxsIGJlIHNlbnQgdXBzdHJl
YW0gc29vbi4NCg0KTWlyaQ0KPiANCg0K
