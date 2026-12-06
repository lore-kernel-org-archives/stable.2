Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796550046;
	b=gNfQXXSHLzsYyXHKnmZfAzBFdKnwsHxWkBb+s2VV4Mqu+8lucMish4fXLscfGQmq1UFo
	 Uy+pD07JhzMsJzUanPLcYjJb6DVROpzwws6zzG/oSrP0uDX+UQmHxSPqyIKkP0wvZzVpM
	 Tu6ZBIZ6FchafiERScMRFl13z5QhiydJQWxlWglfxF2iK0CtHxuxMpk+WUyKwzwzDfEpI
	 aQ7fVDcxk4A4jr2SsEa7HH79J1n+JdX2dZDsTykJKvfQR4vIbIeNM+MDIb5zxTwgjXCOi
	 jzCbVI0p1AfREvMt+r8a/oawHOZTAJ5guPIQXidmcb7zItOBIuMhzB/g7ZDcnu8pxUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550046;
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
	bh=jiqSOX7K/CqTzsrp2LoSfKU2JzH6mk9kDRghtIthiiM=;
	b=ksJZDtjjCBu3XCXpXlxblylc4n0L3qolHAnXix+0ePteN27aXFxicrQ7gtuXTpVzpOQJ
	 48aAt/XNnrS2h13hrWpNx94lqzeGYxs3e6uFiiKkiwfFvJFJVBR4tvdkuPHnI+GLpvhnr
	 Dwh6Zm5EmIQRwW2G3uOeP4fbDw4fF325UR3Rqi0butidPzQJ8hF8Wf6iVpafImM2dxLgE
	 YM1iXSunHp/pHC8LQfEQrTkzJR4MFX70cBJjGE2lQtD9xjCv6zgJXyxQobJNh1hUevz1L
	 QvYjk0Yg/8tQjMMQJ3AD0oshrbKs1P63/02WHxY4h8MYyrVVbk0BsqKKUcT2KsD+y7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eKBKACDH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851D8606A31F;
	Sun,  6 Dec 2026 09:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 851D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eKBKACDH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796550045; x=1828086045;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=jiqSOX7K/CqTzsrp2LoSfKU2JzH6mk9kDRghtIthiiM=;
  b=eKBKACDH/rVmg9rZekiRYMwLWeB7LO/0TCoFjRgO3fA8TylXlHXcZwHY
   fdT1xKsHh8f4WnZLfQJ14TeqwfSzkmPeop5Ak0W3LKGW8uX17Cx6d12Pl
   SVEQj8sPwzgk7QR13e2yuA+j8m4ZRAzXgcnduv2XiCb92/ez193kWrHeS
   649ihKK8LLm9gkGeSpLDdLxsUaGxylVyQAQh5T6Zpr4YsbHopsuT74PT1
   1Hg7SmskXCgWXowKKSHS4Tx0pRAN+uWCSVEQ57V2ew1FndUhz+K8Ds5qy
   YVVsPShxSBQqiHbcj0MxMo+vINGEn9Qoxa0ZcoFMnDMjnxDnd9iVHVbij
   Q==;
