Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633636;
	b=APkkFEg9Q3gTsF8DA7bSXUYOG3Br8YzVmM4IJE0wGoqbsIJUjJ0363DWqKos41vQhAy/
	 +FomG7mxlepmxPTtbUDMW2ftIKo55JcM5CAMikDJuET+/ZUPbWhOwO4wcKTow6lOCT78f
	 ZGPQi0Fnqd3b6y11Xq0HO/S7/ZcC0OHBILBBVgU3jhHdljY7qrjyv2V0rKsFJrAg4wzAK
	 VajkBgD3rIsjsDV9wUE9rQYX12Mp868v5w+sHpKreOOPXXUpmXm1k/jDZslFlrYYJVHzz
	 6Dp4fkaFw5OuZTEHOQKcQHgYZZ4cuIptFHw7kuJt9nqSEJuNMjklYYXIYSL3IHtWK3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633636;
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
	bh=hrxwFc3GliHN9ORpp7q57WfIepfjiWzn6m9EaLKl34A=;
	b=yNX6my3lMSjt5Tc9PzT7x0Ynzao8iAQPSIYJou13yOSNV1qW3Ui37IfR0Ej1uAPzcXgh
	 0Cx4SQIewgNhublG/jkT0OP8N884IjlPEBxPrHJDvKTYTVvV5tO7a5a36NZIUg5wI2+xV
	 sViKfim4TXXKW8OBhY+XsxyCUdWzDR45Mif2kJ+Wz8T08obo+p51GZWLWkWEnmdd1jVAv
	 cJ4tcLuD5j0l0NivFjqFu1CLwdiJqXynHGuzyNF348dSkDsnRYORmh0Q/swEms3oRHAll
	 cgr63rRxOqYRrr0PLVU/TnY3RCsRtt6AuyJgM+SjjwAQBqBi3MxiDezSkzKdQZUPDlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VsSNuFvE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF93606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VsSNuFvE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796633636; x=1828169636;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=hrxwFc3GliHN9ORpp7q57WfIepfjiWzn6m9EaLKl34A=;
  b=VsSNuFvEZIdB0dWxfFKN/4fyiBHv8VWcDyCHXIRdaJYz8erIEDLklnBc
   FFumHKkVBoKXLH+0eKu3iZ5WUckyUh9kOQnwwCiaUqkkvBsOfLXqZevLF
   8vOzfPEfK8TpLvXQbDkxOC/dtX1P651d0Oni1ymOIYfWHVmR74WHTXgZL
   JVytO7oc99ptolTi1dafQDZhJaIuFl+9eFzZua0gtOZ7eB/rqWe0pCx/m
   +aPG9O1CNDrrrHs3M4XjzfwQtdi9lGCVn4V8CXjrodzwiTDePYT6bjeQr
   F9igkwJKuYuyQwJUeOBMe44W1Gs26/AKScI1HC5p5vh3ywQQoybONgjAb
   A==;
