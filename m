Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030034;
	b=r8bY6lf282n9yD9yyfumMdTkCh+L2vgEV3vLAj3cCVQHfLf/KmjWCTDcmQFYbO3GZjfh
	 0kyGcc9M/XQfwseHvLzdXC+RpakRZuplUYQRERbeCPF8kg/Adr25lMyAU8Lgz2+6zf+ZZ
	 NG/dzz9Wnus6vCT33qJn4xGD6ZjQOoRCTOTiOAjPpZjnifWHDtrOZH16mlFSTz7wMtxa0
	 CcqjOdtozSQliajrI6/mAsfRaeXS/cO7cRaZSxqFzqVQzCv2JPJIdzOMN9MLV0j7vWRya
	 IFux3+VkFSEutHVAi3O/26vCUintbtMPy4000ruTU1iJZurSPt1zJ3QF1ktNGji0R+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030034;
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
	bh=q07VmmSTIq82agZLTgNdp2YkyZhbC4nJOKc66Pc8ZjA=;
	b=bSybSHoXthJLNMB2aWjHN+OhZT+3nQOx2CDgnh4JeYBbKAhi964uLs6NbXy48TDVLHfE
	 FvXkzpQHapguIenBog+T4lLbtjUXT4BSmq9uwk6VNQcEkajPkLaoasGoBU9dLLuLdjY4D
	 IN8+tzut5kWMqriPxs/58pczcSYye+TZHzRN4jaNr8JpcxlbkQ1p3EuFTc2ZtAm2cBBMr
	 LNVmf/znTtDmMlPU1YaDc7WZlu3EYKdhsDUOznGDQ5DzAZdUBLcuLTJN7zia7DBoU6xPW
	 u4c7TnQTVlbI+fizk80f84a4SWaturalXSA+bjzpwkfIUtigDiTXMjMTCSmy4qn6Cjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SYWWGn8x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233F5606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 233F5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SYWWGn8x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796030034; x=1827566034;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=q07VmmSTIq82agZLTgNdp2YkyZhbC4nJOKc66Pc8ZjA=;
  b=SYWWGn8xebMCCVZKqtscb2ZfTTkoZmdFtBZCJosDa9+E81uzlA9yPpXX
   NGFqbDEd9h6rc7hIo/5gefKNQDthUJXeDaJXEMEGh/xQn4KTcSB1IXM5m
   7442jkkZJWcTzXywzmjS1t3uX7wiqVPeedW1iVUmd2ZOn8NFvh1BLemky
   D8wsopdvPTf1TUei2i8WwQxWIWrlrZwGH6mRTOm9+kuo0DB3m53rcPE6E
   WToYSo0/5pTo7cHD5YvxmJ3wS8V28ustphTm9OMPd662m+o3LFK9lVQge
   kNK1DEbVxGenEnlrMLC2qb8jqJfIuOfg4g8nwCLSZLKLZOCDayig7nq/M
   w==;
X-CSE-ConnectionGUID: ZZeZD62UTMS42p9m543PWg==
X-CSE-MsgGUID: hDe2q2MnQoG6J6qCpgtHDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4752285"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4752285"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:13:53 -0800
X-CSE-ConnectionGUID: E7K8fs+qQBaQTaSomIHD4A==
X-CSE-MsgGUID: WqeyrFhATWiTbpmg7mv3rQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12788276"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:13:53 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:13:51 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 01:13:51 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.51) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 01:13:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y2D3jQ1hzCthtZwIaGcTFs7A+dzEgUG2/cjkOuE9WPt6XoQpVfQi+TfyFbg6bq+TmwZgFUVopDT6fMVzZIgQVA3Cb5ZRKEzIoFo8sreGR2mLEcfcCNK3Y9y4UvXH8Ost5pL4+wmz6YAQc8KXbPaby9D+l/LXcG+/lpy50APMR2RzFRlIqJcGgnTsKE1U0RiNUo8k3U+Sg2bjIDmVp1db1IfgXKE3OUtiSq3dkkvK2EdLThmkUe3LNE9qn+VQJLOhSxiDTGrHBqrHzaO1mz9GoiiR5V+kKgdb9mR2DCOZ9yZSY3YccaZKezgZSyEK5fQzkQ9HAQcnG84wsG1IKwr8iw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q07VmmSTIq82agZLTgNdp2YkyZhbC4nJOKc66Pc8ZjA=;
 b=leLKJ/A1dcF8Efti3FyfE5LuLWuoVpJFHrciJ5Ev4zKyGiyOPjzexA8mHDhukbfRdl0n0rcO4bfZlcyX+Uy3UaMIAO47V7KUOgN+A7zj70R7boY2qV84UrN2yziRRLEYHZASrmR7A/FxHPm0RddhcT+aWHFcUn0AWFkBTwuR9sxnl+hgOIMe3txbYFjmSLLdrAq9+cimZ0KpASqmW9d47kXDvcoz2HQUPGxDFMJxhFSFRnqB8FGU4Dq6RSvUZcPgnUIaeIzs5M12WMSVrBIJ9+TjieF3W9lYuM3Ppa8VS0PGeFmYfO5cXQ0lzGCfFIP8p6yuedXHXZX12EgwGUwooQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by IA3PPF8627DB357.namprd11.prod.outlook.com (2603:10b6:20f:fc04::c9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 09:12:01 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 09:12:01 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Kandpal, Suraj" <suraj.kandpal@intel.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Deak, Imre" <imre.deak@intel.com>, "Syrjala, Ville"
	<ville.syrjala@intel.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v2] drm/i915/pps: Reject eDP ports whose PPS is already in
 use
