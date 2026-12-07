Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796633864;
	b=IX8bCbl53+6sNTOJykKFYq/2JwRjuYxXOiDvjimUq0EXhDrnlQ4CB57dm4OuqTsoQN0l
	 yh5VbySWdR82lD7mYr8ZEJVou4zbeEbUMf7KVvf+ONl/zY6UF7TILL6SBUUMMXEyFkM5T
	 cO2hRqd7xuVHwZwn42SRlvqS7A7e06FVM6saDPb8nodKV1acPJ7xyUd3QnGjb56yTVyxs
	 zlt+vVWOwqYopiHYF0saWSO6RZH1NpHCh1EQzq+nm4A4tU8cgq+aQaXYInxS+xvTjWgEJ
	 ijhccWfeUP8IoN1f9J5Y4/SyPm3HLrJBhIhs3FiKAv3f09hDuLYf8jXckLdk+7Y/Z7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633864;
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
	bh=BL+fey9Ji/PO/+cHcjLPkUlYN6f65BA3kepWvhbIvfs=;
	b=g9MpLniO+xY/sGM2yved3zuJOKz3HnL5rWJMEdxpso74qoX8sgsr6VcwcD/uSaGLFRet
	 B5SjgmfK9rM4O4vhDiDTdrJGw8l0dGfh7rsXoa7nz1MCWAVmuyLhqpaa0MxcI9FmP0VI/
	 IcDct9BmwBUhyKWmYlyGpzn7xTF+2dhbRzOIoJ6WyNWaEwH4rHpGD32A1NoLI25B3mwNX
	 Jta2Kvw/IymQgvmVGx3QfXhFpMpNEqESNiVof6EQz/cwvP+8xeGIhHQubbHoPqF3Y4/A1
	 KqE2eiTfAbnUW93jxDASgV0iCFEfvpPXHNNVoRJt7OgFMjOpY2O/QMA0RBZorbpFcbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UPXiQWkg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 640E4606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 640E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UPXiQWkg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796633863; x=1828169863;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=BL+fey9Ji/PO/+cHcjLPkUlYN6f65BA3kepWvhbIvfs=;
  b=UPXiQWkgMyW/Ym6O4sy04sgjkebJw1JP5TdxRG4SFnSUqFbu5jWnQnDC
   UZJYMwGQ8glNufh9mAU/jpDGUqpog0rm8d2HhMmFsDoymh+JCCGeHvOyU
   xAPkxzs50nLxSZt9OURPhzKcdMiXc4qCkYaQ/IugwKaBmMEIKrtN9rR4M
   HAmhd+Oz0TZFaTmGRa8Yt+M4AivlVJfQr9zVipFTkfFq3EulSynTLVLAO
   tAkvBt8xSPk1TkI/pakSHfpCiJn2K2vWjnAM/obUCAo6BDvTB/MaA1T28
   3gGUVxE36SBFybPnbab0cgRPyuMPAIDxIPJy+dIeZFpGZSWTl1fgCnsPg
   w==;
