Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796927090;
	b=MuOW6SLsA6OIzVZAx2kbt5jglvn1u87CB9G+3ekXLjsJOQDQd68j/CfcYKfR6zURqU9H
	 guTukJub64D0PzxM/nAvFuAf+o0A5htNCDQ4l3pJyQHth28zI6Muk/QK0Q0d4LukRuQEZ
	 MdQNPXYPvWn2bdcc9wh3QoDYa5bmLleJa5+WujtuX1cfrryIhWwc+vEWCMriN/dpsLmHb
	 c1ONHKTf1dqsZqv2Txb3fnPFkjBftZeavhrmIUYMjOOBtqcb4j6RDOQwv5B4l7k/NJfIn
	 cTd/yOM8pUDGGDOl3pLAYKl1oc1tCpTQj1ruEvMwpAS1ZMcCkpdfT0lzNuHc9S2vY5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927090;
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
	bh=BsIBwKWw4ZfN9KpfKE5GkYrgPrJaDrnonv9I7Z+5+vA=;
	b=0wjvqJcNN5N1C7yrF01XQCeILTFSDdtKkMeoxv+IfOy8EyLWJpsDE+Or3vz5N+LM6vQK
	 9gtiNlTAMQ8/1Ojf2KNaLY0h76Y1VSeLVUe8rgEuI0Lo5lDFUkbZzpads8ZSBf2/vUGty
	 YbhKK6waSIuIlme+/7oaf3+PZVJb0kWdxaRq0BS6yBJIsgxSL0vYBPPYoMx0CycxHly/t
	 tBOQ6POQyhC4+xOyolvPb+xJ7H8pG6visnZuB9cWwdmbe48WssgvFLK33eFEw6TAyV2Ac
	 c3axL6gfuy5v30TC82op5UKOO1iPiJkJrwcPYQvqVVKfgzP4WRJzyqOxA+zRzQxq42g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HkNtNf7+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C5DD606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C5DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HkNtNf7+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796927090; x=1828463090;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=BsIBwKWw4ZfN9KpfKE5GkYrgPrJaDrnonv9I7Z+5+vA=;
  b=HkNtNf7+5Xc2UrrVroR+3KeSUu4ZR47gAxkNP+7a7HelD0azQqho2TMR
   iS6wfb6103w+ZzL8DExMDsPQO8f8QZxYBFHSAdnq0IvoNlfBCtCRYbRCC
   v6ZWJWuD/0L+D+3P2oj833VtsKr9wK/YILaIkrsa+0xUWIZBM/6+ain6T
   or3p9oDkeg5u3Tv5HOecwcNc6K5MPoc/EkcGVdgITE0oGWehiXm/eLBTe
   m1yjqOF13gGUJvSqHHcQh8dNWBITCbRCTk71diSmxq7LG4ztrMDSRBv7O
   R1iBGnXuTp8dVwXqYlpnSz+HzG00A4MrhxfZvYewNz6oOhKKRiNvb9fEw
   g==;
