Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859255;
	b=iEUSF3UEeBk7pVkCpKvJs8ecFMkgauC0OkSW8icj8ogdlx9TAM+o7y1gUkEvoWNusELZ
	 oSIgsbOGvX7MeWVd9bLtb8/Kgwd7BKxR5V8oMuZ7WaHNbiKTleKRw4AADt6IOykZziWvW
	 NzCkZ+8lyQi3BIdw15oAPeAygg9V5eYfhS/8V03eIRl9ktvsCBWHmTaQelX9hlN0e9TGj
	 ZT7taaDjWiq+sqLcjTD4yk+8RfrixcP2yHQWYbr1CBkR8l8dRc1m5orGsgVfdDgBC6a1l
	 2D41NaB6rqvixrZBQTfxMU6/jzQEHk/N1S2q4T4VNdljz0WCsa57v5bhNgmui/HLijA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859255;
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
	bh=9Pgfv5BVCmHBjde2mcLdHqqApKQsgz5lvr5Y/fl+gvY=;
	b=o3kfHt0Jdka/tJ16Bx+AYfyHKtOLpMYgdun1NifJPYrJAVypzqENIPte8mT1vxI+k5fa
	 kqtr17/qVtUk/1a97lFcI8AKTQej6qUdcdA1rqP63zSi5ao8CAK1SaQf04mEvbaK4Mca3
	 laOzbHU4cGTOIW23NE8sZKZg+JXxryXNOB1o2nSVknZUodUDKr3jhNvA0NLQHvcRQKmv+
	 f3qyp2lLBZze/IrR0t6kJSmMXh7eGszBj6+ubs5a4IovxIZCKlY/0ucJ5X0aDvcOgu3LP
	 QnsxbURWCbcOTSn5UXnef0vdmEXfm/A4cbaTzjtOT9HV6JKT6XzVG3p+M9RYJs68SFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A4VRPX7P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9997F606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9997F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A4VRPX7P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797859254; x=1829395254;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9Pgfv5BVCmHBjde2mcLdHqqApKQsgz5lvr5Y/fl+gvY=;
  b=A4VRPX7Pd+KHHLJa/s3+wg/RSgBJPQcKOdupEOB07ipJO94BRPSb/Xj5
   sXfqcB5FeXV99KWwEatrhfj0PFNPnGES43vLLzLfXeapljL20ADn1501n
   4TYwMoO9G1xwyeMBXndhtyOk5zooBScNnI7pzl5lfp2lv3N+Mf5S0NFNG
   7HdoWT1wzzr5d9OuyPhJupMFEmedNmgQKhir1oUrNuHVjPY6rje8e56da
   vZjlcM8L2F3bOSvWvotlHgn2cL8yF+i8ZUMosJDffAtfinmhBT7+Jik0+
   5mYZ86qOKhyREXXpmzxsWkGmutu8oJlUAUfiqVpFGGUTugwWLKjz+Jy8/
   Q==;
X-CSE-ConnectionGUID: JaVzXKNJS/2IP12yieLNGA==
X-CSE-MsgGUID: /Mmvfd5KRf+Bshxc7Z7PVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7079411"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7079411"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:20:54 -0800
X-CSE-ConnectionGUID: v8lPzo0mQK6eBE9IZP9QWQ==
X-CSE-MsgGUID: JGnDZ4tAQVeuZHHps87ySg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19269654"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 05:20:54 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:20:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 05:20:53 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.17) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:20:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WnZ7MrS0fP2STsB+vb1YsLKyQYzzisz4Ji9LTBW9ARvScw8WQs4hiO5QdUxCugBRlFPf6w6kVk3nqjjDAoVIiH7LL8drc49YGPx4mhgzaSo7OOhISTC4JB/nPcT8xMvAT0Y2caI4V1nUvg0NC68crS5kJyndg4IqzesFvyutyGUldYxBAhgfjI63m9lxVBtrAIMEfluX8Nyw6+CJrg4a4poZwbjqMnVRPQJ956kHPWhAaM4pfaxw+TwOjjCOyRssztNfFwyBbt2jlGTsWSg5i1MUIuP1hqm+raR5foLNgrfDsRKv/7kydB9jvC+IwUGFTbd1eX6SkSt92tuKxAcWUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Pgfv5BVCmHBjde2mcLdHqqApKQsgz5lvr5Y/fl+gvY=;
 b=HZKo/lrAp7S86tovUXcsMBXUu7zBbxeGdWXa8hHZ0fiJQzYT5KALl+WwymxKIkmcjTiuTPUHGhVe033fBee8RrDYyYmNbyWo4fAKKAHMNiku9tBLe3ROODpCcHAugDhu0tWfllKfvgyxHyaArNK2G0E8gEoedO0u0qIESHdEzbYs1wqXnexeSPLCLOBo5AXCjNUlYNd/Jxeaso9/fNZ2sYRE6nGvECgEYPisGrxYespgQrHAWMHdgpO9awTygrf2opxi/Kn5YZe+p/4XxquRqjtQUvKKtmFJ0KgJYunFYLXASGdEaRbSQ6hVtJnOTb2NaRj6XNYjBlDYXSunY0vKhQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by CHAPR11MB9654.namprd11.prod.outlook.com (2603:10b6:610:302::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 13:20:51 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:20:50 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 3/4] drm/i915/psr: Don't add all enabled planes into state
 before SU calculation