X-CSE-ConnectionGUID: 5nkUDB9oRb+iw5PPKTV63A==
X-CSE-MsgGUID: IItzbbWTRY2na9+d8ww71A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5515065"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5515065"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:53:49 -0800
X-CSE-ConnectionGUID: Qi1t99A9QKKj8C22k8yugg==
X-CSE-MsgGUID: 7dnkd1tKQ+aHOCih8uCEMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14511753"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:53:49 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 00:53:43 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 00:53:43 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 00:53:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q8YVfMOWh+iNmM0Xa5XAFPqbwWrM6l/ylu4jBKz1Hb49mSnO75HKA0/txZ6s65qTwaWDn+f00swncpuQccd/5+5CHPK8ZWIF/znAi3J9KFzqIKsyM8I+CCOz5qpWXleGZUtjfcOxn82WvgMBReJPgDe5RqWSJxJ6v/IyOpCsM4Ulhca4+TNHGncp/wxF1gBmY59rucPK6eJy2cOw4VCiD047ruoXWiT3hMG4rX7vHPr9EfH0UC+rncc+D1Ymb3AGNjG3hN1ddfXcli+lBa5Dwv3yQrfB2nRca2RzvPo8Ips3bgFph+rrZZJFcI039k5OQiEOm4s2FI+l2y8NXzhNfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hrxwFc3GliHN9ORpp7q57WfIepfjiWzn6m9EaLKl34A=;
 b=BwniwOJcpGKIFIZ7o3R7Gj4KNbABCLGLhKaFwdVFxnfy/AlrE19PpjVvt0f38MEWt0ObiKkY9kLIjCKWS9BKprPOiEHANSw/w/KrkLUpKMPx7MgFctf4xHZY/gTcOiWr29Q/3XWpYiONTcaIUIrPv2T4BIurjGfbgLhf9f5WmnvRM2uDGn7xR6xC5p0EJoCVg3Svv/hl/3J7i3fyaa09bTolVomuATLNIdIswc65eaFtkMQIzq/2Lj04MhiJeLxNrAR4XxUbq1gSwNeqsaqLiO50PwyShqCSwRIuudPNaascg9bFtqNirDEbOPJLxT/fnm8PofX6renK6Dy+yZ2YsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by SA1PR11MB8375.namprd11.prod.outlook.com (2603:10b6:806:38b::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:53:15 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:53:15 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "Kandpal, Suraj" <suraj.kandpal@intel.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	=?utf-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Subject: RE: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for
 VESA luminance
Thread-Topic: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for
 VESA luminance
Thread-Index: AQHdhhX6fFgkvOvF0UiCGf7gRvcgr7dRQgsQ
Date: Mon, 7 Dec 2026 08:53:15 +0000
Message-ID: <SJ0PR11MB503992B2883F7AFDA588BC86BA572@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261207064102.1508207-1-suraj.kandpal@intel.com>
In-Reply-To: <20261207064102.1508207-1-suraj.kandpal@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|SA1PR11MB8375:EE_
x-ms-office365-filtering-correlation-id: e8ac260b-db8d-46ec-18f7-08df543f8840
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: INQej3vgBp2ZhjUdBfercVimWQakk7mu7Zrsm6F1OtJxUR2drrzGZAzDiPEoanAgiYErkoq0vjHmFLw6Q0fRAgW8bcSxPIayHYOzGOStbVQJ0Cz+XKRfi0bw55zxDWnIIw6KijLkaRddC1yn94Gzs41hPqbtmidyL10cgx83g6Vy3M/UXybejevXTm2GClNFf7U6/Ei86Z21IkGt9Ajq1wOgBtM4l/qc+hRrhfioxiUy+jgHJgCDL7hF6UbUdJ55ZkkhEWvDXbFt3q1LxHErTsxdZ2CclF9cfUgJSgNSALpj65hqbwRQuRAT7j/HgqCI3UtsgU7Hlo+ObKw+fqXL6BZuKanTFh/zov8/6xtfhVSumzu1Hec2BMEMAuiHj9+gjOeaVV81srnI4MlPvAvIboFH7bt2D8bZ7knpoSrGS07Qolj0UYX83zDkGL72n0PmhZeWrh0SDP+Tmg4y3ciyLqi+y3rJbI2SFUHHZ/CX2bffmHDEHJ28LhLokFthZ+R1f4AbfJqCSLyVMgwNSW2aJRzquAJx+vECOqqIpSpKsmnqZ3V+8JwgJk+juni8DBb3A0G73G8v0ougYoLaCNnMmHsTaMtV+TIqhWDUfoWa7kzFYpJ5gnuVg8U7ECY3dtQWVxb+Pd9ZWiSac/lML1V6SmGiaYnUzNXbozLSLmO5aiQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5039.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZFBMb0s2L1A2V0tWbk9LTVE3UDVTemRuM1lYSy8wRDhJMEVtZ3Mvd0VldXJO?=
 =?utf-8?B?TTdNcUNuSkxodkt1VHFTZHhRdDVTOStjZ2U3Tmt2aVd3eHhCVk5GSmQ1Nit4?=
 =?utf-8?B?dTJVcko0T3dLNGRaQWdKcGpKbUkvT3hoTTU1NUJPTDhNL3dVWTZWeUoxckFt?=
 =?utf-8?B?bDVNNWhPWWxQNkhUeVVYN3I4UHE0Y3liTEJxWVpNelA4Qm56RjJmTUZyNFdB?=
 =?utf-8?B?dUlXOGVSa1Q0cFZWNFB6YmNpWGRkWjM2a0s4a1FBeFlqMytiRVhIMnk4QUlF?=
 =?utf-8?B?ODBZMDdKbU9FMGptOVI5ZnlYYmlQU0VOTjdyRkJvNDI1MnJuNmNTdmo5L0NW?=
 =?utf-8?B?ZExIamhFQm5ENHloZXZuWGNzQ1ZBZHR0QVNUZlkyTmplWSs0MEp1elZNbXhB?=
 =?utf-8?B?NG9WcnBZTGgyUzgySjVOVFNTZzV3OElWZFB0eERNY0w4WlBTNzVlVkp1TE9S?=
 =?utf-8?B?Sm1KcHRlUXNhYytmNEhHb2dXS0xwUTAvL2pSUUxXaEFCZHppSVJOL1lkM0lE?=
 =?utf-8?B?U1JIc0I3KzFoWm8yODJTeDdOK01XdzF0Y0VTY2tqWCs4dVdMeGZGRXRJL3pa?=
 =?utf-8?B?TFNWUWlkeStocHVSK1RyWTI1VFFOK3FUQWdNWFdvMjFRNG9kYVl6VWozWEFW?=
 =?utf-8?B?Z01kTnp2QkNlK2x3VHF0VmYwTXV5dDhXanF6enl5WVl3SW5YODg2VW5NV25j?=
 =?utf-8?B?RVRBSlMrNzhrTlpHRStyVWplbmloWTBvd2lRc0NqWTBXWFQ5Rkd5T1ZRNmly?=
 =?utf-8?B?OVJZcUtpK3AwcGRVRlU2REJhWk5sWndHaHk3TVQ2bGgxQVF1eGVyMFkrcXZE?=
 =?utf-8?B?MkhNZzdXR0gyS2xzbzZEKzk0RnNUbFB4SXJZOXJKc25mbGxyT0tIeXd4aERi?=
 =?utf-8?B?YldyUTFWVkxKUFVVY0dPcXkrSlhCZHVrV1hsZHVZenZJVjVVSHZHS3EyYzhl?=
 =?utf-8?B?R0Z1blkwbzJwRURMMmRYanBnMTMxRFpxb05ScFFXd2loWkJOWkZjV2dVR2Fa?=
 =?utf-8?B?UGVqZGFlN0N0dkdDUDg0M1JoRU0wcXVpZzNqZXFub0t2dVNzZ1VlQi90dWcx?=
 =?utf-8?B?ekgveFlHbGlwNFAxL2FyU1N2ZG5ZQkhBb2ZYTmVFdjE5NFZRNXVUcElpcXlP?=
 =?utf-8?B?bXphelNyTVFMcDNNeVR1WlhlUTR6Q0cyRi9NaFBhd1FWcEp1NnBGTnBGYlJv?=
 =?utf-8?B?NS9wcFgvdUVQaU1DT3d6b2laU3VGejVacHVhdkhlV3paQzdwcHQzRkU2VStL?=
 =?utf-8?B?WUh6SGhjNExnSnBEb3JPOFlNd1pJaFhTNkE3YjRuR1JRRng0eVZPcCtkdVhx?=
 =?utf-8?B?b1Jmb252MmNrQnZhUnU0YWlPazNNaXZPRE5CbW4wV21yc1l4c0YvWWFUMVln?=
 =?utf-8?B?UVF3RWNyV1ovdUdMekZ5QmVRNjJCMitCK1pxMUhyclc2Q3laV0xsTll1Y21Q?=
 =?utf-8?B?Ry9mQjRONWU1aEp5RU92enF0d2pGUkxVOS9nd1RseGV1T0xkSWUzUENZZUlk?=
 =?utf-8?B?SjBEdk41cExtaDJNU3hUbklmbkxLTXd5bXBLM0FHa3JDTUltTnl0UlJYOTVH?=
 =?utf-8?B?c0pFalRZN1VyRHNqbWhyNHdNQ1JFUmJtejFxeXFCWGxYb2QrMlFmMENlSTNR?=
 =?utf-8?B?ODdCbW1GQWZVcTRtbnpZUGx2WklMQ0FXYVYyTlhQZldoNlpuRVNDdmRvczJr?=
 =?utf-8?B?V25kZ25vcmdPRks3R0VPaFgxYW51blNBUGN3SG8vUGN3ai9PWU9KYlFGTy9G?=
 =?utf-8?B?c3pVZWt1Qlc5bVJ0R2JhNjY0SWh2STBwMEluNUxzUTFDNmJDV3hIaEw0dzNH?=
 =?utf-8?B?eEpRS0habDlhckoyc1FaeW1hcVgrVm9KVkI4Si8yVzB0RFJxa3JzMVR3eEtX?=
 =?utf-8?B?M0dSdC9neExlRGVrQnFFaityT1p5MHZtK201M1MxMWRqOWlaekNjZmRsV1E4?=
 =?utf-8?B?czMvMUlpbWpweHZIajVFaDJXeEFHeWh4cTBnbnplcXBIMUQ1RnRXZm5XeEF3?=
 =?utf-8?B?MFFOc1lCWEJLSkNSbGdJak9nQVd1WnhMOTRXK0dhOXZIS0doSGxxUk1Vbml3?=
 =?utf-8?B?SW9SVG16anZVa0hSTWRqSE5IRS9hWmo2YnZXM0dWVXlYOTZJUWxPYkxsZits?=
 =?utf-8?B?UWxGekhGemZtd1NmZkJORG1lS2FVbGVEdlgxMlQ1SGdualFocDBXMGVPME9T?=
 =?utf-8?B?ZFJnSnF4YXNDSU9BdEY1Y090c1ZPVWlwMTZ0ZW5TZzFBQUVrVmthY2JUQVNo?=
 =?utf-8?B?SjdySVZFYjJLeStMN1p6V09ncG03UFNJZGRhZTZsWmN3WGdydU9ZL0VJMVN4?=
 =?utf-8?B?RGFGbGUzVm0rS1FpU1hOSmRRYm5JU2R4NFZYTEI4cmNFclk0cjkrQT09?=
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
X-Exchange-RoutingPolicyChecked: D54d5odhgGqFMwMO/Hksagv/eiHBrzlWC6LnmczX3aAc5QRzIYnCgZBnutCR0t5z+fSUn0lU9h5WMP371RmpSpmoSbsxVfpTB6FUwqjKCVxUbu1DB44Y2782KvH+FY+rYCnJ3H5DPDV/6zk6l9vvnC46XWKUD0zcSwUZe8JNPowayc/zIErVkkowv0B/3G7uRA7AF+9jm+jiRErA3fMVa7rsIlyXb8XQR6pixxUfZmhwPTHXk9dDTJVC5THAFLDXfRSLh053jjZv0DxNldy5NJdVNAJC9yLzg1xMN+qByTumQjtt9oV7/1QN/GHv0EylPQuyHFsWRLSqwyoC3PHygw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8ac260b-db8d-46ec-18f7-08df543f8840
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 08:53:15.5011
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /mzQ/CKwjNoDTJrGNekYuqLuS1axWIVV/edWIdsSu538Fp0RCC5FRiAVPgzpddcYLmpXpgOAdwNv4/VV6vitXg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8375
X-OriginatorOrg: intel.com

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEthbmRwYWwsIFN1cmFqIDxz
dXJhai5rYW5kcGFsQGludGVsLmNvbT4NCj4gU2VudDogTW9uZGF5LCBEZWNlbWJlciA3LCAyMDI2
IDEyOjExIFBNDQo+IFRvOiBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14
ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IE11cnRoeSwgQXJ1biBSIDxhcnVuLnIubXVy
dGh5QGludGVsLmNvbT47IEthbmRwYWwsIFN1cmFqDQo+IDxzdXJhai5rYW5kcGFsQGludGVsLmNv
bT47IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc7IFZpbGxlIFN5cmrDpGzDpA0KPiA8dmlsbGUuc3ly
amFsYUBsaW51eC5pbnRlbC5jb20+DQo+IFN1YmplY3Q6IFtQQVRDSF0gZHJtL2k5MTUvYmFja2xp
Z2h0OiBDb252ZXJ0IEdPUCBQV00gbGV2ZWwgdG8gbml0cyBmb3IgVkVTQQ0KPiBsdW1pbmFuY2UN
Cj4gDQo+IFRoZSBwYW5lbCB0YXJnZXQgbHVtaW5hbmNlIGlzIG9ubHkgbWVhbmluZ2Z1bCB3aGVu
IHRoZSBwYW5lbCBpcyBpbiBEUENEDQo+IGJhY2tsaWdodCBjb250cm9sIG1vZGUuIFdoZW4gR09Q
IGxlYXZlcyB0aGUgcGFuZWwgaW4gUFdNIG1vZGUgd2UgcmVhZCBpdA0KPiBhcyAwIGFuZCBlbmFi
bGUgdGhlIGJhY2tsaWdodCBhdCAwIG5pdHMsIGxlYXZpbmcgdGhlIHNjcmVlbiBibGFjayB1bnRp
bCB1c2Vyc3BhY2UNCj4gcmVzdG9yZXMgdGhlIGJyaWdodG5lc3MuDQo+IA0KPiBSZWFkIHRoZSBs
dW1pbmFuY2UgZnJvbSBEUENEIG9ubHkgaW4gRFBDRCBtb2RlLiBPdGhlcndpc2UgY29udmVydCB0
aGUNCj4gY3VycmVudCBQV00gbGV2ZWwgdG8gbml0cywgZmFsbGluZyBiYWNrIHRvIG1heCBpZiB0
aGUgUFdNIGlzIG9mZi4NCj4gDQpQcm9iYWJseSBhIGZvbGxvdyB1cCBmb3IgdGhpcyBwYXRjaA0K
SW4gaW50ZWxfZHBfYXV4X3Zlc2Ffc2V0dXBfYmFja2xpZ2h0KCksIHB3bV9mdW5jcy0+c2V0dXAo
KSBydW5zIG9ubHkgaWYgIWF1eF9zZXQgfHwgIWF1eF9lbmFibGUsIG1vZGlmeWluZyB0aGlzIGlm
IHRvIGlmICghYXV4X3NldCB8fCAhYXV4X2VuYWJsZSB8fCBjdXJyZW50X21vZGUgIT0gRFBDRCkg
dGhlbiBwd21fZnVuY3MtPnNldHVwKCkNCg0KDQo+IEZpeGVzOiA4ZDUwMjkzM2FjMjAgKCJkcm0v
aTkxNS9iYWNrbGlnaHQ6IFNldHVwIG5pdHMgYmFzZWQgbHVtaW5hbmNlIHZpYQ0KPiBWRVNBIikN
Cj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcgIyB2Ni4xOCsNCj4gQ2xvc2VzOiBodHRwczov
L2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvZHJtL2k5MTUva2VybmVsLy0vd29ya19pdGVtcy8xNTY3
MQ0KPiBTdWdnZXN0ZWQtYnk6IFZpbGxlIFN5cmrDpGzDpCA8dmlsbGUuc3lyamFsYUBsaW51eC5p
bnRlbC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IFN1cmFqIEthbmRwYWwgPHN1cmFqLmthbmRwYWxA
aW50ZWwuY29tPg0KPiAtLS0NCg0KUmV2aWV3ZWQtYnk6IEFydW4gUiBNdXJ0aHkgPGFydW4uci5t
dXJ0aHlAaW50ZWwuY29tPg0KDQpUaGFua3MgYW5kIFJlZ2FyZHMsDQpBcnVuIFIgTXVydGh5DQot
LS0tLS0tLS0tLS0tLS0tLS0tLQ0KDQo+ICAuLi4vZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcF9h
dXhfYmFja2xpZ2h0LmMgfCAyMyArKysrKysrKysrKysrKysrKy0tDQo+ICAxIGZpbGUgY2hhbmdl
ZCwgMjEgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwX2F1eF9iYWNrbGlnaHQuYw0KPiBi
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHBfYXV4X2JhY2tsaWdodC5jDQo+
IGluZGV4IGRjMmYwZjMwODhhOS4uMmRjMzBjYzk2ZTU4IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJz
L2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwX2F1eF9iYWNrbGlnaHQuYw0KPiArKysgYi9k
cml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwX2F1eF9iYWNrbGlnaHQuYw0KPiBA
QCAtNTM0LDYgKzUzNCwyMCBAQCBzdGF0aWMgdm9pZCBpbnRlbF9kcF9hdXhfdmVzYV9kaXNhYmxl
X2JhY2tsaWdodChjb25zdA0KPiBzdHJ1Y3QgZHJtX2Nvbm5lY3Rvcl9zdGF0ZQ0KPiANCj4gaW50
ZWxfYmFja2xpZ2h0X2ludmVydF9wd21fbGV2ZWwoY29ubmVjdG9yLCAwKSk7ICB9DQo+IA0KPiAr
c3RhdGljIHUzMiBpbnRlbF9kcF9hdXhfdmVzYV9sZXZlbF9mcm9tX3B3bShzdHJ1Y3QgaW50ZWxf
Y29ubmVjdG9yDQo+ICsqY29ubmVjdG9yLCBlbnVtIHBpcGUgcGlwZSkgew0KPiArCXN0cnVjdCBp
bnRlbF9wYW5lbCAqcGFuZWwgPSAmY29ubmVjdG9yLT5wYW5lbDsNCj4gKwl1MzIgbGV2ZWw7DQo+
ICsNCj4gKwlpZiAoIXBhbmVsLT5iYWNrbGlnaHQucHdtX2VuYWJsZWQpDQo+ICsJCXJldHVybiBw
YW5lbC0+YmFja2xpZ2h0Lm1heDsNCj4gKw0KPiArCWxldmVsID0gaW50ZWxfYmFja2xpZ2h0X2xl
dmVsX2Zyb21fcHdtKGNvbm5lY3RvciwNCj4gKwkJCQkJICAgICAgIHBhbmVsLT5iYWNrbGlnaHQu
cHdtX2Z1bmNzLQ0KPiA+Z2V0KGNvbm5lY3RvciwgcGlwZSkpOw0KPiArDQo+ICsJcmV0dXJuIGxl
dmVsID4gcGFuZWwtPmJhY2tsaWdodC5taW4gPyBsZXZlbCA6IHBhbmVsLT5iYWNrbGlnaHQubWF4
OyB9DQo+ICsNCj4gIHN0YXRpYyBpbnQgaW50ZWxfZHBfYXV4X3Zlc2Ffc2V0dXBfYmFja2xpZ2h0
KHN0cnVjdCBpbnRlbF9jb25uZWN0b3INCj4gKmNvbm5lY3RvciwgZW51bSBwaXBlIHBpcGUpICB7
DQo+ICAJc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXkgPSB0b19pbnRlbF9kaXNwbGF5KGNv
bm5lY3Rvcik7IEBAIC01ODQsOA0KPiArNTk4LDEzIEBAIHN0YXRpYyBpbnQgaW50ZWxfZHBfYXV4
X3Zlc2Ffc2V0dXBfYmFja2xpZ2h0KHN0cnVjdA0KPiBpbnRlbF9jb25uZWN0b3IgKmNvbm5lY3Rv
ciwNCj4gIAkJCXBhbmVsLT5iYWNrbGlnaHQubWF4ID0gNTEyOw0KPiAgCQkJcGFuZWwtPmJhY2ts
aWdodC5taW4gPSAwOw0KPiAgCQl9DQo+IC0JCXBhbmVsLT5iYWNrbGlnaHQubGV2ZWwgPQ0KPiBp
bnRlbF9kcF9hdXhfdmVzYV9nZXRfYmFja2xpZ2h0KGNvbm5lY3RvciwgMCk7DQo+IC0JCXBhbmVs
LT5iYWNrbGlnaHQuZW5hYmxlZCA9IHBhbmVsLT5iYWNrbGlnaHQubGV2ZWwgIT0gMDsNCj4gKwkJ
aWYgKGN1cnJlbnRfbW9kZSA9PQ0KPiBEUF9FRFBfQkFDS0xJR0hUX0NPTlRST0xfTU9ERV9EUENE
KSB7DQo+ICsJCQlwYW5lbC0+YmFja2xpZ2h0LmxldmVsID0NCj4gaW50ZWxfZHBfYXV4X3Zlc2Ff
Z2V0X2JhY2tsaWdodChjb25uZWN0b3IsIDApOw0KPiArCQkJcGFuZWwtPmJhY2tsaWdodC5lbmFi
bGVkID0gcGFuZWwtPmJhY2tsaWdodC5sZXZlbCAhPSAwOw0KPiArCQl9IGVsc2Ugew0KPiArCQkJ
cGFuZWwtPmJhY2tsaWdodC5sZXZlbCA9DQo+IGludGVsX2RwX2F1eF92ZXNhX2xldmVsX2Zyb21f
cHdtKGNvbm5lY3RvciwgcGlwZSk7DQo+ICsJCQlwYW5lbC0+YmFja2xpZ2h0LmVuYWJsZWQgPSBm
YWxzZTsNCj4gKwkJfQ0KPiAgCX0gZWxzZSBpZiAocGFuZWwtPmJhY2tsaWdodC5lZHAudmVzYS5p
bmZvLmF1eF9zZXQpIHsNCj4gIAkJcGFuZWwtPmJhY2tsaWdodC5tYXggPSBwYW5lbC0+YmFja2xp
Z2h0LmVkcC52ZXNhLmluZm8ubWF4Ow0KPiAgCQlwYW5lbC0+YmFja2xpZ2h0Lm1pbiA9IDA7DQo+
IC0tDQo+IDIuMzQuMQ0KDQo=