X-CSE-ConnectionGUID: Oxul8nPZRrKzih3O81ONdA==
X-CSE-MsgGUID: BOpA77jrRnWa0Mes4e9zXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5919191"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5919191"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:24:34 -0800
X-CSE-ConnectionGUID: gPVtOWWtQWK71gTV1thlGw==
X-CSE-MsgGUID: 9whUoVBtQn+sEOe4LQcQRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15812074"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 10:24:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 10:24:32 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 10:24:32 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.7) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 10:24:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fS6wZRsokwHhrA56BCOGQ3qYki2LZMhLLiJp9kIjkLb0UgREHhm1DcqoqRxg5HATCHHIX2CrYR2E9xm6o5JA7PkSBS82eh96IKPhx1bQIQFaf6mIbDusyrULCScleNgD8X3uPbvp0euFYBP7i+nlXM615MqIPhIGMLJoL3hWkBAiFSLOO6CEwGentaYWwEfgFmR5wkkmPJtLDHuD4XMx5orYKlPz0gYi6vZfix4WPOxTfkfCBpZqBCq9GXId4RcgBX7eIYoNfVzux+rhgNRVdJXkLfEgD3c82wlvvg9wwF1oAwtXgcupXVJYqi3mi+9DrHB/PNjycMDql1TzPB0Adg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BsIBwKWw4ZfN9KpfKE5GkYrgPrJaDrnonv9I7Z+5+vA=;
 b=FNc9REsOqsc4QduDA4hd5XJokr45NoTSrd3WDB3iytfT2FyMB4Gi3iDX9H8XSPRdKwY16WLxCrU4Aw5u3TfEooKG9/47trUPOYJ8kkMc9Ba0jFH+7oLBfdKsZomXUHFE2rDGDwyZTlmX8nnlsFlUyqulFTOwqHfBAMBrJXZeUiQA6nOHgr62Hr/bm9h/h7jpQ46btrE+St10zjxmFnANspMTmN/stoKxCHC/sx7fZ3EYDlG/+5yPfLEcPB5LTndAYMkgGRuECaYJShot2azk+QKYWfXGeau9zSEa2SvNfIzt2NYjfgK7gabfQhoLSaEYLuD7YDjB7VhI/3uqHgC8Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DM4PR11MB6408.namprd11.prod.outlook.com
 (2603:10b6:8:b7::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 18:24:28 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 18:24:28 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Li, Xiaoyao" <xiaoyao.li@intel.com>, "nik.borisov@suse.com"
	<nik.borisov@suse.com>, "x86@kernel.org" <x86@kernel.org>
CC: "kees@kernel.org" <kees@kernel.org>, "mingo@kernel.org"
	<mingo@kernel.org>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>,
	"suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, "naveen@kernel.org"
	<naveen@kernel.org>, "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
	"kas@kernel.org" <kas@kernel.org>, "arnd@arndb.de" <arnd@arndb.de>,
	"mpe@ellerman.id.au" <mpe@ellerman.id.au>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Thread-Topic: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Thread-Index: AQHdg07rMHf1M4I+n0urRnOpz6rz0rdVzfmAgADSyYA=
Date: Thu, 10 Dec 2026 18:24:27 +0000
Message-ID: <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
References: <20261130120003.136771-1-nik.borisov@suse.com>
	 <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
In-Reply-To: <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DM4PR11MB6408:EE_
x-ms-office365-filtering-correlation-id: 69c62767-4135-4d93-c245-08df56ead374
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|22082099003|18002099003|261102123227099003|38070700021|10067099003|56012099006|261021121427099003|261026121527099003|11063799006|4143699003;
x-microsoft-antispam-message-info: a0p4NsHsmEn4i/y/m9V3Be7o7+zLQ4NUmUzRZa5l7n2Yh8ojM9TBJYWM8JU1hUaCP6CqxktFU6JOI+ng2CfBWFLu3PJL11+hxf443+oUiTUcd4IvRYpwwox5INREnDYTl/VgwDXU96Fb2uQ756rkhx6o3Xb2rm6DCzhsA7L6SE9qL+lf+f9OIFfvEy4uvXpWTgKr6VFd44UDwAcw0JjqPTLIB9SZZdaRdqUDYdpq1mmb6pr4NqkzsxG/xVwwz5o2HBDeav/3BLP0l7lsvmbtm4FYXmEoR/DxMSXuzMOUBy4vXhDDoaKiTJHhoToOdqEtRWpGLXYxQzWY1/BBfrN2DLt8t4wVpfd8RFFM3vHwqBuuxh1yJEhAEuCe/YlK+JnZhuarAmaaoGD+ulCOVn31I5Pn3GsXXjDnEuHfz2uHWgzZ/TzV3gib7n+QVW3I5ygJ1WIjUM9T3YuzExoXzDS60HzKRAkjyU2K3xNn24hDjmNtkdxXdD6n9AJYa+43+aQNf2oBNH5NS6tqswbGsZ/Mus6iiIyyGD0FF8LuIlGP1JzCe91pPqbweAwanvSVp+yjzmkiU0ccSYDZUYnpfGBA0OTe5deZ28nnabtcpDFz0dKFo9i7mxh+PUHXlV82Yu9OxTzpVP0xLZV1+UJighGxnCiY2nnJGvLfkZ46/hNgOFIY9yacP2ahQ6u/Y/muGP7n1ONx4cbwPkIvxLJJqjy2Hsd1kdlYcfrD0JGM7YUZAUI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(22082099003)(18002099003)(261102123227099003)(38070700021)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VUtWNXlLaG5hVVhrdUJuR1FDdTQzTktwOXZpZ3VnZlJWSk1BdC9Da0ppdnNE?=
 =?utf-8?B?eEZmRlhMV2JGak5ldS9laURnQ1FGNlRPaWlwZTEvUUlVZXVaeGNUMXoxRTh6?=
 =?utf-8?B?VkNqTnhPd3BsVTJwUG9SekkzWkF2RCtJajY1enNOaCs4eDBRRWt1djFwT2lP?=
 =?utf-8?B?K3FlWWtGSU40dEJZbjNaZ2RGNlh2SWg2VkVFN1JWYVNueHlrYW1ib2tRTUxJ?=
 =?utf-8?B?cEtjcWl0MVp4SzZYNk40MWY4Uyt5MEtuWE43K3MwY0hrRFRKT0dxWjFMamFJ?=
 =?utf-8?B?eFMyS05iNGhoZWdSMWlGR0RlWFRBQXIxc2wycFJKZWxleFh0NWozdkYvbDBB?=
 =?utf-8?B?WW52K2EwUzVsY1oybzNLZWhVMjFpVnhiSVk5dEtwR2dCTG5sZHpqai92dHlO?=
 =?utf-8?B?a1hvUXpwdFhEVkphaERoSHNxTWFFKzE5ZEYwZ1d6L3JGQW4zTXJrWDhBNENi?=
 =?utf-8?B?ZnpjcGpQY3NKaDkyWGdtZThPZU9ES3FVUGNyUkZCalUwczVyWWxxTmJlajBt?=
 =?utf-8?B?bGFORGlNWnM5OE1PVGZwd2gvQ2NWeHRLbUZEVVlPQWV5QzB4ZHBkTlFGTENT?=
 =?utf-8?B?ci9URUlyY21CNEJxZi9XVmhyM0MrMHQ3MFFvOTZPQzA5WHUvSnB1d2JUL0Zt?=
 =?utf-8?B?VXliYVVXc3luV0hPNjdYbGdxZndncWc0YjhVQnkxNnNIOE1oWk9MTUJXY1Yv?=
 =?utf-8?B?aWcyYmt5QnM1SUpFNGs1dFlCMWhEZWo5K0dPVmh0QUVnaHNGeDM3Z3I5Z0RX?=
 =?utf-8?B?VkV3UC94YlpnR1JYYjlQZ2FlOWUrZWlJSzN5ZXFjR1BDaWMzZU1TdWVVaWx3?=
 =?utf-8?B?eElXV1phQUk5V2ZPekc1bmVCSTc5YzJvZVhVTjR2Y0tKVnZZUmdVS2U2TWtW?=
 =?utf-8?B?YXNERWdVZjJxT3V2LzlYcHRoZTdkRWpFUWl2ZENWV3FSZ21Kcy81aGhEVWJj?=
 =?utf-8?B?R2xIaW5ZaWQ2aHZwMmJhM0EzbUUrSDJDWWdRVVgrckszUzRJVkNaSXhoRnRC?=
 =?utf-8?B?dFJocTZJMkEyWGtPMk5IaTRzeW9vNlgyT2c4TFJ4c0Q2ckpsUmxibi9qQy95?=
 =?utf-8?B?UFUyQmJ4cTh0dVlKYnhvV0tuVTFGZVBNQ0hTdE0rMHEyWFhiSm4yWkZSQXVL?=
 =?utf-8?B?RjFSbXNpT25pa0dYS1dDdDBsSFZuQkRLZWVROXU4R2VCNXhPcEJjYWgzRzNq?=
 =?utf-8?B?TXpvM2RTbjByR29Odk1veEVPQUNuZm5pL0Q3MUdvQjhyQU1jTHpjRGVPYnhl?=
 =?utf-8?B?VUk1UnQrdjVhMkZsQkRsSlNTRWZwWVBIWk90SkNpa2NxcEJMRGc0OXZYOEt4?=
 =?utf-8?B?L1dOTmxJTmxyMEtsWGx6UU1FTmd6KzhvZ01PVW1IU1V0TG5jaVh1Q0prMCtF?=
 =?utf-8?B?MUhaMk9xaERvTkpnV1hqMXBzd1BLbDlFclc1Uis2S0RJVUZEWjhET2t3UFVE?=
 =?utf-8?B?NzVMMzgvby9KalhZS0FKVnRUWjdoT052UFRuRjN3WGx3VEdKU0FMeGg5UjRz?=
 =?utf-8?B?RExRaHNIYWg0dGlOOWwrOEpuOFF0QmpVazczdXBNYzFHSXZCOGphRWRPSmtk?=
 =?utf-8?B?SjNTV3Y0K2RMaHBnMDZBYit3eEtkVng2dVhDRUFUK0wzMXNmaTByQWVZekpa?=
 =?utf-8?B?UTFFT1JQTTNReVdYMlp5R0JvamNWTHZyMmdjUFo4VDlaVnFsZ0tNbUt5TGNy?=
 =?utf-8?B?K2lCaDdsZmRob0l2Nng4VkFFTTdaZkd1eTJnUXE5NnRSNklXeXk5WUtsU2dJ?=
 =?utf-8?B?UzMvR0drR1dwak8vYTdUV2FhUlhpTENWZTJWQXpFWUQ2bFdVOHhzZXBHbThz?=
 =?utf-8?B?RkEvTTVTVi9SbmorYXZtdElNNmFKRlZNYVVDS2o1YTFON0VsY0YxaWlEa0x0?=
 =?utf-8?B?cjVTQWsxNUl2Z1pZVHJ6MW95a0dldXB5UlZaQlZjZzBhSmt6bFhaV2ZEbFgr?=
 =?utf-8?B?a29DODlJbGxGL3pneXZ0UzJiVmE2T052ejhhdUF3emp5U0JYSGNMYUNwNkYy?=
 =?utf-8?B?QXluNndmYmR6MHN1Sm11bmNIRjNhNzdSZk50bkZUTkgzbnNvQng5QjNTMUJu?=
 =?utf-8?B?bHBZZUp2K2cyc3VIbWtrVkRBV1R5SUQ0ejJLdU5iY3cxTFVWRmV6QlpNbXRH?=
 =?utf-8?B?TEtpNHNEYTJoVjhscWZiUGlBMHpxSkEzM2o4OURQcXc0Q2MxYkpHcGRjRTNm?=
 =?utf-8?B?b0JtaWY1Qk1CUUloaW9GZytYSWlaSGJwV1pmNEJEa29DSWM0TERHM0xyeG5n?=
 =?utf-8?B?OUdwOXRUSW1Nbk1jdWR3MmI4OGl4Tnd2TGJLdDBiTndYRjRrZG5RQ1M0TmEv?=
 =?utf-8?B?OG5paHlqQkM1a0tRTWR4TVdWMEtjeXB2TGFVREIzVkJhK0dRZXhwQkNzRldK?=
 =?utf-8?Q?LAIFoQweNHYQ0hcw=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <FDAEBD3C05442343ABB39D136BA444AF@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: KwrnnWz5970I3OZ55N11KE5u/xjQCN14gatdMKwDJ0jcfmwhalTpfi/KlneEGb/Oc0IrHHab0tevdPH49HnoAPlLye7A7tP365H1/vMsUEofyOG0LwTg+BjkWTSCNk1XGfJxR7+qbaYD3W7kIUiNz88IqOi+ffMPEoSLO7GcLYyyGOLvC+pV6lgNqYKuFLlM92EwOLbAJfo29GVzbk9spldwFItMHSVNbLC19EYse+MZAaIRWJC1ZXqW7Q2Qz0YLLQ9j2JptjxI1y7NjD/5Djf8z7yVUkeugIKTq+wnusoQUr1XcSvmxZV6gLKlnvPksnYI60YA0/+CVIEvVkZTugA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 69c62767-4135-4d93-c245-08df56ead374
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 18:24:27.9417
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VkoAaawA43T+u4esHS1ZETnah4Yw5/SBmmBhehaGAYlieUXT1BKIndKErgeefXibTl/IgfXm7GCMGobx7A2sTosOY5qDIWwmeOuF55h0OaA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6408
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTEyLTEwIGF0IDEzOjUwICswODAwLCBYaWFveWFvIExpIHdyb3RlOg0KPiA+
IFRoaXMgbWVhbnMgdGhlIGtlcm5lbCBlaXRoZXIgbmVlZHM6IGEgbWVjaGFuaXNtIHRvIGVuc3Vy
ZSBjb25zaXN0ZW50DQo+ID4gcGx1cyBhY2NlcHRlZCAiZW5jcnlwdGVkIiBtYXBwaW5ncyBvZiB0
aGlzIC9kZXYvbWVtIG1tYXAoKSBob2xlLCBjbG9zZQ0KPiA+IHRoZSBob2xlIGJ5IG1hcHBpbmcg
dGhlIHplcm8gcGFnZSBpbiB0aGUgbW1hcCgyKSBwYXRoLCBibG9jayBvbmx5IEJJT1MNCj4gPiBk
YXRhIGFjY2VzcyBhbmQgbGV0IHR5cGljYWwgU1RSSUNUX0RFVk1FTSBwcm90ZWN0IHRoZSByZXN0
LCBvciBkaXNhYmxlDQo+ID4gL2Rldi9tZW0gYWx0b2dldGhlci4NCj4gDQo+IEZvciBhY2Nlc3Nl
cyB0byB0aGUgPCAxTUIgYWRkciBjYXNlLCBJIHRoaW5rIGl0J3Mgbm90IGEgcHJvYmxlbSBmb3Ig
VERYIHdpdGgNCj4gY3VycmVudCBrZXJuZWwuIEV2ZW4gaWYgdGhlIGtlcm5lbCBjcmVhdGVzIGEg
bWFwcGluZyBmb3IgdGhlIGFjY2VzcywgaXQNCj4gY3VycmVudGx5IG1hcHMgYXMgcHJpdmF0ZSBp
bnN0ZWFkIG9mIHNoYXJlZC4gRm9yIFREWCwgdGhlIGxvdyAxTUIgYWRkciBpcw0KPiBhbHdheXMN
Cj4gbWFwcGVkIGJ5IHRoZSBrZXJuZWwgYXMgcHJpdmF0ZS4gU28gbm8gaXNzdWUuDQo+IA0KPiBC
dXQgZm9yICpzeXN0ZW0gUkFNKiBhYm92ZSAxTUIsIGl0J3MgcG9zc2libGUgdGhlIGtlcm5lbCBt
YXBzIGl0IGFzIHNoYXJlZA0KPiB3aGljaA0KPiB3aWxsIGNvbmZsaWN0IHdpdGggdGhlIGFjY2Vz
cyB2aWEgL2Rldi9tZW0uIEkgdGhpbmsgU1RSSUNUX0RFVk1FTT15IGNhbiBhdm9pZA0KPiB0aGlz
IGNhc2UgdG90YWxseS4NCj4gDQo+IEhvd2V2ZXIsIHRoZSBhY2Nlc3MgdG8gaW9tZW0gb3IgYW4g
YWRkcmVzcyB3aXRob3V0IGEgYmFja2VuZCwgdmlhIC9kZXYvbWVtIGlzDQo+IHN0aWxsIGEgcHJv
YmxlbSBmb3IgVERYLiBUaGUgYWNjZXNzIHZpYSAvZGV2L21lbSBpcyBtYXBwZWQgYXMgcHJpdmF0
ZSwgd2hpY2gNCj4gd2lsbCBjYXVzZSBFUFRfVklPTEFUSU9OIHRvIEtWTSBhbmQgdGhlbiBLVk1f
RVhJVF9NRU1PUllfRkFVTFQgdG8gdXNlcnNwYWNlLA0KPiBlLmcuLCBRRU1VLiBUaGUgYWNjZXNz
ZWQgR1BBIGlzIG5vdCBhIFJBTSBhbmQgY2Fubm90IGJlIHByaXZhdGUuIFFFTVUNCj4gdGVybWlu
YXRlcw0KPiBmaW5hbGx5LiBDT05GSUdfSU9fU1RSSUNUX0RFVk1FTSBjYW5ub3QgaGVscC4gU28g
SSB0aGluayB3ZSBzdGlsbCBjb21lIHRvIHNhbWUNCj4gc2ltcGxlc3Qgb3B0aW9uIHRvIGRpc2Fs
bG93IC9kZXYvbWVtIGVudGlyZWx5Lg0KPiANCj4gTm90ZSwgYWxsIG15IGFuYWx5c2lzIGlzIGJh
c2VkIG9uIFREWC4gSSdtIG5vdCBzdXJlIG9mIHRoZSBTRVYtKiBjYXNlLg0KDQpBaCwgSSB0aG91
Z2h0IEkgcmVtZW1iZXJlZCB0aGF0IFNUUklDVF9ERVZNRU0gaXMgYXV0byBzZWxlY3RlZCBieSBU
RFggZ3Vlc3QNCmNvbmZpZywgYnV0IHRoYXQgaXMgbm90IGFjdHVhbGx5IHRoZSBjYXNlLiBTbyB5
ZWEgdG8geW91ciBwb2ludCBhYm91dCBzaGFyZWQNCm5vcm1hbCBtZW1vcnkgWGlhb3lhby4gV2Ug
Y291bGQgZXhwZWN0IFREWCBndWVzdCBrZXJuZWxzIHRvIGhhdmUgU1RSSUNUX0RFVk1FTQ0KaWYg
dGhleSBjYXJlIGFib3V0IHRoZSBpc3N1ZXMuIFNvIEkgc2VlIGl0J3MgdmFsaWQsIGJ1dCBsZXNz
ZXIganVzdGlmaWNhdGlvbi4NCg0KQnV0IGZvciB0aGUgcHJpdmF0ZSBNTUlPIHBvaW50LCBpdCBz
ZWVtcyB3ZSB3aWxsIG5lZWQgc29tZXRoaW5nIGxpa2UgdGhpcyBwYXRjaC4NCkJlY2F1c2UgdGhl
cmUgaXMgbm8gc29sdXRpb24gZm9yIHVzZXJzLg0KDQpTbywgTmlrb2xheSwgaG93IGFib3V0IHdl
IGp1c3QgYWRqdXN0IHRoZSByZWFzb25pbmcgaW4gdGhlIGxvZz8gSSBkbyB0aGluayB0aGUNCm1t
YXAoKSByZWFzb25pbmcgZ2l2ZW4gaXMgd3JvbmcgZnJvbSB3aGF0IERhdmUgc2hhcmVkIG9uIElS
Qy4gVGhlIG1tYXAoKSBpc3N1ZQ0KaXMgYSBrbm93biBnYXAgZm9yIHRoZSBvcmlnaW5hbCB1c2Ug
Y2FzZSB0b28uIEl0IHdvdWxkIGJlIGJldHRlciB0byBub3QgY29uZnVzZQ0KdGhlIGhpc3Rvcnku
DQo=