Thread-Topic: [PATCH v2] drm/i915/pps: Reject eDP ports whose PPS is already
 in use
Thread-Index: AQHdfJTpJpCtK2sPiUyh6q8rxOiaWbdGXFeA
Date: Mon, 30 Nov 2026 09:12:01 +0000
Message-ID: <MW4PR11MB6570099276B3419EB39DC81DEF4E2@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261123050422.3130438-1-suraj.kandpal@intel.com>
 <20261125042428.13167-1-suraj.kandpal@intel.com>
In-Reply-To: <20261125042428.13167-1-suraj.kandpal@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|IA3PPF8627DB357:EE_
x-ms-office365-filtering-correlation-id: 27e59376-6fdf-476a-ac28-08df4ec1fe49
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|10070799003|23010399003|366016|1800799024|376014|11063799006|4143699003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info: 5e7SN1zw8AuaFQx5tMajwZCyVds5CiS+qvPinSY3l2u+TsgalyqP0IpwpzwDwlFIXrbbjlkhR4+0mqijYc8r6ZO+ERZl3Jrrig4l8kqNE7XXFbdb9HbUC1alSZHKUic75bAIvdnCGXDxIvLq7xzZzahQfGisN0hZQt2KFjIH3Uc1ORbjVaN4uBYXu6WQFQS1MhKnpMK0J5WLFt+fjZFuK1bDaOY1NqYuLL0psCgSdVOTMz9rSGYFcRnVR2y0VgnMXS86G6s4EKmOmBY08ORwXf6b9iTLrMG9qmt8O6mERSGGObU35604SB3Ez5X+56pRZuh1ntzzl40eMM9EWtz59UapCDVck8vfTIq2L0+QQimelmfgtxegbO3+9SSNR2UsZjEgMFaXM4KjMdH1YJOJ0fgUm+BcisHVFrSCGJUqLywjjBZdEx0K++vKr8BxD2RcS2RD+RAhKf42+3DYGYM581DQxrd82JNftWklWLOH8TBP2VdUfg4O06yWAOqYXPOvK9/L/r08a4lxzvc+UZGhaEXdfpHum0cgvdPIGPBZWsPkLpQPCZBocUTqJoRGvsNFOTcLXNLklUvm267cNQvQihcEnUB5B1oZlvda8uTCtRK0twiyzdwOyC9+s4geg6tua/ictPUTndevtJvYiZgeFIiijF6VZ17rDSx5wAI6RxU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6570.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OGhoOERHdDFhOENWeitLWTVEdytUYnJEdVdJbDBQd0w1Tm5VSm95ejlTT1JG?=
 =?utf-8?B?QTliMWlkT1EvSC9qYVhrcFQxZkxWTUlsdm9ML3Q5SU5QeXVxOVBic3ZFOWhi?=
 =?utf-8?B?U0hPMTdGbVNnZ3VtS084Y1kxMUhXeThwNWkzanR5STdHNERTUFVDYXp4VzE4?=
 =?utf-8?B?RnEwMjBlbEJoQ0FRc0xZck12WUVVM0RtSm8vKzBjTStSSW9VYThWRVFBeVFT?=
 =?utf-8?B?OUxSZllmRzBiaFVaVG9zNFpxZUs0S1QvL1htN3hGTXRsUlJkTXlQdnh5eUFP?=
 =?utf-8?B?QWhuc2lEem02QzYvaW9YaTk1TFQrMk5VMXV2Ykh1clh5aDFCa0tQeHVkQ1hh?=
 =?utf-8?B?TU9HL1lmSGQ3WUpxOUgyaEtWZ3Y5aFpNam9Rd1dJMkZEOWVxQXNHS1M1S3g0?=
 =?utf-8?B?cWxpN1pEZWtsZHlPdG4rUVZWVzRZRTBLOGxzR2VJMlIzSEdON0NSWlhhYXhz?=
 =?utf-8?B?RXY2UmlldWxFR3dJV0krMFc4V1JZNHZCbFcvRTFDRWJUdGlEQmo5ZnJaVzl4?=
 =?utf-8?B?eGpFU1JIZG13OTlCOVRTa0EwOTllVlVsL1FwWGx1UVZpbEtXMFNpdHFHbExK?=
 =?utf-8?B?OFAvbnhOWlVVb3huV1V6b2F0MkxTNkZjOSsvNTk5RFdnU2IzbXB5VnZCTDN1?=
 =?utf-8?B?RG9TWTZKZlpOK0t1bHh6SnBJS1VsWTU4TmxueVZiSGZmNDVram5odS9Ka1FB?=
 =?utf-8?B?V0xkbm9ZdmJqL1dsOVYxdnZOV3dxd2ROWEJaUmpTMGFHei9ZeHhCcFZGbFRH?=
 =?utf-8?B?UmJyVDA3ZWxobjFuSGlaWkhta3ZRT3BFcC94UUV3Q1lwUFphTXFBc01QMk93?=
 =?utf-8?B?d1ZNdHhFVWJ1K2tTUHRtbzEyYlBENDlUSnh1bWFObUU3bVJsQjZZNnNWdzlE?=
 =?utf-8?B?NExLQ1FXMVV5dmFqWkpxVU1vbzNRTVAxNUNHdXhFcW05UmVsRjFpRjRERjBh?=
 =?utf-8?B?aVBySzJzMVkxQ1Q0UVo5U0lJU1BoYmdISzRVaEQvSkxLdW1HeW5yNFdVN2Zy?=
 =?utf-8?B?REF5SXBaZWxhTWUrR2NqdURSTnRDbjRQaXVzZll2S05HT1RVd2JxK0N3MlBZ?=
 =?utf-8?B?UW1mUVZWWVF4Wm53MzZFSlJSZnRzalVOajRTTVV1ZHpuMDlGbldCd3k1QU16?=
 =?utf-8?B?ZDEvVkprcWNnZmVGbGhGRlAxY0s4MjFxN0VXekFiekZwVTBveWdobm45SUE3?=
 =?utf-8?B?T00rcW1TWFAxWm5ONDFMZ3UwYlBuWE5NbTlBRWVFM1IvZTAxSzR3RHk1M0dF?=
 =?utf-8?B?SU90SEs2Q0Q1eVU2cXcyZlFRL0JVM0dEdHVVUmlpaXBBUkMySWFjVUNmTjRz?=
 =?utf-8?B?QW4wSDdNUXl2TkhXZExCdG1FSDFBb2hBandEaTZHR2o3VXkwWTdhWVVONGk5?=
 =?utf-8?B?VlcrTDBZd2l5ZXlQbWNUZUY5aEdvYWFuZkd4Q0hOU09acHl6UlkyRzZ1WjFp?=
 =?utf-8?B?aUxhUFdScGRiUmxFLzBOSUMya2VEa1hJVjZUcE42THkyWnpLRzU2UUZGSnB6?=
 =?utf-8?B?N21vRE92N3ppRDdMQktuMTFQVkF6UWpueFJqV3QrOEtpdEVpUW5HdDRWQWZ1?=
 =?utf-8?B?T2RXNWU5b1IvMGEvOTQ3RGxUbTY4clN3RGVVTEpCYjM3Q2xjRm52eC9NRmR5?=
 =?utf-8?B?eWpxbjgvcTYweHZVK3c5SDRsK3JMQXZ6UXlEUWsxTnlVSnVQSE9WcVVIUU1Q?=
 =?utf-8?B?ZXFtZXQwZnVoWkM2NXBwTEVhZmxlbDcvbVcvK3YyWHZYaU5rdHpQNDFqOEhK?=
 =?utf-8?B?Y3Jkb2QzN1JSZENIL3FWV0NvcEhOTTY1M0Izb21yTENONlBHSkd6akVmem1M?=
 =?utf-8?B?QTJIOHpJQmFIUVdiQlVlaGh5bzVFWDRvTDhOd25Ud2s2Z2YzaVQ4Ty9aMEN6?=
 =?utf-8?B?TktjUEozYnFMUTFIbjRORm1KMFFPRjNqS2V5SGVkMGd1cnMycjBGVERyYjh1?=
 =?utf-8?B?SDh5MGhpSktDWUxhMUg5Y0xEVHhPL2MwMzlkU0x5b29Wdy9KU2grSHo0RS9n?=
 =?utf-8?B?a1lRMEFiZXUvdXUrQTYxb2NCek9aVGJGZjR6RWdrM3lIL3J0QXBMU2lua25G?=
 =?utf-8?B?Tyt3MUlrMFJKLzcrUXNmd2oyWnZ4TTN1OXpac2UrVU9yNUFkQ3NscGdiRy93?=
 =?utf-8?B?YS94S3JWcmFrRHUxclhuRkNJSHU4Q1RKSXdZTDZoTEhDaFpnY0tBMnJZcEtK?=
 =?utf-8?B?dWFvazFGYVFzMW56ZXY0NWxZV0NUUW91N0FyUlZ4bmdZazFPNlN4STZtNUpW?=
 =?utf-8?B?ZmRBTEU0KzJmOWd2bEttU0RXb1RsS0t4Ry8yRGNBVXlGU3RCTjZVU0NYZ0NG?=
 =?utf-8?B?QXdvZWViTHpYK2U4YmlVNktmcHF3dndVUDgrR1BuMFEyeXJBdG5McGFSck5J?=
 =?utf-8?Q?Fr4zhKmdORjWx7I0yjUpXUK+pQ5DTM2nOfjoC?=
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
X-Exchange-RoutingPolicyChecked: TMoeNjqnPqCP1wsuR82mrnMZ7Z9JfZKdT4jLlp59DSpFXOOMLY4OtGNRr9I+VVg5VLLuBB1bu5p4V5IhK3QxWFzIMcyd/OaV+T8oi2uOBbs9wqmXVMNpWfkVRRbex+DPySpLHz76BXb1WsaNqWRF0J7OtwaqHvmYWl9hFsTV2Rqz+lVmJQRNegy8RIMDV2RkB5hRIee6mGlS1eQ9jKfNsc1OPO6QrJOe21ZmMS2LWwOyMOylYOfciFFRJREcZ0KXU01m6qelIKAQOZdtGGO3HLRRf+R6ZJLi53n/7ZeSbnrQtO17StCOKUT1S03i2GDhPMH0bq7H/U9FmZF9mMh2ww==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27e59376-6fdf-476a-ac28-08df4ec1fe49
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 09:12:01.1682
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ym/WJyTVCNyPpI8czTQD21OLL0I0uQxzLtcVBCgnbUQm/VTQu7ZtR7I/mKTNv4QazPOVECxJVwZuokTELlE0NA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF8627DB357
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBLYW5kcGFsLCBTdXJhaiA8c3Vy
YWoua2FuZHBhbEBpbnRlbC5jb20+DQo+IFNlbnQ6IFdlZG5lc2RheSwgMjUgTm92ZW1iZXIgMjAy
NiA2LjI0DQo+IFRvOiBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBs
aXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IERlYWssIEltcmUgPGltcmUuZGVha0BpbnRlbC5j
b20+OyBTeXJqYWxhLCBWaWxsZSA8dmlsbGUuc3lyamFsYUBpbnRlbC5jb20+OyBLYWhvbGEsIE1p
a2EgPG1pa2Eua2Fob2xhQGludGVsLmNvbT47IEthbmRwYWwsIFN1cmFqDQo+IDxzdXJhai5rYW5k
cGFsQGludGVsLmNvbT47IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogW1BBVENI
IHYyXSBkcm0vaTkxNS9wcHM6IFJlamVjdCBlRFAgcG9ydHMgd2hvc2UgUFBTIGlzIGFscmVhZHkg
aW4gdXNlDQo+IA0KPiBTb21lIFZCVHMgZGVjbGFyZSBhbiB1bnBvcHVsYXRlZCBlRFAgcG9ydCBu
ZXh0IHRvIHRoZSByZWFsIHBhbmVsIGFuZA0KPiBhc3NpZ24gYm90aCB0aGUgc2FtZSBQUFMuIFRo
ZSBnaG9zdCBwb3J0IGFkb3B0cyB0aGUgVkREIGJpdCB0aGUgcmVhbA0KPiBwb3J0IHR1cm5lZCBv
biwgYW5kIHdoZW4gaXRzIERQQ0QgcmVhZCBmYWlscyBpdCBjbGVhcnMgRURQX0ZPUkNFX1ZERA0K
PiB1bmRlcm5lYXRoIHRoZSByZWFsIHBvcnQuIFRoZSByZWFsIHBvcnQncyBWREQgcmVmZXJlbmNl
IGlzIHRoZW4gbmV2ZXINCj4gcmVsZWFzZWQsIGxlYWtpbmcgYW4gQVVYIHBvd2VyIGRvbWFpbiBy
ZWZlcmVuY2UgYW5kIGEgcnVudGltZSBQTQ0KPiB3YWtlbG9jazoNCj4gDQo+ICAgZHJtX1dBUk5f
T04oaW50ZWxfZHAtPnBwcy52ZGRfd2FrZXJlZikNCj4gICBpOTE1IHJhdy13YWtlcmVmcz0xIHdh
a2Vsb2Nrcz0xIG9uIGNsZWFudXANCj4gDQo+IFJlamVjdCBhbiBlRFAgcG9ydCBpbiBwcHNfaW5p
dGlhbF9zZXR1cCgpIGlmIGFub3RoZXIgZURQIHBvcnQgYWxyZWFkeQ0KPiB1c2VzIGl0cyBQUFMs
IGJlZm9yZSB0b3VjaGluZyB0aGUgUFBTLCBhbmQgZG9uJ3QgcGljayBhIFBQUyB0aGF0IGlzIGlu
DQo+IHVzZSB3aGVuIHRoZSBWQlQgZG9lc24ndCBzYXkgd2hpY2ggb25lIHRvIHVzZS4NCj4gDQo+
IEZpeGVzOiBiYTIxYmIyNDgxMGYgKCJkcm0vaTkxNTogUmVqZWN0IHVudXNhYmxlIHBvd2VyIHNl
cXVlbmNlcnMiKQ0KPiBDbG9zZXM6IGh0dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9kcm0v
aTkxNS9rZXJuZWwvLS93b3JrX2l0ZW1zLzE3MjMyDQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwu
b3JnICMgdjcuMCsNCg0KUmV2aWV3ZWQtYnk6IE1pa2EgS2Fob2xhIDxtaWthLmthaG9sYUBpbnRl
bC5jb20+DQoNCj4gU2lnbmVkLW9mZi1ieTogU3VyYWogS2FuZHBhbCA8c3VyYWoua2FuZHBhbEBp
bnRlbC5jb20+DQo+IC0tLQ0KPiB2MS0+djI6DQo+IC1SZWplY3QgdGhlIHBvcnQgaW4gcHBzX2lu
aXRpYWxfc2V0dXAoKSBiYXNlZCBvbiBwcHNfaWR4IGluc3RlYWQgb2YNCj4gdHJhY2tpbmcgVkRE
IG93bmVyc2hpcCAoVmlsbGUpDQo+IA0KPiAgZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9kcC5jICB8IDEyICsrKystDQo+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX3Bwcy5jIHwgNTcgKysrKysrKysrKysrKysrKysrLS0tLS0tDQo+ICBkcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bwcy5oIHwgIDIgKy0NCj4gIDMgZmlsZXMgY2hhbmdlZCwg
NTYgaW5zZXJ0aW9ucygrKSwgMTUgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jIGIvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+IGluZGV4IGVmMTY0YTc5NzYxOC4uMWJkNWU0YzZiZjVm
IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMN
Cj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+IEBAIC03
MjM4LDYgKzcyMzgsNyBAQCBzdGF0aWMgYm9vbCBpbnRlbF9lZHBfaW5pdF9jb25uZWN0b3Ioc3Ry
dWN0IGludGVsX2RwICppbnRlbF9kcCwNCj4gIAlzdHJ1Y3QgaW50ZWxfZW5jb2RlciAqZW5jb2Rl
ciA9ICZkcF90b19kaWdfcG9ydChpbnRlbF9kcCktPmJhc2U7DQo+ICAJYm9vbCBoYXNfZHBjZDsN
Cj4gIAljb25zdCBzdHJ1Y3QgZHJtX2VkaWQgKmRybV9lZGlkOw0KPiArCWludCByZXQ7DQo+IA0K
PiAgCWlmICghaW50ZWxfZHBfaXNfZWRwKGludGVsX2RwKSkNCj4gIAkJcmV0dXJuIHRydWU7DQo+
IEBAIC03MjYwLDcgKzcyNjEsMTUgQEAgc3RhdGljIGJvb2wgaW50ZWxfZWRwX2luaXRfY29ubmVj
dG9yKHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHAsDQo+ICAJaW50ZWxfYmlvc19pbml0X3BhbmVs
X2Vhcmx5KGRpc3BsYXksICZjb25uZWN0b3ItPnBhbmVsLA0KPiAgCQkJCSAgICBlbmNvZGVyLT5k
ZXZkYXRhKTsNCj4gDQo+IC0JaWYgKCFpbnRlbF9wcHNfaW5pdChpbnRlbF9kcCkpIHsNCj4gKwly
ZXQgPSBpbnRlbF9wcHNfaW5pdChpbnRlbF9kcCk7DQo+ICsJaWYgKHJldCA9PSAtRUJVU1kpIHsN
Cj4gKwkJZHJtX2luZm8oZGlzcGxheS0+ZHJtLA0KPiArCQkJICJbRU5DT0RFUjolZDolc10gUFBT
IGFscmVhZHkgaW4gdXNlLCBkaXNhYmxpbmcgZURQXG4iLA0KPiArCQkJIGVuY29kZXItPmJhc2Uu
YmFzZS5pZCwgZW5jb2Rlci0+YmFzZS5uYW1lKTsNCj4gKwkJZ290byBvdXRfZmluaV9wYW5lbDsN
Cj4gKwl9DQo+ICsNCj4gKwlpZiAocmV0KSB7DQo+ICAJCWRybV9pbmZvKGRpc3BsYXktPmRybSwN
Cj4gIAkJCSAiW0VOQ09ERVI6JWQ6JXNdIHVudXNhYmxlIFBQUywgZGlzYWJsaW5nIGVEUFxuIiwN
Cj4gIAkJCSBlbmNvZGVyLT5iYXNlLmJhc2UuaWQsIGVuY29kZXItPmJhc2UubmFtZSk7DQo+IEBA
IC03MzkxLDYgKzc0MDAsNyBAQCBzdGF0aWMgYm9vbCBpbnRlbF9lZHBfaW5pdF9jb25uZWN0b3Io
c3RydWN0IGludGVsX2RwICppbnRlbF9kcCwNCj4gDQo+ICBvdXRfdmRkX29mZjoNCj4gIAlpbnRl
bF9wcHNfdmRkX29mZl9zeW5jKGludGVsX2RwKTsNCj4gK291dF9maW5pX3BhbmVsOg0KPiAgCWlu
dGVsX2Jpb3NfZmluaV9wYW5lbCgmY29ubmVjdG9yLT5wYW5lbCk7DQo+IA0KPiAgCXJldHVybiBm
YWxzZTsNCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
cHBzLmMgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bwcy5jDQo+IGluZGV4
IDQ0MmIwMDQ5MWE4OC4uY2IyNDBiN2Q0YWNmIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bwcy5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfcHBzLmMNCj4gQEAgLTM4NCwxMiArMzg0LDM0IEBAIHN0YXRpYyBib29s
IGludGVsX3Bwc19pc192YWxpZChzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwKQ0KPiAgCXJldHVy
biB0cnVlOw0KPiAgfQ0KPiANCj4gK3N0YXRpYyBib29sIHBwc19pbl91c2Uoc3RydWN0IGludGVs
X2RwICppbnRlbF9kcCwgaW50IHBwc19pZHgpDQo+ICt7DQo+ICsJc3RydWN0IGludGVsX2Rpc3Bs
YXkgKmRpc3BsYXkgPSB0b19pbnRlbF9kaXNwbGF5KGludGVsX2RwKTsNCj4gKwlzdHJ1Y3QgaW50
ZWxfZW5jb2RlciAqZW5jb2RlcjsNCj4gKw0KPiArCWZvcl9lYWNoX2ludGVsX2RwKGRpc3BsYXkt
PmRybSwgZW5jb2Rlcikgew0KPiArCQlzdHJ1Y3QgaW50ZWxfZHAgKmRwID0gZW5jX3RvX2ludGVs
X2RwKGVuY29kZXIpOw0KPiArDQo+ICsJCWlmIChkcCA9PSBpbnRlbF9kcCB8fCBlbmNvZGVyLT50
eXBlICE9IElOVEVMX09VVFBVVF9FRFApDQo+ICsJCQljb250aW51ZTsNCj4gKw0KPiArCQlpZiAo
ZHAtPnBwcy5wcHNfaWR4ID09IHBwc19pZHgpDQo+ICsJCQlyZXR1cm4gdHJ1ZTsNCj4gKwl9DQo+
ICsNCj4gKwlyZXR1cm4gZmFsc2U7DQo+ICt9DQo+ICsNCj4gIHN0YXRpYyBpbnQNCj4gLWJ4dF9p
bml0aWFsX3Bwc19pZHgoc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXksIHBwc19jaGVjayBj
aGVjaykNCj4gK2J4dF9pbml0aWFsX3Bwc19pZHgoc3RydWN0IGludGVsX2RwICppbnRlbF9kcCwg
cHBzX2NoZWNrIGNoZWNrKQ0KPiAgew0KPiArCXN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5
ID0gdG9faW50ZWxfZGlzcGxheShpbnRlbF9kcCk7DQo+ICAJaW50IHBwc19pZHgsIHBwc19udW0g
PSBpbnRlbF9udW1fcHBzKGRpc3BsYXkpOw0KPiANCj4gIAlmb3IgKHBwc19pZHggPSAwOyBwcHNf
aWR4IDwgcHBzX251bTsgcHBzX2lkeCsrKSB7DQo+ICsJCWlmIChwcHNfaW5fdXNlKGludGVsX2Rw
LCBwcHNfaWR4KSkNCj4gKwkJCWNvbnRpbnVlOw0KPiArDQo+ICAJCWlmIChjaGVjayhkaXNwbGF5
LCBwcHNfaWR4KSkNCj4gIAkJCXJldHVybiBwcHNfaWR4Ow0KPiAgCX0NCj4gQEAgLTM5Nyw3ICs0
MTksNyBAQCBieHRfaW5pdGlhbF9wcHNfaWR4KHN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5
LCBwcHNfY2hlY2sgY2hlY2spDQo+ICAJcmV0dXJuIC0xOw0KPiAgfQ0KPiANCj4gLXN0YXRpYyBi
b29sDQo+ICtzdGF0aWMgaW50DQo+ICBwcHNfaW5pdGlhbF9zZXR1cChzdHJ1Y3QgaW50ZWxfZHAg
KmludGVsX2RwKQ0KPiAgew0KPiAgCXN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5ID0gdG9f
aW50ZWxfZGlzcGxheShpbnRlbF9kcCk7DQo+IEBAIC00MDgsNyArNDMwLDcgQEAgcHBzX2luaXRp
YWxfc2V0dXAoc3RydWN0IGludGVsX2RwICppbnRlbF9kcCkNCj4gDQo+ICAJaWYgKGRpc3BsYXkt
PnBsYXRmb3JtLnZhbGxleXZpZXcgfHwgZGlzcGxheS0+cGxhdGZvcm0uY2hlcnJ5dmlldykgew0K
PiAgCQl2bHZfaW5pdGlhbF9wb3dlcl9zZXF1ZW5jZXJfc2V0dXAoaW50ZWxfZHApOw0KPiAtCQly
ZXR1cm4gdHJ1ZTsNCj4gKwkJcmV0dXJuIDA7DQo+ICAJfQ0KPiANCj4gIAkvKiBmaXJzdCBhc2sg
dGhlIFZCVCAqLw0KPiBAQCAtNDIyLDEzICs0NDQsMTUgQEAgcHBzX2luaXRpYWxfc2V0dXAoc3Ry
dWN0IGludGVsX2RwICppbnRlbF9kcCkNCj4gDQo+ICAJLyogVkJUIHdhc24ndCBwYXJzZWQgeWV0
PyBwaWNrIG9uZSB3aGVyZSB0aGUgcGFuZWwgaXMgb24gKi8NCj4gIAlpZiAoaW50ZWxfZHAtPnBw
cy5wcHNfaWR4IDwgMCkNCj4gLQkJaW50ZWxfZHAtPnBwcy5wcHNfaWR4ID0gYnh0X2luaXRpYWxf
cHBzX2lkeChkaXNwbGF5LCBwcHNfaGFzX3BwX29uKTsNCj4gKwkJaW50ZWxfZHAtPnBwcy5wcHNf
aWR4ID0gYnh0X2luaXRpYWxfcHBzX2lkeChpbnRlbF9kcCwgcHBzX2hhc19wcF9vbik7DQo+ICAJ
LyogZGlkbid0IGZpbmQgb25lPyBwaWNrIG9uZSB3aGVyZSB2ZGQgaXMgb24gKi8NCj4gIAlpZiAo
aW50ZWxfZHAtPnBwcy5wcHNfaWR4IDwgMCkNCj4gLQkJaW50ZWxfZHAtPnBwcy5wcHNfaWR4ID0g
Ynh0X2luaXRpYWxfcHBzX2lkeChkaXNwbGF5LCBwcHNfaGFzX3ZkZF9vbik7DQo+ICsJCWludGVs
X2RwLT5wcHMucHBzX2lkeCA9IGJ4dF9pbml0aWFsX3Bwc19pZHgoaW50ZWxfZHAsIHBwc19oYXNf
dmRkX29uKTsNCj4gIAkvKiBkaWRuJ3QgZmluZCBvbmU/IHBpY2sgYW55ICovDQo+ICAJaWYgKGlu
dGVsX2RwLT5wcHMucHBzX2lkeCA8IDApIHsNCj4gLQkJaW50ZWxfZHAtPnBwcy5wcHNfaWR4ID0g
Ynh0X2luaXRpYWxfcHBzX2lkeChkaXNwbGF5LCBwcHNfYW55KTsNCj4gKwkJaW50ZWxfZHAtPnBw
cy5wcHNfaWR4ID0gYnh0X2luaXRpYWxfcHBzX2lkeChpbnRlbF9kcCwgcHBzX2FueSk7DQo+ICsJ
CWlmIChpbnRlbF9kcC0+cHBzLnBwc19pZHggPCAwKQ0KPiArCQkJcmV0dXJuIC1FQlVTWTsNCj4g
DQo+ICAJCWRybV9kYmdfa21zKGRpc3BsYXktPmRybSwNCj4gIAkJCSAgICAiW0VOQ09ERVI6JWQ6
JXNdIG5vIGluaXRpYWwgcG93ZXIgc2VxdWVuY2VyLCBhc3N1bWluZyAlc1xuIiwNCj4gQEAgLTQ0
MSw3ICs0NjUsMTMgQEAgcHBzX2luaXRpYWxfc2V0dXAoc3RydWN0IGludGVsX2RwICppbnRlbF9k
cCkNCj4gIAkJCSAgICBwcHNfbmFtZShpbnRlbF9kcCkpOw0KPiAgCX0NCj4gDQo+IC0JcmV0dXJu
IGludGVsX3Bwc19pc192YWxpZChpbnRlbF9kcCk7DQo+ICsJaWYgKHBwc19pbl91c2UoaW50ZWxf
ZHAsIGludGVsX2RwLT5wcHMucHBzX2lkeCkpDQo+ICsJCXJldHVybiAtRUJVU1k7DQo+ICsNCj4g
KwlpZiAoIWludGVsX3Bwc19pc192YWxpZChpbnRlbF9kcCkpDQo+ICsJCXJldHVybiAtRU5PREVW
Ow0KPiArDQo+ICsJcmV0dXJuIDA7DQo+ICB9DQo+IA0KPiAgdm9pZCB2bHZfcHBzX3Jlc2V0X2Fs
bChzdHJ1Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSkNCj4gQEAgLTE3MDUsOSArMTczNSw5IEBA
IHZvaWQgaW50ZWxfcHBzX2VuY29kZXJfcmVzZXQoc3RydWN0IGludGVsX2RwICppbnRlbF9kcCkN
Cj4gIAl9DQo+ICB9DQo+IA0KPiAtYm9vbCBpbnRlbF9wcHNfaW5pdChzdHJ1Y3QgaW50ZWxfZHAg
KmludGVsX2RwKQ0KPiAraW50IGludGVsX3Bwc19pbml0KHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxf
ZHApDQo+ICB7DQo+IC0JYm9vbCByZXQ7DQo+ICsJaW50IHJldDsNCj4gDQo+ICAJaW50ZWxfZHAt
PnBwcy5pbml0aWFsaXppbmcgPSB0cnVlOw0KPiAgCUlOSVRfREVMQVlFRF9XT1JLKCZpbnRlbF9k
cC0+cHBzLnBhbmVsX3ZkZF93b3JrLCBlZHBfcGFuZWxfdmRkX3dvcmspOw0KPiBAQCAtMTcxNiwx
MCArMTc0NiwxMSBAQCBib29sIGludGVsX3Bwc19pbml0KHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxf
ZHApDQo+IA0KPiAgCXdpdGhfaW50ZWxfcHBzX2xvY2soaW50ZWxfZHApIHsNCj4gIAkJcmV0ID0g
cHBzX2luaXRpYWxfc2V0dXAoaW50ZWxfZHApOw0KPiAtDQo+IC0JCXBwc19pbml0X2RlbGF5cyhp
bnRlbF9kcCk7DQo+IC0JCXBwc19pbml0X3JlZ2lzdGVycyhpbnRlbF9kcCwgZmFsc2UpOw0KPiAt
CQlwcHNfdmRkX2luaXQoaW50ZWxfZHApOw0KPiArCQlpZiAocmV0ICE9IC1FQlVTWSkgew0KPiAr
CQkJcHBzX2luaXRfZGVsYXlzKGludGVsX2RwKTsNCj4gKwkJCXBwc19pbml0X3JlZ2lzdGVycyhp
bnRlbF9kcCwgZmFsc2UpOw0KPiArCQkJcHBzX3ZkZF9pbml0KGludGVsX2RwKTsNCj4gKwkJfQ0K
PiAgCX0NCj4gDQo+ICAJcmV0dXJuIHJldDsNCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHBzLmggYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX3Bwcy5oDQo+IGluZGV4IGY3Yzk2ZDc1YmU0NS4uYjFlMDRmYzc0NGJiIDEwMDY0NA0K
PiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bwcy5oDQo+ICsrKyBi
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHBzLmgNCj4gQEAgLTQzLDcgKzQz
LDcgQEAgdm9pZCBpbnRlbF9wcHNfdmRkX29mZl9zeW5jKHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxf
ZHApOw0KPiAgYm9vbCBpbnRlbF9wcHNfaGF2ZV9wYW5lbF9wb3dlcl9vcl92ZGQoc3RydWN0IGlu
dGVsX2RwICppbnRlbF9kcCk7DQo+ICB2b2lkIGludGVsX3Bwc193YWl0X3Bvd2VyX2N5Y2xlKHN0
cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHApOw0KPiANCj4gLWJvb2wgaW50ZWxfcHBzX2luaXQoc3Ry
dWN0IGludGVsX2RwICppbnRlbF9kcCk7DQo+ICtpbnQgaW50ZWxfcHBzX2luaXQoc3RydWN0IGlu
dGVsX2RwICppbnRlbF9kcCk7DQo+ICB2b2lkIGludGVsX3Bwc19pbml0X2xhdGUoc3RydWN0IGlu
dGVsX2RwICppbnRlbF9kcCk7DQo+ICB2b2lkIGludGVsX3Bwc19lbmNvZGVyX3Jlc2V0KHN0cnVj
dCBpbnRlbF9kcCAqaW50ZWxfZHApOw0KPiANCj4gLS0NCj4gMi4zNC4xDQoNCg==