X-CSE-ConnectionGUID: SdVk4npXRfaY6Di9iPnwgQ==
X-CSE-MsgGUID: W4lyH/rhQ5yg05NGFr3WxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="289322"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="289322"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:57:42 -0800
X-CSE-ConnectionGUID: dA/LF5N2SdiY25D+kUc4tg==
X-CSE-MsgGUID: HkvSEvOHQLyH7DU6e9sy0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14565919"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 00:57:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 00:57:41 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 00:57:41 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.24)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 00:57:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fLBKHEjiBHzLTaXjQb+rVPi4Oj5Tmy50hztl49YFAiQh7Aki33+t6I103o4pfnSkLEyc3EmSqqqVLVdT04MvDeFrNFbwYHhHd7IP3FzrMXCgDS3wMNKlq5Q2EoAzcXu6b6VTyCSop339vyp6/SF+a9W4cU3pfbBojeK5jiQrlTm5FCKktSIrCFaPp8q27NocJ5vp91KoFdlpYp/V5H/FxD/Za9h0zBQheVEPh+5mXeklg6awLO8+g9HAt9EbhdyMcQNC3EGdN4owVOjwfSe21ZYpuWpye8M/C6o6TyGkFD1N5Dp4tCivKvgQgPvJ6fWT0ZbEfdDbqd7tqVYqETVZDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BL+fey9Ji/PO/+cHcjLPkUlYN6f65BA3kepWvhbIvfs=;
 b=EsQHzYKD3aogCNPrnLWXrahrO2qYQMzYBriXTXtRHoI8Pd+bWXnF+ACYET8+XqACJwDqofCNYGiBbzqQq9noHgfMvhfBhRIxS9LhnRT+NegGJuTJHdkqrTtssAQDsLkEj5mPb37tSQiPNRKkvpvHbUZkaAadAxbSLha/7crAFyP/OjT6rkJ69gN74pTJ1vwer+ZMgOm9f6fc0VmMNeVLvsBwISfI/12+sOKMIlYHjSfwKXCCYjKgvli0ebeUhsxpbF1mMpw0pymUG7XOvuz9A5fLGvJ4F1Lb7HNSXaxBRl2xEzx8pCZm3rVyZKsAGxmG7FEQByeY/jBnndMG8tGf0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by DM4PR11MB5296.namprd11.prod.outlook.com
 (2603:10b6:5:393::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 08:57:38 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 08:57:38 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Murthy, Arun R" <arun.r.murthy@intel.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>,
	=?utf-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Subject: RE: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for
 VESA luminance
Thread-Topic: [PATCH] drm/i915/backlight: Convert GOP PWM level to nits for
 VESA luminance
Thread-Index: AQHdhhX6bqIVby4mtUiQGXM6RnEQz7dRRJ6AgAABBIA=
Date: Mon, 7 Dec 2026 08:57:38 +0000
Message-ID: <DS4PPFE901A304F6D322244582CCD83159AE3572@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261207064102.1508207-1-suraj.kandpal@intel.com>
 <SJ0PR11MB503992B2883F7AFDA588BC86BA572@SJ0PR11MB5039.namprd11.prod.outlook.com>
In-Reply-To: <SJ0PR11MB503992B2883F7AFDA588BC86BA572@SJ0PR11MB5039.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|DM4PR11MB5296:EE_
x-ms-office365-filtering-correlation-id: 2ee504cd-1df2-41e8-a221-08df544024c4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: kteBSwnzw854oHf7PT7s+QvVdcLHjlSvcfqETzPc2zcj3ExSnpWs/nm/GtctbjcXnldMpl0bjacvqck08PEATpmmqdeRfsZasnRhp0fJSBKUqZ/vfjzO3FStLq83Ft7gH4n9FUgf/Kn1RKCnEjXH6z3aOqvOdoZtxHhshH6VsXveQybAqkPn3nidjWvxCtw5LrFsHJwq7p7FhKyyBQr9AXmp6AXfT0erb0uXQgARe5j+DJY8Nlpg0zk1JW1SE8x+V3ZsjT4LYPLlhCUMHC2tgeflmuooTEAbd7UEAAdVJe9EMdSNytecCrLzw+ibi8BXJ7L25Amt/fVix8j7amX0I2kV+PiMxTdpNYcgWNiUebhWoCOiqyNNj5CYXIFyIyCBrG7z9DK1Awl4NhzseEJbdai+Ncu8peSA47TPLQUP+zUXoj1nOkQgDSE3oCe22MXWFUOK9LvS+Ni8fMUCqV1s5Gb6wnl7wfaLFDoGPM0AN8f6227irjnmMkOMksc/KNLURGz3t3Aw4vF8SrkMkV8t7dYBlCkKxNQ4hkXvLe/Qs7Asrgd9h5M/VCkwufpGRscjCwOvjMmQn5X6II5njhDDDfl7T1t+cR3rua5mUpLS1iO46srWmESTsqVpEu7u9sNfuiqVOvVPI1PL8KiYIqF8gemLWxG5pozgadl1fNV5f0M=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261021121427099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bGpvSk5TUkFmdEVOMEdlckpsdVpKQnpoUDdWWjdOL0t0NDVPVWVtbU5WR252?=
 =?utf-8?B?MHcyRkdrVzJvbVZjYnV1RDM1c0tSdjUrL0wxMExZRkFCRFZ0R2VqalNRWHdu?=
 =?utf-8?B?bGZzSXZKTmJmRkw4TXZocDN1Y2dqQW1PTmFzQkh5MUMyWjVVOHRpVXNYaFBv?=
 =?utf-8?B?UGRhazROTXVvUGgxQVF4THhDb1pLOExrbng5dnRsdVptNUUyU3lwZ2lWNHJU?=
 =?utf-8?B?UXFQMXdWSk9ZbGxxd0l4QVRzS3hncU5iN0lKUWR3WUN2bGx6Tm5MeWdnd1M1?=
 =?utf-8?B?STAySVVhZnBUblVUb2N4YXQ3a1RrYnV4SFBtQjNrM0RiYkFkNnJROUdldnRW?=
 =?utf-8?B?ZkxaTGdXNmN6NWdMTm42dnIvdlZRSnZ0SC9nSnRITEc0VXR3cmJWUkYxaHR0?=
 =?utf-8?B?Ry9RWFF6dWsxaHpJUUU1Y3o4WDhZYnduMFJuQmVpQXY5TWxaWGlqVDdNS2VB?=
 =?utf-8?B?WXRvU3l4aWc1YmFXMmFkVVdnTmpEdWpBQm1vL0lpY3lPRzljcVhuU1ZmOCtr?=
 =?utf-8?B?NGJvTldJZWxVS2FvYWgvQS9qRy9ldkNpU3pqT0t3Wkhad2VIcFpaRVBPcFZq?=
 =?utf-8?B?dHRKWE0waS9hRkhMOVl2bk12alJMekJkMHU4T2RINmtZdm5jakFPRGxabHBY?=
 =?utf-8?B?T3VhM3pPRjE5dm9aQ2QzTTF2U1VRWG03blNyVm5mN2tPQUxoWnBHUzQyZ3Qw?=
 =?utf-8?B?ZnpYaEdZQzBOY1pmbEk3anBIRDZuY09GSEhRVnI4SE03bzdHRXJjWW8vUGQv?=
 =?utf-8?B?Qnc4c1lTdzloYlBrS3dNaDA4d1BKUTdZL1pFaUk1ZW1FUnpnZXJkZUF2Vlkx?=
 =?utf-8?B?ai95bjZWUDJNVTNXKzJhb1FsZkRmTFd4aGRhM2laR0tOa3NuK01aZUV4ZjRC?=
 =?utf-8?B?b1pPTFFKMDhFYW1jNVdRRzNqZDhZNmZWbEdvRDN5VFlqQzdBRHJjYTNwTkxW?=
 =?utf-8?B?VURxZTBzQVlNNFZBbEY5UjFpbWUweGNHZFNhTXlEQ1BRRnNsRXJXcktsUHM5?=
 =?utf-8?B?OG9uc3htczVtM0ZSdU8yWlpnbHB5OC9LNG9pYXdDdUN5TjJURm5FQnc0WkJ5?=
 =?utf-8?B?RU5qTXcvQmpYbDV2YTJ6b2dIWGxzRmdtVmI3aE5zZ1J2NDRMWVFJZUQ0cFJo?=
 =?utf-8?B?NFVKQVhJVlZMZW4rZDgwUnJCc09MV29DVytQVDF5T0JsVHg4bWVRclB2bkk1?=
 =?utf-8?B?K0M5ejNRc3FmM2RFNmQ3b1RydDFOcFp5VzA4SDRZWUxyeTlraFFUdHBPVEll?=
 =?utf-8?B?WFZPT1NDWmNJZTBhd2FIaDNxbnJRL1N2aUROT2kzaEVUdExrTkZDN2g4TmVF?=
 =?utf-8?B?R1VMb0VsMWpheWYzUER3ajJGME5NOVVjYkhscUVMZG1NS3YwQkVxMW9LL3VO?=
 =?utf-8?B?ZGtuMisyR3cwN2krN21DbXJ4cTlYcTh3WkJKeVEzSm4yZ2pmcStGc2g0N0Zi?=
 =?utf-8?B?VWk3bzRnMENDdHQxMEx2MHRwOUpGcUNYVFNpa1ZxSzNqK3FKTWh5TlhjcGlT?=
 =?utf-8?B?WEhzVWZ1a3dxU0xwNEpRMUphVzdpNnFkTWtWenQ0UHM5RmhyQ1RrVjVvV2VN?=
 =?utf-8?B?NUc2ZFU5cDhIL0UwNGdxSGlKd2YvZnh6UEx2VURndjRNZG96TGxldU5Oa0h2?=
 =?utf-8?B?YXRRUTlUVmZWTnZtdVFPcHJmYk0yQmxJVlJOS0xWc3hBSmFQclNLdDVCZlZR?=
 =?utf-8?B?Rklaa3JuZW1QQm56eWlKSUJ4am81aVJ1N2RjOVJzWG1ONkZobHVEZEVhb3pk?=
 =?utf-8?B?UklTSjhwY3M4L3VqeWxGNUltZ2M2VHVGV1JlOTlxSmdOMUdwNTE3b0cyc3NH?=
 =?utf-8?B?MnZtWWNIb1cxOFRIQlM3QmpKbnNrYmZCQnhvZ3RPRUpPSnlEc2hRNzJxQmRx?=
 =?utf-8?B?UjhqWHpsaVVJaFhPcEV6V0E4ejFwOUNnM1BKb0JjT2JUbndsZW4zTklsZmRM?=
 =?utf-8?B?aHlNWGdzTWxZKzE3TWxMYnFWUTEwZ2NTTjE0eW5jVlB2OVkvR3ZTRlRUVS9N?=
 =?utf-8?B?aURhTTlWZVN3S1Zab1hSMXVVaWpXSktqQVh3M3A0dWUyWHNTZGRFQlZ1S1NP?=
 =?utf-8?B?YVVTZXRRVENYVkdEaGZrR0dSY3lNUm8wZU0yclFnMUgxOW9DTEwxKzIwYTZh?=
 =?utf-8?B?ZkhJdVpjY2NiN25jV3JiRVM0V2N0Z2plYXhVeHRhOTBTRmRMeVhDcGloeFEz?=
 =?utf-8?B?WVpla3JrQXFRaVFEME85S0M1Z2RERjJLcmk4emJNUTRRQmpSVXV0QzhLbEEy?=
 =?utf-8?B?R0tpTkwwUEdYancrS043dERtZ3B5dk02L1UwdC9FRy9JNkhjblJkTFhNQ2xC?=
 =?utf-8?B?ZnRUZExldUduRlJoQ0Y0VVlybVlwSHRmQ2hzMnJrU2NDaFdjU1g2dz09?=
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
X-Exchange-RoutingPolicyChecked: QlxuCVxcPTehaDANkS7SG1hiohbPDiujQuQ2U8LPWdyTCl1ZKornpfriuo6LbWHMj/evUlUw+pBqHXgsGo/0FK3L73U1bUoiDDlWIhoAVAx1fk2fsY91gZBfQESFqRHI1/DEf7sMyEMsd7B4ve8dEWnfQ6bx4W/cNvIPfpF+c2+VQdP2XV+SIefCXI1nAK/M33VaTqq4yG24853NwR3EAdLf2HO9cBNTSKGPVc2FOYaDPZShsfRBQ5gIB4i0smxNrcgUHbosGKutxuTOYN24TvrhWCasNUqxl6TH1mGVre8S4U7v8SU3ad/WdpNkpoD66/1FujKbvPaCMxV+Z0F/PA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ee504cd-1df2-41e8-a221-08df544024c4
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 08:57:38.0860
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Sc7okBAFlBQVAULlAA4IATDLZE9HRAJPVV310hzZvPb1zYMY+jMUsZa/25jNVbBXfJuHI62dGqJVJmWuXe8GaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5296
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTXVydGh5LCBBcnVuIFIg
PGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0KPiBTZW50OiAwNyBEZWNlbWJlciAyMDI2IDE0OjIz
DQo+IFRvOiBLYW5kcGFsLCBTdXJhaiA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+OyBpbnRlbC1n
ZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5v
cmcNCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc7IFZpbGxlIFN5cmrDpGzDpCA8dmlsbGUu
c3lyamFsYUBsaW51eC5pbnRlbC5jb20+DQo+IFN1YmplY3Q6IFJFOiBbUEFUQ0hdIGRybS9pOTE1
L2JhY2tsaWdodDogQ29udmVydCBHT1AgUFdNIGxldmVsIHRvIG5pdHMgZm9yDQo+IFZFU0EgbHVt
aW5hbmNlDQo+IA0KPiANCj4gPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiA+IEZyb206
IEthbmRwYWwsIFN1cmFqIDxzdXJhai5rYW5kcGFsQGludGVsLmNvbT4NCj4gPiBTZW50OiBNb25k
YXksIERlY2VtYmVyIDcsIDIwMjYgMTI6MTEgUE0NCj4gPiBUbzogaW50ZWwtZ2Z4QGxpc3RzLmZy
ZWVkZXNrdG9wLm9yZzsgaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+ID4gQ2M6IE11
cnRoeSwgQXJ1biBSIDxhcnVuLnIubXVydGh5QGludGVsLmNvbT47IEthbmRwYWwsIFN1cmFqDQo+
ID4gPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPjsgc3RhYmxlQHZnZXIua2VybmVsLm9yZzsgVmls
bGUgU3lyasOkbMOkDQo+ID4gPHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0KPiA+IFN1
YmplY3Q6IFtQQVRDSF0gZHJtL2k5MTUvYmFja2xpZ2h0OiBDb252ZXJ0IEdPUCBQV00gbGV2ZWwg
dG8gbml0cyBmb3INCj4gPiBWRVNBIGx1bWluYW5jZQ0KPiA+DQo+ID4gVGhlIHBhbmVsIHRhcmdl
dCBsdW1pbmFuY2UgaXMgb25seSBtZWFuaW5nZnVsIHdoZW4gdGhlIHBhbmVsIGlzIGluDQo+ID4g
RFBDRCBiYWNrbGlnaHQgY29udHJvbCBtb2RlLiBXaGVuIEdPUCBsZWF2ZXMgdGhlIHBhbmVsIGlu
IFBXTSBtb2RlIHdlDQo+ID4gcmVhZCBpdCBhcyAwIGFuZCBlbmFibGUgdGhlIGJhY2tsaWdodCBh
dCAwIG5pdHMsIGxlYXZpbmcgdGhlIHNjcmVlbg0KPiA+IGJsYWNrIHVudGlsIHVzZXJzcGFjZSBy
ZXN0b3JlcyB0aGUgYnJpZ2h0bmVzcy4NCj4gPg0KPiA+IFJlYWQgdGhlIGx1bWluYW5jZSBmcm9t
IERQQ0Qgb25seSBpbiBEUENEIG1vZGUuIE90aGVyd2lzZSBjb252ZXJ0IHRoZQ0KPiA+IGN1cnJl
bnQgUFdNIGxldmVsIHRvIG5pdHMsIGZhbGxpbmcgYmFjayB0byBtYXggaWYgdGhlIFBXTSBpcyBv
ZmYuDQo+ID4NCj4gUHJvYmFibHkgYSBmb2xsb3cgdXAgZm9yIHRoaXMgcGF0Y2gNCj4gSW4gaW50
ZWxfZHBfYXV4X3Zlc2Ffc2V0dXBfYmFja2xpZ2h0KCksIHB3bV9mdW5jcy0+c2V0dXAoKSBydW5z
IG9ubHkgaWYNCj4gIWF1eF9zZXQgfHwgIWF1eF9lbmFibGUsIG1vZGlmeWluZyB0aGlzIGlmIHRv
IGlmICghYXV4X3NldCB8fCAhYXV4X2VuYWJsZSB8fA0KPiBjdXJyZW50X21vZGUgIT0gRFBDRCkg
dGhlbiBwd21fZnVuY3MtPnNldHVwKCkNCg0KWWVzIHNvdW5kcyByaWdodCB3aWxsIGNyZWF0ZSBh
IHBhdGNoIGZvciB0aGlzIGFzIHdlbGwNCg0KUmVnYXJkcywNClN1cmFqIEthbmRwYWwNCg0KPiAN
Cj4gDQo+ID4gRml4ZXM6IDhkNTAyOTMzYWMyMCAoImRybS9pOTE1L2JhY2tsaWdodDogU2V0dXAg
bml0cyBiYXNlZCBsdW1pbmFuY2UNCj4gPiB2aWENCj4gPiBWRVNBIikNCj4gPiBDYzogc3RhYmxl
QHZnZXIua2VybmVsLm9yZyAjIHY2LjE4Kw0KPiA+IENsb3NlczoNCj4gPiBodHRwczovL2dpdGxh
Yi5mcmVlZGVza3RvcC5vcmcvZHJtL2k5MTUva2VybmVsLy0vd29ya19pdGVtcy8xNTY3MQ0KPiA+
IFN1Z2dlc3RlZC1ieTogVmlsbGUgU3lyasOkbMOkIDx2aWxsZS5zeXJqYWxhQGxpbnV4LmludGVs
LmNvbT4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBTdXJhaiBLYW5kcGFsIDxzdXJhai5rYW5kcGFsQGlu
dGVsLmNvbT4NCj4gPiAtLS0NCj4gDQo+IFJldmlld2VkLWJ5OiBBcnVuIFIgTXVydGh5IDxhcnVu
LnIubXVydGh5QGludGVsLmNvbT4NCj4gDQo+IFRoYW5rcyBhbmQgUmVnYXJkcywNCj4gQXJ1biBS
IE11cnRoeQ0KPiAtLS0tLS0tLS0tLS0tLS0tLS0tLQ0KPiANCj4gPiAgLi4uL2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfZHBfYXV4X2JhY2tsaWdodC5jIHwgMjMNCj4gPiArKysrKysrKysrKysrKysr
Ky0tDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAyMSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50
ZWxfZHBfYXV4X2JhY2tsaWdodC5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX2RwX2F1eF9iYWNrbGlnaHQuYw0KPiA+IGluZGV4IGRjMmYwZjMwODhhOS4uMmRjMzBj
Yzk2ZTU4IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50
ZWxfZHBfYXV4X2JhY2tsaWdodC5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlz
cGxheS9pbnRlbF9kcF9hdXhfYmFja2xpZ2h0LmMNCj4gPiBAQCAtNTM0LDYgKzUzNCwyMCBAQCBz
dGF0aWMgdm9pZA0KPiA+IGludGVsX2RwX2F1eF92ZXNhX2Rpc2FibGVfYmFja2xpZ2h0KGNvbnN0
DQo+ID4gc3RydWN0IGRybV9jb25uZWN0b3Jfc3RhdGUNCj4gPg0KPiA+IGludGVsX2JhY2tsaWdo
dF9pbnZlcnRfcHdtX2xldmVsKGNvbm5lY3RvciwgMCkpOyAgfQ0KPiA+DQo+ID4gK3N0YXRpYyB1
MzIgaW50ZWxfZHBfYXV4X3Zlc2FfbGV2ZWxfZnJvbV9wd20oc3RydWN0IGludGVsX2Nvbm5lY3Rv
cg0KPiA+ICsqY29ubmVjdG9yLCBlbnVtIHBpcGUgcGlwZSkgew0KPiA+ICsJc3RydWN0IGludGVs
X3BhbmVsICpwYW5lbCA9ICZjb25uZWN0b3ItPnBhbmVsOw0KPiA+ICsJdTMyIGxldmVsOw0KPiA+
ICsNCj4gPiArCWlmICghcGFuZWwtPmJhY2tsaWdodC5wd21fZW5hYmxlZCkNCj4gPiArCQlyZXR1
cm4gcGFuZWwtPmJhY2tsaWdodC5tYXg7DQo+ID4gKw0KPiA+ICsJbGV2ZWwgPSBpbnRlbF9iYWNr
bGlnaHRfbGV2ZWxfZnJvbV9wd20oY29ubmVjdG9yLA0KPiA+ICsJCQkJCSAgICAgICBwYW5lbC0+
YmFja2xpZ2h0LnB3bV9mdW5jcy0NCj4gPiA+Z2V0KGNvbm5lY3RvciwgcGlwZSkpOw0KPiA+ICsN
Cj4gPiArCXJldHVybiBsZXZlbCA+IHBhbmVsLT5iYWNrbGlnaHQubWluID8gbGV2ZWwgOiBwYW5l
bC0+YmFja2xpZ2h0Lm1heDsNCj4gPiArfQ0KPiA+ICsNCj4gPiAgc3RhdGljIGludCBpbnRlbF9k
cF9hdXhfdmVzYV9zZXR1cF9iYWNrbGlnaHQoc3RydWN0IGludGVsX2Nvbm5lY3Rvcg0KPiA+ICpj
b25uZWN0b3IsIGVudW0gcGlwZSBwaXBlKSAgew0KPiA+ICAJc3RydWN0IGludGVsX2Rpc3BsYXkg
KmRpc3BsYXkgPSB0b19pbnRlbF9kaXNwbGF5KGNvbm5lY3Rvcik7IEBADQo+ID4gLTU4NCw4DQo+
ID4gKzU5OCwxMyBAQCBzdGF0aWMgaW50IGludGVsX2RwX2F1eF92ZXNhX3NldHVwX2JhY2tsaWdo
dChzdHJ1Y3QNCj4gPiBpbnRlbF9jb25uZWN0b3IgKmNvbm5lY3RvciwNCj4gPiAgCQkJcGFuZWwt
PmJhY2tsaWdodC5tYXggPSA1MTI7DQo+ID4gIAkJCXBhbmVsLT5iYWNrbGlnaHQubWluID0gMDsN
Cj4gPiAgCQl9DQo+ID4gLQkJcGFuZWwtPmJhY2tsaWdodC5sZXZlbCA9DQo+ID4gaW50ZWxfZHBf
YXV4X3Zlc2FfZ2V0X2JhY2tsaWdodChjb25uZWN0b3IsIDApOw0KPiA+IC0JCXBhbmVsLT5iYWNr
bGlnaHQuZW5hYmxlZCA9IHBhbmVsLT5iYWNrbGlnaHQubGV2ZWwgIT0gMDsNCj4gPiArCQlpZiAo
Y3VycmVudF9tb2RlID09DQo+ID4gRFBfRURQX0JBQ0tMSUdIVF9DT05UUk9MX01PREVfRFBDRCkg
ew0KPiA+ICsJCQlwYW5lbC0+YmFja2xpZ2h0LmxldmVsID0NCj4gPiBpbnRlbF9kcF9hdXhfdmVz
YV9nZXRfYmFja2xpZ2h0KGNvbm5lY3RvciwgMCk7DQo+ID4gKwkJCXBhbmVsLT5iYWNrbGlnaHQu
ZW5hYmxlZCA9IHBhbmVsLT5iYWNrbGlnaHQubGV2ZWwgIT0NCj4gMDsNCj4gPiArCQl9IGVsc2Ug
ew0KPiA+ICsJCQlwYW5lbC0+YmFja2xpZ2h0LmxldmVsID0NCj4gPiBpbnRlbF9kcF9hdXhfdmVz
YV9sZXZlbF9mcm9tX3B3bShjb25uZWN0b3IsIHBpcGUpOw0KPiA+ICsJCQlwYW5lbC0+YmFja2xp
Z2h0LmVuYWJsZWQgPSBmYWxzZTsNCj4gPiArCQl9DQo+ID4gIAl9IGVsc2UgaWYgKHBhbmVsLT5i
YWNrbGlnaHQuZWRwLnZlc2EuaW5mby5hdXhfc2V0KSB7DQo+ID4gIAkJcGFuZWwtPmJhY2tsaWdo
dC5tYXggPSBwYW5lbC0+YmFja2xpZ2h0LmVkcC52ZXNhLmluZm8ubWF4Ow0KPiA+ICAJCXBhbmVs
LT5iYWNrbGlnaHQubWluID0gMDsNCj4gPiAtLQ0KPiA+IDIuMzQuMQ0KDQo=