X-CSE-ConnectionGUID: +Xx29JTbQLq5tUq7cyk0fw==
X-CSE-MsgGUID: hIXpFFc0RO+C80WrJfBUIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5363113"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5363113"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 01:40:44 -0800
X-CSE-ConnectionGUID: CwMq1VrpTqWVfhknD8mLCw==
X-CSE-MsgGUID: Cv1wTnbvTyGheLGGnO9Nag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14348340"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 01:40:39 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 01:40:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 01:40:38 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.44) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 01:40:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vc5VfBfzvq4+ZnH9jrQSK0Cg1LARnp1puySfQF6a3DL4Rs8w6Em/ReTfEOskESUredpaH4Ldw484BYd/XZHXr+D+i1ua/4Kmpsy60LpujCTR1rKrGdqFe/vloWhda9lXNIZvJGwf7XcHisG4AXxXqr+3D4//SiyYld1mI3dpjZjZXpzDuFNTRyid+wivYcH+8EygyRRANm6S7xnlm7Lcc/yA2p9j7iTLUr21u3TPI+3NFSC1a7358NDbwlnaIs4Zj0UumrZ4H7vb14io/dZuWNI0KwEOaN033qqucSeZ5yICxvviTe35lPfYFQ5judWZdzYN3VW7OyHY55e+QHAYZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jiqSOX7K/CqTzsrp2LoSfKU2JzH6mk9kDRghtIthiiM=;
 b=xlVkSk3FNYYIQIoUiW3QUL+cERZDvXn2kswuCdBf9CfGc06roQBHiKVmvYvVDzkSoZc+HTNxJMVL2vwykavjNc7FPpGFZMZGMJkBgQrVkMEVsig03wNtrGeD8jyO7DwQ5ZgxklIbMkBibBXAHOcuoRYT69bqVieVX1vcbaHiGAj1KGqmbBJ9tbv6JvNyTjDcBhr1jyIWs+lob8yVX9V+vKCIACOcUz3vEfmG4KvXFsVnVKUoydHzbM/QQv75Ua2BYB7WV5fzxGGug7J62DY7Y0lSZIwjGURkiQ1GXzXnlonY8l3Qk/9jf47f7ePYvUDtj3oqYnHR66TlpyMD+iNibw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF2B3CC4BE4.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f16) by SA3PR11MB8021.namprd11.prod.outlook.com
 (2603:10b6:806:2fd::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 09:40:32 +0000
Received: from DM3PPF2B3CC4BE4.namprd11.prod.outlook.com
 ([fe80::68f2:2249:d31c:a109]) by DM3PPF2B3CC4BE4.namprd11.prod.outlook.com
 ([fe80::68f2:2249:d31c:a109%8]) with mapi id 15.21.0688.010; Sun, 6 Dec 2026
 09:40:31 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Joe Finzel
	<joe@sudmix.de>
CC: Arnd Bergmann <arnd@arndb.de>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "Adin, Menachem" <menachem.adin@intel.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake
 point LP DID"
Thread-Topic: [PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake
 point LP DID"
Thread-Index: AQHdWWTs+rKA5cq4WE+ivv57aOraBLdOqIOAgAALhYCAAWQBIA==
Date: Sun, 6 Dec 2026 09:40:31 +0000
Message-ID: <DM3PPF2B3CC4BE4ED3841A0B1F8BC32590BED482@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
References: <20261011-remove_adl_lp-v2-1-3da6f6f671e6@intel.com>
 <c66f4c14-ff30-418c-b8d3-537d505d9839@sudmix.de>
 <2026120502-nativity-sensation-5e41@gregkh>
In-Reply-To: <2026120502-nativity-sensation-5e41@gregkh>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF2B3CC4BE4:EE_|SA3PR11MB8021:EE_
x-ms-office365-filtering-correlation-id: 22872541-1717-49ec-d329-08df537cf820
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|261028144727099003|261022105027099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: A1NccMkkct+BTBYnXpGGrVuGot7hObYj5nwVKt+r1+ZDPJhW3YI6U7FSxrLZkCHNsns/oM81AVyfAEeDuqakQi6fECLzfGgo/MVWdy/6YLvbHQOFIxSzZ8TT2yqbWMQNaPJxe2L8/9PURVOhVbNZa2wmUKol67q6dDR6oz2Wfdzt8USj5Z9ucWzQZ4djQyApNrEFxOsoKwgcsycIXL2u/1phIkYiumWwyTT78CgvS8e4YKMKieYB33QTgrbL3492dGeDi+P2q+A5uJW/+NVPQTkYs49BSvYbEcyeXHfVfdUu8qASd9MbgGMsG5goJ2yOV9nzCzv5D8SyfOyIuArMkIi148JwSqn102f/njzJFfZBfdnh9tI+Z70+W21TnePlJVKtv2KGrXFbLCpV5joxhcWGpLKlYtPxNFfiEK6eY1fJGPHpNZkgTYNS7fFrlt/ybYbJ0TwzITHRPIrgy6SXYbn7aLDFSzlTjIz0LHCpCpFZCZVkdVS06T59uxMPeXGzImyhElBAa8ctcpzl+SBsb6op3qaQ48mXJLgx+FW/RWWCh5zbOUrVVT5fPAXT2zWtNYZFk7erYUrIxIQIf2mniHFgWIemyupHmbSfPP3V88sGjmExI0Ms3vLNmHb5ku1c3HILNwgwBLbDrHGilztihjhfuFq4AX+o48SKZQRoSYeyUU+gkCEf1DYo//o3EKZTNl2Xtl/i/kn7OKI96DiCF3EWQmA5KtPaeycDykVlJbw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM3PPF2B3CC4BE4.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261022105027099003)(261026140227099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NC9UQkQ5cE9WWXZQTWJNVEpuWFNHeTlKQUdsdkloWjM3QmFwSFR3TmVGbWJa?=
 =?utf-8?B?c0FoLzZtZGk0alFUd3I5aGNLV2Y4cmNEdzd1ODV0amlCbVcyRDROZld3RDhi?=
 =?utf-8?B?cTJXeFQrM3FRVFVhQ21XTVhpV0lBaW44Y1pSb1RyRTF5ZGdLdkcvVnVrN3R3?=
 =?utf-8?B?eHVIRU56N0dPeWhvQWpVczZBV1IvSlJZRC9mb2liVHNrR1lqWXFhbGxPL3Uv?=
 =?utf-8?B?b3E0clZpU3YydUNwb0pwTFZvR0dOQXdQS3FEYmF3aUZqOE4va0pEU0hwU2tm?=
 =?utf-8?B?WTg0TUhxdU9UTWlLMG9hUVFoNkxub2xQMHdlNmIzN2tBcGZ1SXhrcmR4NFZl?=
 =?utf-8?B?U2FYemxaL2F4ZmN2eWJRL3hjakw3TmlCazc4Y0JQOE4xYWE4L2dhRGUrcGc3?=
 =?utf-8?B?dk1hRlZkTmliQzR3T0Y4aGJtR1Qvd3hGNitSNzNlQnUzOHBMYy96ZzQ3K2JD?=
 =?utf-8?B?ZGpBVDNjYTcwa0NOcHZVZDFtcWNnTU0xZzFXdS9kTG5zb3pHRDhrSGdtQ2gx?=
 =?utf-8?B?V2ZkSEJ0clhRSGNsRkh3cWRTWnkyc1RpL3NXRXRhRGdBU2hHajdmTUJtamts?=
 =?utf-8?B?V1ordUdSYTgxQTV3eUpSOVMzbEVOdTRqMU5PYUhOYW1xZ2NGdm9qSFF5R0pY?=
 =?utf-8?B?eXh1TDUrR0NyMDhVR1RjeDFkRTgxdmNOb2w5UmtoZGx3OThmdExablNiS3Fo?=
 =?utf-8?B?WUt0aVpmbVNkMlFoSitoWENvOW1aT1hBTVp1T0daVk93ai9tRFczejlDL213?=
 =?utf-8?B?UlAvVTVJRVJFKzZxZjArSUJBWnFuZjB1TXdMWXBzSVN3UWFUVWE1TmVIdkd2?=
 =?utf-8?B?OTB5cVNqajZSUVB3b1NVYUJyKzRrTTljaExUNGRpWDZ3VGJ5VXE2clpEQTht?=
 =?utf-8?B?aGlUUmtPSWsxdnlXd0dEMlI0TkZ0aE5Hb2lhcTlMN2szVzFFS21uMmt4RVFy?=
 =?utf-8?B?NlV3NXFKNUtYUU0vbDYxM3EyZEZ2QlhLY0tCaWg1dndDaXFwa0lrTHlIdnNM?=
 =?utf-8?B?SFpoWjEyYlN1bHdTQkFzTWV4SmI2S0VCSWQ4RUxxOHJPbnB1ZWJXRVNrdEpP?=
 =?utf-8?B?ZnBmTXc4UndzdWEySFdJeGVoUGNieEEyTDNLSHhTNUFoSmkrUlk1ZTZaWFhN?=
 =?utf-8?B?dE8zdi9CZWUxRGUrWjAyYkRCUDJ1TGNVM29tdFZtTWV3M29BdzZxM2Fnd0Vo?=
 =?utf-8?B?YTBxV1lSZjhkdUI2RWRCU2ZsNTJ4TVE3UUhCeTlrUUxRZE1MaXhwYjdub3cr?=
 =?utf-8?B?TjFydmZ4d3pBdHlLTk5ubVFIMmx3N2tESUVYdFBoZ2lFN09hbXBmZEFRQmRO?=
 =?utf-8?B?b0J2dFNJUHdhY3RzMXUwMlp4aTEvQmw0bWV6MDNFTWFHUzdHU1ptZjE0NXBn?=
 =?utf-8?B?UmJJdXREa01FaVNFVi9yU05BZXVkbzZCWXVSKzRoZFgzOE13Q0JxSStncTR5?=
 =?utf-8?B?ZXV2am0wMUU0bDdQaGtIdHozdUc1clgyYVlEMzdQc0NXTXdsaW1hMVI2VDlC?=
 =?utf-8?B?UXZZallRYVBsOXNXaWtHV1pzUDh5VmRHQjhLTFFMSXI1eUNWQWg4c280Z2hk?=
 =?utf-8?B?cUhUV3BKdHJxQUYxZVZUT2hEYnR4RG1tMjZpRTh2QjNsdkRmUWxHa1hPWW9H?=
 =?utf-8?B?Z2xzSW15bzcyTUdLNWFHaWtORTRKRURiUENTMmVRWHhkYkxRNW1wV0pUTXh1?=
 =?utf-8?B?c0c3VXRINEdsRFZSTU1SU3RQZFRiKzUwUUp5T0srM2FTdzZQVmYvQ0V4d1Rl?=
 =?utf-8?B?UE0zTzdEWlY0Q3c5akZHcFJJbXhvNm1rcXZDTlN4UGtjcEY4VHlXVERyY29h?=
 =?utf-8?B?SFBzRjIwZEpCcVp2djNBcnJHNWZvVUZKeHk0UkdvczExSWQ5MHo2THVqZmVB?=
 =?utf-8?B?M3U2ZVNsMUhheHlaWGRVSzJOTmJzUEEycFRkdGVud0JpS3NDZXA1d1I1eTl1?=
 =?utf-8?B?ZjFXZ21LWnUraGhVd3FHV1VJMVdGc1Z2cWFIRTBxakNJckNQcVJQelJtQkZW?=
 =?utf-8?B?azVpODVLWFdNYU9BSUNkRTlnM1A0c0NlUGhWblEybml3NUx0TGx0WkVKSUhV?=
 =?utf-8?B?TDZmVkl6T0FCODJOYlkySzNkbERzSXNwWnhiOWVtWkRWWWhpK3lWM0lDWXNm?=
 =?utf-8?B?bWZYWEpnd0xZdEVVWDFNNWxTTnhYTnVraDF2K2tueXd2WW5IYmhFVS9LZndF?=
 =?utf-8?B?SUorNjFmT1poNEZIZ1lVb2EydFBzZzNnUGkzaDJwWGpPenBnenJJVURjVVRk?=
 =?utf-8?B?U2t2ZUJnOE1kcmhyVzgvN1V6OHJlanQ5RU83Z1h5S2hTbmx2SzV5RHNKbUZx?=
 =?utf-8?B?N2w5Y1pRM1JudWg1cHROMStUMHRzVlp2aXF6NVpmTW1WM3dLTlBHZz09?=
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
X-Exchange-RoutingPolicyChecked: mfz8Wt4Mfl+wit1UxugUeA98GBlsSg9KKr5qK/M8XrW+G0PmwztD+NqnLPntqspzFHh3Ve5Eq79jG6AEo2eW62osluQvQTnhM9/I7tf8tEYI/g16Mefqul8Lk3W/VL/w32w2sNvLGazKiKLHZw5AXkMN9A9jMm4DIOc7ngWBuqAucqusUT4XoRRth8amU7fGcEQdETAjhFs6ozp7fXtqbA4JqJnfBKpOuzNbfj3Jw0jC/2b1oJaaBx2OLBdSAzRWw75rzhLTKNRCLQYmbJDSlb7cTPX1jbak44DvWhSZsp3kGhsRfZJb39KW8+EEbLTAivmQgLMizfADmT2Y4etw9Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF2B3CC4BE4.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 22872541-1717-49ec-d329-08df537cf820
X-MS-Exchange-CrossTenant-originalarrivaltime: 06 Dec 2026 09:40:31.3520
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +NOrgiaeee0aiRRm/hNIcLs5eE+lCsiIf+OcQyOYyi9jqJ+szsI6xZsqPc+fOYyk+adqGjveSJbsSoh0/rbXwH+Ez+dV3grQVUNR56QyUc4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB8021
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBSZTogW1BBVENIIGNoYXItbWlzYyB2Ml0gbWVpOiBtZTogUmV2ZXJ0ICJtZWk6
IG1lOiBhZGQgYWRsZXIgbGFrZQ0KPiBwb2ludCBMUCBESUQiDQo+IA0KPiBPbiBTYXQsIERlYyAw
NSwgMjAyNiBhdCAxMjo0MjowNVBNICswMTAwLCBKb2UgRmluemVsIHdyb3RlOg0KPiA+IEhpIEFs
ZXhhbmRlciwgR3JlZywNCj4gPg0KPiA+IGdlbnRsZSBwaW5nOiBJIGNhbid0IGZpbmQgdGhpcyBy
ZXZlcnQgaW4gY2hhci1taXNjIG9yIG1haW5saW5lIHlldA0KPiA+IChjaGVja2VkIHRvZGF5KS4g
SXMgYW55dGhpbmcgc3RpbGwgbWlzc2luZyBmb3IgaXQ/DQo+IA0KPiBJIHNlZSBubyBjb250ZXh0
IGhlcmUgdG8ga25vdyB3aGF0IHlvdSBhcmUgcmVmZXJyaW5nIHRvLCBzb3JyeS4uLg0KDQpUaGVy
ZSBpcyBhIHBhdGNoICJbUEFUQ0ggY2hhci1taXNjIHYyXSBtZWk6IG1lOiBSZXZlcnQgIm1laTog
bWU6IGFkZCBhZGxlciBsYWtlIHBvaW50IExQIERJRCIiDQp3YWl0aW5nIGZvciBpbmNsdXNpb24g
aW4gY2hhci1taXNjLg0KSWYgdGhpcyBwYXRjaCBpcyBub3QgaW4geW91ciBjaGFyLW1pc2MvY2hh
ci1taXNjLW5leHQgcXVldWUgdGhhdCBtZWFucyB0aGF0IEkgc29tZWhvdw0KbWlzbWFuYWdlZCBt
eSBiNCBzZXR1cCBmb3Igc2VuZGluZyBwYXRjaGVzIGZvciB1cHN0cmVhbS4NCg0KSXMgdGhpcyBw
YXRjaCBpbiBvbmUgb2YgeW91ciBxdWV1ZXMgb3IgSSBzaG91bGQgZml4IG15IGI0IGFuZCByZXNl
bmQ/DQoNCi0gLSANClRoYW5rcywNClNhc2hhDQoNCg0KDQo=