Thread-Topic: [PATCH 3/4] drm/i915/psr: Don't add all enabled planes into
 state before SU calculation
Thread-Index: AQHdeNVjRd1rtZEilUuTJBNwTXNCq7dnqmlw
Date: Mon, 21 Dec 2026 13:20:50 +0000
Message-ID: <MW4PR11MB6570CE99939832F319501844EF592@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261120095541.1325118-1-jouni.hogander@intel.com>
 <20261120095541.1325118-4-jouni.hogander@intel.com>
In-Reply-To: <20261120095541.1325118-4-jouni.hogander@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|CHAPR11MB9654:EE_
x-ms-office365-filtering-correlation-id: eb24d485-28f4-432c-e585-08df5f653bc2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261022115727099003|261021121427099003|261009223027099003|261022105027099003|38070700021|261026121527099003|10067099003;
x-microsoft-antispam-message-info: L6y8OXfSbpOdHLaQqFemg1j2X4TKkSLVqoadH+VfcN3BOgI6BwKfehFb5pR0n16mYhH3aLnG/X4eddlwxo+Hil6LO3KkVed6yamNC0VEaNF3PeNKVaEz2/meeoimdnpPHV4EVktv0QNfS3Yd2E9kMaiBnNKi/EBlg1pjaGUbJtktpx6RUYwod19NVLMYP8XYv8kU3ue5m6tqyYgUTVMNs30LYn5rtWkq61BgZd6Ms6fuAVlGxwfFB5zCejOXR+8Vuk3dl2G8ZkGw7PMLlparX9RK+oEmwZPGM6FSfzkqfHDxOHC7FFGueViVtQ752HF2QSPyA0hgna3zCq1tuOvtNwn3QK9KvIYXpuA/5/S9afT9yKFaH7zBFrOcVzj4ZoKQwH2ZYVibZK05QdIbSugqbllTZGcoV4mWmXup7JwDa09d62+agvkex/daKNMZj2T9JxttzZBGH6fpDE3GbaIg6C2MuQAOgSjelMpfQmKPSLMdm5xFiwIvyXQ2AqBd8PesOhNGl1opjN37n2k6a+zxwFuy+CDXOgt+PYeR7Q2aUjaZbWU4sZa+BalQN1B0TgwrZ28X1QckejOMZktzljT466WFq7sbrWXmGGqkSQEvxnIGsCImq9kom/++iACbiaJKwLirjxkNFpZ16z7rqsbinvgy7V0Ri3c+jNHAFs+fQ50GQsm25WhZBwm799l1Tx9x+/hgLtfbWuP0XLHPmL+2Z9CNtnhLsjtt8nKropJEdUQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6570.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022115727099003)(261021121427099003)(261009223027099003)(261022105027099003)(38070700021)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y016RHpqRUxONTFGTEdRMERjc1NUaGM3cmRqNjdIbXBBeE55Q3E0R2pyYWt3?=
 =?utf-8?B?a1pyZG01ZTRIME5mZE8rN2lTNHQzcDJFNlhzb0EwMGhaUlcyRDVianVWdzN0?=
 =?utf-8?B?Z3d3RnVHRXZLenBoRXcwd0NIcjc1aGJ4Y3dmQ0QxcTcrdDVkdGNKN2dua3hI?=
 =?utf-8?B?R3NBdnRMOHVUckZvVExSczJFc01XalM3STVnb0tUY1VNNEdhZTZkT25wa29a?=
 =?utf-8?B?VnE3TXp5WGdIRTdValgrSTVLZTkzWnRLVy90QmpIV1g5M0tXWFdmSC9aeGs4?=
 =?utf-8?B?U2RBRE81bEZBZWg0Z2lUcm5nOUZnektMQ0UxcUM3MHgzL1BVVHhaUUM4ckNO?=
 =?utf-8?B?M1d6Nml0L2hHbTNWNFVxWEx1SWFYOTNOSk8xdEZMQ09hbGtINGROMXZ5akJU?=
 =?utf-8?B?Ukc4cWxpMlpBbzFLUk5OM1ByNEFSQkkzcFArNW9MSnN6ditIblhmUnpCdDBk?=
 =?utf-8?B?U1M3bmR5YU8rcENhL3FrUjVhb042K0Z4cSt6VDNNbzBVZmJGN3pxNSt3V0lC?=
 =?utf-8?B?RWloT0V2V3IzUWVPbzRMM1EwMDdSbUdlVFcwRVVldmNkalZlakZXN2cyQlVo?=
 =?utf-8?B?OTU5WTcrdCtSR1VMOUp6WXdBbHVzQWh0bFFkSEUxRDNycDF6KzhKT084UmFh?=
 =?utf-8?B?ZFZzUzBWWUZZZzREaEpwTzFBUFRWVlhBS2x2S3pwb2ZHRitmWjhlcEgyVmtR?=
 =?utf-8?B?OHdFK3hDbm5ianhWczdtRVR4RWZFdFNKMm9UakZkR0s1Zm5hWTBsMzZqRktx?=
 =?utf-8?B?UTJ2cElIYzdtQk56R3B1TndwNFlaYVhtUkJUTUpzVVM0T2dPckM5RGppamN1?=
 =?utf-8?B?ZzVDTUJwSUZoVnhEVTA1d292UjhhWldaTnJUaEphNFEvcmRrK2UrTFhkOXky?=
 =?utf-8?B?ZlA0dldMTnNGU1d3b3JLdXdmRG1mWnBzeXpIdG9VMS9ZOHNONTk3QUgvcUVh?=
 =?utf-8?B?dzNPQXFnNWU2SmkzQ0ViMVdabnR0czBTM1dTYmozRHB3MkcwYnVLQUxadWVo?=
 =?utf-8?B?eFVSSXB5TzhibnFpbGdzeG0rN3pEdXVEMWpDeHNkM2k2azZnamJJQkVnQWZ6?=
 =?utf-8?B?L1lCK29ldVVZSXd1ZDdTd25OcUl3cFAyejVuOWxYQVY3ZXRsR3VCYTFTWU1F?=
 =?utf-8?B?VE9ZU3lxT0s5V0tYNHJlMWdNZDZBdVBER2E4WGRjeWpRRFd5OVVWbndiekJW?=
 =?utf-8?B?OGFubVg2S2N3eFpieUIxZUVKUmpyZ0N6NFFtKzJoOC9ua1k5TTRrY3IzcFNo?=
 =?utf-8?B?dHJsQm11QXRlNTJNQ0xjcGtQcFgxbFJNYnlveHRlVzJvM1RlUDFoeVovZ1ls?=
 =?utf-8?B?bmliRmtRVnpYN3lFQUxVSGlNN0ltRzJTT052dDBZYk85aU1rVnhCSlBRVkMr?=
 =?utf-8?B?ejVhMFFmRWlFNDJaZDhlTFRJY2xBSlMwdFYwTEdvdzM5T0JrVHdmb3hVSG5h?=
 =?utf-8?B?ckVPNklheTN4ODRUOTI4YnkrQkRmb2RaV2UzVXhLaHhkWmVUNjM2WFdxS2ZQ?=
 =?utf-8?B?M0cvMUtLN3RXdUx0SXZKWC82LzIyUCsveFNVRGlUL0MrRDJvTlZNRUF3RXNL?=
 =?utf-8?B?NFhVT05xTjZEWXFuMlQxS2dVeVl3U3F3cGs1am80S0xWZHV0WFh0UkFPM1Vu?=
 =?utf-8?B?SmpYRzMyWTZMOEt0TUFzR2JGRXhLNWhBY2k0R2hxWm42TmZxS1FqYU93L2hC?=
 =?utf-8?B?NDBwMXRPc24yMWZadFBqQURSV0RMN3pSdUhDMlVIcVhvV1E2R3dQVkpxNU9m?=
 =?utf-8?B?RTFRS2M2anJOZlRoVndUVmlTekNKUndWY1RvVzBkME1Lejh4aEMyc1JqN1hF?=
 =?utf-8?B?czhTdkJFNDNJcjJXc1hhSElSc25XZWt5VXJyRGJpUnpGZG03Ny9CUndOalEw?=
 =?utf-8?B?Y2NkM0c1WExsNEZ1emR1ZG9VdmtuTm1BbUFNOVAxb2JhOFNRc2tGZXl5ZjBV?=
 =?utf-8?B?Z0FIK1VaODhQV3oydjV3ckJaVXA3Z0N5N3lqZm92NDliandlcTRneERoQ1Bj?=
 =?utf-8?B?c2dBR3FBUlRFRE0rWkFQbi8wbUNrRzlzWlV0NU1JdmovOVh4RGZDRzFWTTZj?=
 =?utf-8?B?eTIyOHZhM2xEdlFwZFJUMk5abnhDT1VsZDQvazFDL0tqSVk1c3QrUXptTWVS?=
 =?utf-8?B?dTEzRWVJUDltVlhTd3gwSllPTWxRZ3lGa2tkM1FsRGE0Vkxabyt4TjdKY3NM?=
 =?utf-8?B?dTllTFl1L0hDVU9HMjdiSHp2aFZVMGQyVzU5U0tJb0dWV2tRQ29PUTU4dXJU?=
 =?utf-8?B?QkUvMjFyZGsrYjJXWDR3OFFBZFdDR2pPd1MvU0dLTjZsbjRHaXR1bjdRWCtN?=
 =?utf-8?Q?SJe5ibF+QNY2vGjl9d?=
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
X-Exchange-RoutingPolicyChecked: fZgdgpegmq9A0duD5s3QUht/u7wr044ka0NJgb1QCbtvCsmf+wRjJOWd3KgRmMOZqGLcV/oSxnJPUeFckQpBkTLYtq+iwTGqlAzvThWGiPUNR6Z+5WsVYBhiLu9uBPj9x/51AttK6S3GCuM/3wiRlQoW7ZoTJP22y6FHqrh/2egkA6JEVTMnmNYUpPglc0r4uvpQn/7LXZhR8Tp9G7SoF8PsIsfuXuBDzVYHVgCeBglpWXCWFaDKj1FX3MD6IJlosoqOJ96HrdNMo1d3mgYLMFxQFCMpztbjjVFDPfoICVsiC3i9U0QKE+Y39qkIlb3arZHAEc9F3ja4sJpDq8Aicg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb24d485-28f4-432c-e585-08df5f653bc2
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:20:50.8346
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iRx5LVhgNguEtj8t6cwjVqjP/yX7AuBpUDDV98oETAuCRHbOr8TMVNKmaGSMLwB405OFsUrOgMdjs1Qq8N3NeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9654
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBIb2dhbmRlciwgSm91bmkgPGpv
dW5pLmhvZ2FuZGVyQGludGVsLmNvbT4NCj4gU2VudDogRnJpZGF5LCAyMCBOb3ZlbWJlciAyMDI2
IDExLjU2DQo+IFRvOiBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBs
aXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IEhvZ2FuZGVyLCBKb3VuaSA8am91bmkuaG9nYW5k
ZXJAaW50ZWwuY29tPjsgS2Fob2xhLCBNaWthIDxtaWthLmthaG9sYUBpbnRlbC5jb20+OyBzdGFi
bGVAdmdlci5rZXJuZWwub3JnDQo+IFN1YmplY3Q6IFtQQVRDSCAzLzRdIGRybS9pOTE1L3Bzcjog
RG9uJ3QgYWRkIGFsbCBlbmFibGVkIHBsYW5lcyBpbnRvIHN0YXRlIGJlZm9yZSBTVSBjYWxjdWxh
dGlvbg0KPiANCj4gQWRkaW5nIGFsbCBlbmFibGVkIHBsYW5lcyBiZWZvcmUgdGhlIHBsYW5lIGNo
ZWNrcyBwdXRzIHRoZW0gaW50bw0KPiB1cGRhdGVfcGxhbmVzIGFuZCBtYWtlcyB0aGVpciBtaXNz
aW5nIGRhbWFnZSBjbGlwcyBjb3VudCBhcyBmdWxsIHBsYW5lDQo+IGRhbWFnZSwgc28gdGhlIFNV
IGFyZWEgYWx3YXlzIGNvdmVycyB0aGUgd2hvbGUgYXJlYS4NCj4gDQo+IE9yaWdpbmFsIHJlc29s
dXRpb24gaW4gY29tbWl0IDBkMTczODk4YjExMSAoImRybS9pOTE1L2Rpc3BsYXk6IEFkZCBlbmFi
bGVkDQo+IHBpcGUgcGxhbmVzIGludG8gc3RhdGUgZm9yIHNlbGVjdGl2ZSBmZXRjaCIpIHdhcyB3
cm9uZyBhbmQgZml4aW5nIHZpc2libGUNCj4gY29ycnVwdGlvbiB3aXRoIGJpcGxhbmFyIHBsYW5l
cyB3YXMgZml4ZWQgYnkgdXNpbmcgZnVsbCB1cGRhdGUgYWx3YXlzLg0KPiANCj4gVGhpcyBwYXRj
aCBhZGRzIGJhY2sgbG9naWMgYWRkaW5nIGVuYWJsZWQgcGxhbmVzIGludG8gY3J0YyBzdGF0ZSBv
bmx5IGFmdGVyDQo+IFNVIGFyZWEgaXMgY2FsY3VsYXRlZC4gVGhpcyBpcyBzYWZlIGFzIHdlIGhh
dmUgd29ya2Fyb3VuZCBmb3IgaXNzdWUgd2l0aA0KPiBiaXBsYW5hciBwbGFuZSBpbiBwbGFjZS4N
Cj4gDQo+IEZpeGVzOiAwZDE3Mzg5OGIxMTEgKCJkcm0vaTkxNS9kaXNwbGF5OiBBZGQgZW5hYmxl
ZCBwaXBlIHBsYW5lcyBpbnRvIHN0YXRlIGZvciBzZWxlY3RpdmUgZmV0Y2giKQ0KPiBDYzogTWlr
YSBLYWhvbGEgPG1pa2Eua2Fob2xhQGludGVsLmNvbT4NCj4gQ2M6IDxzdGFibGVAdmdlci5rZXJu
ZWwub3JnPiAjIHY1LjE3Kw0KDQpSZXZpZXdlZC1ieTogTWlrYSBLYWhvbGEgPG1pa2Eua2Fob2xh
QGludGVsLmNvbT4NCg0KPiBTaWduZWQtb2ZmLWJ5OiBKb3VuaSBIw7ZnYW5kZXIgPGpvdW5pLmhv
Z2FuZGVyQGludGVsLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX3BsYW5lLmMgfCAxMCAtLS0tLS0tLS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX3Bzci5jICAgfCAyMyArKysrKysrKysrKysrKysrKysrKystDQo+ICAyIGZp
bGVzIGNoYW5nZWQsIDIyIGluc2VydGlvbnMoKyksIDExIGRlbGV0aW9ucygtKQ0KPiANCj4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcGxhbmUuYyBiL2Ry
aXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcGxhbmUuYw0KPiBpbmRleCBkMjNkZTBm
MzRlNGI2Li5mOTA4ZWFiZTYwNGJiIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX3BsYW5lLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlz
cGxheS9pbnRlbF9wbGFuZS5jDQo+IEBAIC0xOTgwLDE2ICsxOTgwLDYgQEAgc3RhdGljIGludCBp
bnRlbF9hZGRfYWZmZWN0ZWRfcGxhbmVzKHN0cnVjdCBpbnRlbF9hdG9taWNfc3RhdGUgKnN0YXRl
KQ0KPiAgCQlyZXQgPSBpbnRlbF9qb2luZXJfYWRkX2FmZmVjdGVkX3BsYW5lcyhzdGF0ZSwgaW50
ZWxfY3J0Y19qb2luZWRfcGlwZV9tYXNrKGNydGNfc3RhdGUpKTsNCj4gIAkJaWYgKHJldCkNCj4g
IAkJCXJldHVybiByZXQ7DQo+IC0NCj4gLQkJLyoNCj4gLQkJICogQWRkIGFmZmVjdGVkIHBsYW5l
IGhlcmUgdG8gZW5zdXJlIFVWIGFuZCBZIHBsYW5lIGxpbmtpbmcgaXMNCj4gLQkJICogaW4gcGxh
Y2UgaWYgVVYgcGxhbmUgaXMgYWRkZWQgYXMgYSBwYXJ0IG9mIHNlbGVjdGl2ZSB1cGRhdGUuDQo+
IC0JCSAqLw0KPiAtCQlpZiAoY3J0Y19zdGF0ZS0+ZW5hYmxlX3BzcjJfc2VsX2ZldGNoKSB7DQo+
IC0JCQlyZXQgPSBpbnRlbF9wbGFuZV9hZGRfYWZmZWN0ZWQoc3RhdGUsIGNydGMpOw0KPiAtCQkJ
aWYgKHJldCkNCj4gLQkJCQlyZXR1cm4gcmV0Ow0KPiAtCQl9DQo+ICAJfQ0KPiANCj4gIAlyZXR1
cm4gMDsNCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
cHNyLmMgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+IGluZGV4
IDExZTMxODkzNjBmMjguLmVmY2M1Y2UxYmZhYjAgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiBAQCAtNTEsNiArNTEsNyBAQA0KPiAgI2luY2x1ZGUg
ImludGVsX2RzYi5oIg0KPiAgI2luY2x1ZGUgImludGVsX2Zyb250YnVmZmVyLmgiDQo+ICAjaW5j
bHVkZSAiaW50ZWxfaGRtaS5oIg0KPiArI2luY2x1ZGUgImludGVsX3BsYW5lLmgiDQo+ICAjaW5j
bHVkZSAiaW50ZWxfcHNyLmgiDQo+ICAjaW5jbHVkZSAiaW50ZWxfcHNyX3JlZ3MuaCINCj4gICNp
bmNsdWRlICJpbnRlbF9xdWlya3MuaCINCj4gQEAgLTMyNDQsMTAgKzMyNDUsMTIgQEAgaW50IGlu
dGVsX3BzcjJfc2VsX2ZldGNoX3VwZGF0ZShzdHJ1Y3QgaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0
ZSwNCj4gIAljb25zdCBzdHJ1Y3QgaW50ZWxfY3J0Y19zdGF0ZSAqb2xkX2NydGNfc3RhdGUgPQ0K
PiAgCQlpbnRlbF9hdG9taWNfZ2V0X29sZF9jcnRjX3N0YXRlKHN0YXRlLCBjcnRjKTsNCj4gIAlz
dHJ1Y3QgaW50ZWxfY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSA9IGludGVsX2F0b21pY19nZXRfbmV3
X2NydGNfc3RhdGUoc3RhdGUsIGNydGMpOw0KPiArCXN0cnVjdCBpbnRlbF9wbGFuZV9zdGF0ZSAq
bmV3X3BsYW5lX3N0YXRlOw0KPiAgCXN0cnVjdCBpbnRlbF9jcnRjICpqb2luZWRfY3J0YzsNCj4g
KwlzdHJ1Y3QgaW50ZWxfcGxhbmUgKnBsYW5lOw0KPiAgCWJvb2wgZnVsbF91cGRhdGUgPSBmYWxz
ZTsNCj4gIAl1OCBqb2luZWRfcGlwZXM7DQo+IC0JaW50IHJldDsNCj4gKwlpbnQgaSwgcmV0Ow0K
PiANCj4gIAkvKg0KPiAgCSAqIFNlbGVjdGl2ZSBmZXRjaCBpcyBub3QgYWx3YXlzIHVzYWJsZSwg
Zm9yIGluc3RhbmNlIGl0IGlzIGRyb3BwZWQNCj4gQEAgLTMyOTEsNyArMzI5NCwyNCBAQCBpbnQg
aW50ZWxfcHNyMl9zZWxfZmV0Y2hfdXBkYXRlKHN0cnVjdCBpbnRlbF9hdG9taWNfc3RhdGUgKnN0
YXRlLA0KPiAgCWlmICghZnVsbF91cGRhdGUgJiYgIXBzcjJfc2VsX2ZldGNoX21lcmdlX3N1X2Fy
ZWEoc3RhdGUsIGpvaW5lZF9waXBlcykpDQo+ICAJCWZ1bGxfdXBkYXRlID0gdHJ1ZTsNCj4gDQo+
ICsJZm9yX2VhY2hfaW50ZWxfY3J0Y19pbl9waXBlX21hc2soZGlzcGxheSwgam9pbmVkX2NydGMs
IGpvaW5lZF9waXBlcykgew0KPiArCQlyZXQgPSBpbnRlbF9wbGFuZV9hZGRfYWZmZWN0ZWQoc3Rh
dGUsIGpvaW5lZF9jcnRjKTsNCj4gKwkJaWYgKHJldCkNCj4gKwkJCXJldHVybiByZXQ7DQo+ICsJ
fQ0KPiArDQo+ICAJaWYgKCFmdWxsX3VwZGF0ZSkgew0KPiArCQlmb3JfZWFjaF9uZXdfaW50ZWxf
cGxhbmVfaW5fc3RhdGUoc3RhdGUsIHBsYW5lLCBuZXdfcGxhbmVfc3RhdGUsIGkpIHsNCj4gKwkJ
CWlmICgoam9pbmVkX3BpcGVzICYgQklUKHBsYW5lLT5waXBlKSkgPT0gMCB8fA0KPiArCQkJICAg
ICFuZXdfcGxhbmVfc3RhdGUtPnVhcGkudmlzaWJsZSkNCj4gKwkJCQljb250aW51ZTsNCj4gKw0K
PiArCQkJaWYgKCFwc3IyX3NlbF9mZXRjaF9wbGFuZV9zdGF0ZV9zdXBwb3J0ZWQobmV3X3BsYW5l
X3N0YXRlKSkgew0KPiArCQkJCWZ1bGxfdXBkYXRlID0gdHJ1ZTsNCj4gKwkJCQlnb3RvIGFwcGx5
X3N1X2FyZWE7DQo+ICsJCQl9DQo+ICsJCX0NCj4gKw0KPiAgCQkvKg0KPiAgCQkgKiBUaGUgV0Fz
IGNsYW1wIHRoZSBTVSByZWdpb24gdGhhdCBlbmRzIHVwIGluIHRoZSBwZXINCj4gIAkJICogdHJh
bnNjb2RlciBQU1IyX01BTl9UUktfQ1RMLCBzbyB0aGV5IGhhdmUgdG8gcnVuIG9uIHRoZQ0KPiBA
QCAtMzMwNyw2ICszMzI3LDcgQEAgaW50IGludGVsX3BzcjJfc2VsX2ZldGNoX3VwZGF0ZShzdHJ1
Y3QgaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0ZSwNCj4gIAkJcHNyMl9zZWxfZmV0Y2hfYWxpZ25f
c3VfYXJlYShzdGF0ZSwgam9pbmVkX3BpcGVzKTsNCj4gIAl9DQo+IA0KPiArYXBwbHlfc3VfYXJl
YToNCj4gIAlmb3JfZWFjaF9pbnRlbF9jcnRjX2luX3BpcGVfbWFzayhkaXNwbGF5LCBqb2luZWRf
Y3J0Yywgam9pbmVkX3BpcGVzKSB7DQo+ICAJCXJldCA9IHBzcjJfc2VsX2ZldGNoX2FwcGx5X3N1
X2FyZWEoc3RhdGUsIGpvaW5lZF9jcnRjLCBmdWxsX3VwZGF0ZSk7DQo+ICAJCWlmIChyZXQpDQo+
IC0tDQo+IDIuNTMuMA0KDQo=
