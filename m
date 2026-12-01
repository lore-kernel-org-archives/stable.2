Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093907;
	b=MNxKcka/VEHKJGXdcSwPAA3kJg5w2iQ2pU8Mwi26hmeZtkZGnkd47RkWp4mr5+PDbmGZ
	 zdxtuFO/wzX0mbkVej3KCuu5wG0vbirqxphMyD1t6QXTD+08ZptnUWmUIqHMJPgb1vLcw
	 sH+MQFubG7Hic3tcgOBTvswvK46Ev3VzRpdWXVXpxC+uxZqpWYMXwu0stJylHKCB5liTu
	 RAi+l/ViXAoTPva6YC6lv888sNvbqHTBoItH5Etd8VHe9w7e6ZKLwe3VB9sGmB5iElv1V
	 WVyPAZKtmHQ+xviwOGvLVjrXslRdBLRXAmd8QSLHXxw5zLz4bZouccelzfjpcycUykA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093907;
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
	bh=CsVo8igfvBLhmC7nl/+c0G1YxP+MJf1nNgFzUCTYxIk=;
	b=vjLAmCWjKGnXbxzxn3bFJhs9SBjN+s3LUf2oSP4iCMB0eiePI/W5f1WkIXj6yFirPkuC
	 D8koUOyDcAy0HQk5fWK04cN98cj02VLiXurFkKXmi0Kd4YJydqIkUCMJTXBTZnC0X8HhW
	 niqHFsxiNfrNPAJamBOmxTZfMGY386NwLY/KiNTrCV2sLBmdmc7+Bxp3wss24DDw78zds
	 KwAKN4iIW5tXRbrBQd/7CSMhCu9bhXLCrrkTDrsbYqin9AUVn4EtSScb1r8T2WuFQvotC
	 wu76j5TAePzoOfShyGUedX3usVbmvUmhkWSC0T5RyJUMm0Ud8NqWAFwi3UAU/dMgEhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GpcMu5Hc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6CA0606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6CA0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GpcMu5Hc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796093906; x=1827629906;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=CsVo8igfvBLhmC7nl/+c0G1YxP+MJf1nNgFzUCTYxIk=;
  b=GpcMu5HcEcHP0adsfXwwnniThU+6d9+Qw6EMCkuTa1XcyFS4kYXT2GNd
   mNb9anMV95gWzMV2spGjrUoJzkaOtBYJdi7E5toKBk46W9TdMcR94KpTE
   3oihfoFEArB3BdOdeI52YUTiovN6WUWhpye5ZqNMkSedJiYREiCPmnJ5k
   v87zc42qwTfWz1Sve0g3SrHwnYiiAziUA1pu5J9Ej5IKyck5l6X7ragTn
   VbhVGvHQC/OGOi+MEk78nKN5rGvmFeLDGQAwOirLuA+5MW72ABNhNwdV1
   eUN5Qq3N8cAkH2U16rUnRPvxmGJt95OlgIeujZ9/2pb6Z+4QkjOXwdI0S
   A==;
X-CSE-ConnectionGUID: ML2LQsU+QbSeOXhJDg+6ow==
X-CSE-MsgGUID: UW6JaRdjS9W8t/JgYfYEwg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4913653"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4913653"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 18:58:19 -0800
X-CSE-ConnectionGUID: PXWP2wbYR/WabiO78InBfQ==
X-CSE-MsgGUID: YqNhU7snQUeWnIPKKEApkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="15096441"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 18:58:18 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 18:58:18 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 18:58:18 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 18:58:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jQLdCumbZdrFIsdWfuKroY4lK8jVIWaVuAU/FwwcJlLaX7eXMn5l+R0OTK9XOZ3XkdB0fMtlljm/xeGXxznBM+RxvFC1ywwQIwtqNWzgTKPsEP8dqn9bjjxMxtbSVyzrc5ywIpG3WVFwAuVUWEnvxzkC/CKULkotMkNC8WAqHvRh4GaKFT7clgkjpWLn0a8cU8T3PEXnFLqkpbEpKmsrbAZgk5NWSSIvQg3ImK9Qc6tkYdQ0giakAK5AqqdOAcNa0V5qrPxJVLQF1WX8wSeetd/mq2mCzsSoi2YuGiWKlQczpmsJeZmZ0ReoHDlpdDpxoxp/QCrW/tHazH/glqevkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CsVo8igfvBLhmC7nl/+c0G1YxP+MJf1nNgFzUCTYxIk=;
 b=EwI13F6K0odORMBNdSX3u3ijOYZdEKIhwqv1Bl1YBEY/P6HdHwtBHta4PY6DMeOCW3Bd7kuridtwT4+OBVK0wtw2y9d0qmNRIHzkYlhCwAlL0zfrFNkC5eBaSc97Vun0WicWDX0KO36MyGHgseNwpOuYHOPeBGOrdLZONS/2/rfsXsHAXnegWMOblS+RUJ15w4/t0qJpyel0zG4Aep2wh0id82catZJeHCJpBDHbIeQqdOsHqSp9TCvbYuYW5r6QKglDcZhgH7OEpAHVp/nSEXZU6SoLguOR3HAl8AYkq9nAhTlq7paLnTRCoMAPkdblgpsllKahrDANnVIeHbfHKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by PH7PR11MB7569.namprd11.prod.outlook.com
 (2603:10b6:510:273::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Tue, 1 Dec 2026
 02:58:10 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::19f5:13eb:df52:68ff]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::19f5:13eb:df52:68ff%8]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 02:58:07 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Kahola, Mika" <mika.kahola@intel.com>, "intel-gfx@lists.freedesktop.org"
	<intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
	<intel-xe@lists.freedesktop.org>
CC: "Deak, Imre" <imre.deak@intel.com>, "Syrjala, Ville"
	<ville.syrjala@intel.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH v2] drm/i915/pps: Reject eDP ports whose PPS is already in
 use
Thread-Topic: [PATCH v2] drm/i915/pps: Reject eDP ports whose PPS is already
 in use
Thread-Index: AQHdfJTpo0SO8EpWYE2NcSf9OjWIX7dGXI2AgAEptPA=
Date: Tue, 1 Dec 2026 02:58:07 +0000
Message-ID: <DS4PPFE901A304F54B45AA4619946EBBDF7E34D2@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261123050422.3130438-1-suraj.kandpal@intel.com>
 <20261125042428.13167-1-suraj.kandpal@intel.com>
 <MW4PR11MB6570099276B3419EB39DC81DEF4E2@MW4PR11MB6570.namprd11.prod.outlook.com>
In-Reply-To: <MW4PR11MB6570099276B3419EB39DC81DEF4E2@MW4PR11MB6570.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|PH7PR11MB7569:EE_
x-ms-office365-filtering-correlation-id: b2527c83-eb79-42d1-8d96-08df4f56ed50
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|56012099006|38070700021|11063799006|261022075727099003|261022105027099003|261026140227099003|261021123027099003|261028144727099003|10067099003|261021121427099003|261026121527099003|261009223027099003|18002099003|22082099003|261102123227099003|4143699003|3023799007;
x-microsoft-antispam-message-info: Hiabkhhs1OiSoYOeapgS6MW/l4wXoryqK9N5K3omMgCNeYI1Wl/WLdvJ8FcHd5pYaZv6f9Dq3VMY7FlWpjhnT71bv3DTZW7680mCmkLvtC3fbGDwRJqGr88IpsjD4So1eh2s9PTpHhh6RsbMW74vRuwIAro6A5oBD3GScv6WZvcu4VrXmGjNfxE0tiNk4ARZ4LOtnimcTdMpcc6uF02UbGs8Yl4qTrlY2kyojkVtUlFYegSjRiCs9HhdLv1qwhB6vA/9B1SScXlLhpQMARdi2k5iywO0X6KdMWkdgWJx9mtxs5YE0PAQdjIPVZ3M+VF0QxcVNs276XzUvahSHSzmowFmu+HtOFZIgK6QewgJFKYtBbpDUc5ma/rTLdNXq9f7GSxg+oSDwXYoSQbBThuY4YlMhbp2/+Re3Wp3Z64CZKJLF4WJI1Algp46SQluN+IUP05okyJnBBitprIhMjv38jLfcrOi65S2RKvcpJIAf5r7cN8wpCl4y9UowkmgPMbO3vCelodqzrvdg95kNCNuYz+a7vICiFTWDMyHOPnstEO6qX9xfUdWEzyo7Ot595FUsjhgjvGSOd/YdBmQhDfG5Cj8Dk+fBkMLRAhztrVb3ZJTof69k0cCbgTOyUDVxWNqiSGUM96W13zGDW9N+wn218jTNIs2PgYOgTOmlaBgqiA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PPFE901A304F.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(56012099006)(38070700021)(11063799006)(261022075727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261028144727099003)(10067099003)(261021121427099003)(261026121527099003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(4143699003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UzB5SVZpanJRa0kyejJONFlZY0lIazFrZVFxenFkNzlSL1R5aFFxWk1QV2ts?=
 =?utf-8?B?NnQyMjd5c2twWjNFYmZkSC9mQ3lZMytSejlrSW1FSEhSTytXWktQQWhQem1L?=
 =?utf-8?B?QjVqT1RkTStGVTNSOXVoZDZCTm1pUlVjL1FBWjNqYmlaSnlUOTJPNFZjMFE2?=
 =?utf-8?B?eFBDc0ZBZ3MzVVlVSVlaV1M5VkZZUnRLMTBoR0k0NlpWemEyZXU4TEFML0pp?=
 =?utf-8?B?SnhkcDdJc04rYTlmSWFXbm0vUUswcEZQUU03cjVaWHI0cUlRbGFTK1l2dDJI?=
 =?utf-8?B?amdRd0dZRVFrTWExMEdFNzQvSE9xbkVmSHR6MG1vRno0ZFF2SUdMMHQyUlFj?=
 =?utf-8?B?czdLQ2NEL3lJRGVjdkNWdkpVdnYvMS9BL0pQdXFhZ1FPYnNhUjl3OVAwRGdW?=
 =?utf-8?B?QlJVQytkY1NSa1BxUVJZRGtCSHAxN1BqZGpIZG95SEFTMGZWQWVHbnFaYzFn?=
 =?utf-8?B?dEIzRVM2dzhVSmNRZG4zckw1d2htWExJb3o2OUlHNytKY3hyaFdmTmZUQ2tS?=
 =?utf-8?B?Tm1VNDJHcHM2UGhpVDRCVnJURld6MEswMGVrMUVRRVU2MGY0UW9mSDBkNlJ4?=
 =?utf-8?B?R1FKZXdZMjh4NysyZExPVWMwcGZvTFhPYjF6N2gxUUF6aThlcnhWMUhvMEVC?=
 =?utf-8?B?VG5uVVNtaFg4aXd6amQ5WWJPTk5yczFyeVRuTUZZdmdnVWppUHdwV3JkUURu?=
 =?utf-8?B?L0xDSE1JME1BSUVaa1RrMDhiMkh3amxBOEhESG5hNDVFR1hiazlKOGRVSDd5?=
 =?utf-8?B?bVU0SGNkdzVxQjE3VStuQlJIR3V6djAyQ1JnUFl1ODZJeHRoR0RXd2RwaU9y?=
 =?utf-8?B?VjJYRm8zYXphck9rUDllMDJpNEZwaVd4clRHalpHVzloamlPNUZpS3R1VXpr?=
 =?utf-8?B?WktRVGNJYUlqditTZGJPZk5FeWlFSG11c1hqNmt3YXNhNGsydjFuL2tiZEhN?=
 =?utf-8?B?d1FLWExuNEowaElSY25ZMTEvSERrcllUb0NQbWVqOVlHL1ZWdE02ZUZjOWNj?=
 =?utf-8?B?MDRWVGNPbzBtMnl0UjhiMTk3RlVaTWJkSXV5ZHRzVzRSSjFnTDBudmd1blMw?=
 =?utf-8?B?eEFqTTkxTUdmUnBnc21IVDlxbnpESWZ2aG55cFJUdmJDOUovU3Frd3ByNmMy?=
 =?utf-8?B?R0g4bGZyUktoNlVnNGhSY1o1WVMwU2JpVzlsVE1mcWhTS3ZKb2FOdDNvT05s?=
 =?utf-8?B?TTRlR1BrMEh5aHBYTUhZdmliOHg5VEpqVVRaZTBZci9BU0VUOXFFRkR0czQ1?=
 =?utf-8?B?UmU4NSs1M0pSZ051TlUzVGdkWldGa2pBQVJ4RURHeXRVeXJCQndhcERLMVVZ?=
 =?utf-8?B?azhqMFE3YkxpZTlUM1pZd1FKUEtHczRycU9RU3RLNFdBbjZpbUVZWTR6dWRv?=
 =?utf-8?B?V0VSaEMxekwveS9zaVdQYmxzU0JDU21TOHkrUnhPMHJRL043TjdvK3FVNFRa?=
 =?utf-8?B?YzA0LzNTc3pkZEExNThMcTNxUE04K1lPTWExMUtKYzVzd3lvSlliZHVNTWxt?=
 =?utf-8?B?a1NrSlZvajlzTUNJc3dhTktrcDlKZmFCZmtjVGpiK2VNZjJoQU9KbHBPYTFO?=
 =?utf-8?B?L2pBNDliYXBvaGhZRzA2M3l3YXJYWlRBWmJZbkZZS0o3a0x6b0VnUTg1N0NY?=
 =?utf-8?B?TEI2bzBzcXV1ZEZxMWZRTUN3UkVDNytIWmdGSzd3QXIxdG9ZemlPd3VKb1lH?=
 =?utf-8?B?REd4dVZBYlNReE5DMExtb1BZNEpOVTVRaXMzTGpPWFNGZEc0Y09zNTNtNkxL?=
 =?utf-8?B?Ylh2MThZa1hxS0llWEtNbE4xL3lJSW1IVUdlWHF5RVdBQVUreTQvOWhtQzBv?=
 =?utf-8?B?UmFKVjMzWGR4QmhCRFIxZkVkRDRzTlFoZDJSU2FsMk9sWmtaUCtlcjhvV0ZD?=
 =?utf-8?B?THF0bVRoN3VjSE0rVVN4ejRrbXBSYkFBVUI1SnhhTVh0VVVuWnB6c2xMSDhK?=
 =?utf-8?B?VVkvUyt2WjBGYzJHdjg2a0VCZWN5cHdvWmxWbHJ2bnRYZnZKWTNSWmJUVktN?=
 =?utf-8?B?bmxPRHlDdVdMVVp4M0hJNDNsa3hzV21GQkZiM1pRdDF2eU5Wc3hrc1hsYnI0?=
 =?utf-8?B?bG1MREFiMmtIeS9QSVZJZnA2UW8vSmZkL2JyZnE0QS9nSUw2V2VYMSsyZnJK?=
 =?utf-8?B?enc2YkFmbk1MbDFHaWh3TG1pbEY1YW5ZTWgrVy9veVZkUXdOdmVvY2l3WEhZ?=
 =?utf-8?B?OE1DWDJ5QkUxb3JkWXIvOVdRRFpBYm93b3FmclhKeSs3REttc1NkaTdiWm1N?=
 =?utf-8?B?L1Rmd21HTTliemsvMy9reG9Ldm5rNEdzWDVlZUhaYjhRVUJYRThrZXpueUpI?=
 =?utf-8?B?OVViOUNvVE5BOU9mTEJtTHBSOTR4bk9iS01jYkwxVW1OMWtRS1g2dz09?=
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
X-Exchange-RoutingPolicyChecked: k5m0lTrUiF2cYcCIBwFIxenoI/AQRp0vM5hmK5JCZEJzsR7lOD/Z5IAJRtlAU6KJWJ/WnfCKkGtsNKGRkSQIZEjcTA6hWM9KgRR9505Q5U9tYmAxiUCOoORNBXVPLOS029xNy04Up3HhkZ1+M+sbw1fC2deKklyab1QiuEovE37TzmWTyZOWBhZk62b+8TwY5oYSeavsVIdJSQmmMC3Zsophx0vwMfKLSZZISh9F1ElOnp9x6M6Mab8YyUVK7a/EJMI9hcWcuuzLqUkhjWwzALBP9SZsE7A72e+2rGqSzp/XJGgpvv/Sx0tLOXUF+w8XQbu7gyxKLsS0gg/z+iHJcQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2527c83-eb79-42d1-8d96-08df4f56ed50
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:58:07.6467
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9W16ZWgdoU80a4S6JkajX3p2r+hYm8DRRg+KyBSrz/DrLLxpvrr8qpQ00gajraKMhRbT5nxQjxbYSlRbDuIVoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7569
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBSRTogW1BBVENIIHYyXSBkcm0vaTkxNS9wcHM6IFJlamVjdCBlRFAgcG9ydHMg
d2hvc2UgUFBTIGlzIGFscmVhZHkgaW4NCj4gdXNlDQo+IA0KPiA+IC0tLS0tT3JpZ2luYWwgTWVz
c2FnZS0tLS0tDQo+ID4gRnJvbTogS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxAaW50ZWwu
Y29tPg0KPiA+IFNlbnQ6IFdlZG5lc2RheSwgMjUgTm92ZW1iZXIgMjAyNiA2LjI0DQo+ID4gVG86
IGludGVsLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGludGVsLXhlQGxpc3RzLmZyZWVkZXNr
dG9wLm9yZw0KPiA+IENjOiBEZWFrLCBJbXJlIDxpbXJlLmRlYWtAaW50ZWwuY29tPjsgU3lyamFs
YSwgVmlsbGUNCj4gPiA8dmlsbGUuc3lyamFsYUBpbnRlbC5jb20+OyBLYWhvbGEsIE1pa2EgPG1p
a2Eua2Fob2xhQGludGVsLmNvbT47DQo+ID4gS2FuZHBhbCwgU3VyYWogPHN1cmFqLmthbmRwYWxA
aW50ZWwuY29tPjsgc3RhYmxlQHZnZXIua2VybmVsLm9yZw0KPiA+IFN1YmplY3Q6IFtQQVRDSCB2
Ml0gZHJtL2k5MTUvcHBzOiBSZWplY3QgZURQIHBvcnRzIHdob3NlIFBQUyBpcw0KPiA+IGFscmVh
ZHkgaW4gdXNlDQo+ID4NCj4gPiBTb21lIFZCVHMgZGVjbGFyZSBhbiB1bnBvcHVsYXRlZCBlRFAg
cG9ydCBuZXh0IHRvIHRoZSByZWFsIHBhbmVsIGFuZA0KPiA+IGFzc2lnbiBib3RoIHRoZSBzYW1l
IFBQUy4gVGhlIGdob3N0IHBvcnQgYWRvcHRzIHRoZSBWREQgYml0IHRoZSByZWFsDQo+ID4gcG9y
dCB0dXJuZWQgb24sIGFuZCB3aGVuIGl0cyBEUENEIHJlYWQgZmFpbHMgaXQgY2xlYXJzIEVEUF9G
T1JDRV9WREQNCj4gPiB1bmRlcm5lYXRoIHRoZSByZWFsIHBvcnQuIFRoZSByZWFsIHBvcnQncyBW
REQgcmVmZXJlbmNlIGlzIHRoZW4gbmV2ZXINCj4gPiByZWxlYXNlZCwgbGVha2luZyBhbiBBVVgg
cG93ZXIgZG9tYWluIHJlZmVyZW5jZSBhbmQgYSBydW50aW1lIFBNDQo+ID4gd2FrZWxvY2s6DQo+
ID4NCj4gPiAgIGRybV9XQVJOX09OKGludGVsX2RwLT5wcHMudmRkX3dha2VyZWYpDQo+ID4gICBp
OTE1IHJhdy13YWtlcmVmcz0xIHdha2Vsb2Nrcz0xIG9uIGNsZWFudXANCj4gPg0KPiA+IFJlamVj
dCBhbiBlRFAgcG9ydCBpbiBwcHNfaW5pdGlhbF9zZXR1cCgpIGlmIGFub3RoZXIgZURQIHBvcnQg
YWxyZWFkeQ0KPiA+IHVzZXMgaXRzIFBQUywgYmVmb3JlIHRvdWNoaW5nIHRoZSBQUFMsIGFuZCBk
b24ndCBwaWNrIGEgUFBTIHRoYXQgaXMgaW4NCj4gPiB1c2Ugd2hlbiB0aGUgVkJUIGRvZXNuJ3Qg
c2F5IHdoaWNoIG9uZSB0byB1c2UuDQo+ID4NCj4gPiBGaXhlczogYmEyMWJiMjQ4MTBmICgiZHJt
L2k5MTU6IFJlamVjdCB1bnVzYWJsZSBwb3dlciBzZXF1ZW5jZXJzIikNCj4gPiBDbG9zZXM6DQo+
ID4gaHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Aub3JnL2RybS9pOTE1L2tlcm5lbC8tL3dvcmtf
aXRlbXMvMTcyMzINCj4gPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZyAjIHY3LjArDQo+IA0K
PiBSZXZpZXdlZC1ieTogTWlrYSBLYWhvbGEgPG1pa2Eua2Fob2xhQGludGVsLmNvbT4NCg0KVGhh
bmtzIGZvciB0aGUgcmV2aWV3IG1lcmdlZCB0byBkcm0taW50ZWwtbmV4dA0KDQpSZWdhcmRzLA0K
U3VyYWogS2FuZHBhbA0KPiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBTdXJhaiBLYW5kcGFsIDxzdXJh
ai5rYW5kcGFsQGludGVsLmNvbT4NCj4gPiAtLS0NCj4gPiB2MS0+djI6DQo+ID4gLVJlamVjdCB0
aGUgcG9ydCBpbiBwcHNfaW5pdGlhbF9zZXR1cCgpIGJhc2VkIG9uIHBwc19pZHggaW5zdGVhZCBv
Zg0KPiA+IHRyYWNraW5nIFZERCBvd25lcnNoaXAgKFZpbGxlKQ0KPiA+DQo+ID4gIGRyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYyAgfCAxMiArKysrLQ0KPiA+IGRyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHBzLmMgfCA1NyArKysrKysrKysrKysrKysrKyst
LS0tLS0NCj4gPiBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bwcy5oIHwgIDIg
Ky0NCj4gPiAgMyBmaWxlcyBjaGFuZ2VkLCA1NiBpbnNlcnRpb25zKCspLCAxNSBkZWxldGlvbnMo
LSkNCj4gPg0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX2RwLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0K
PiA+IGluZGV4IGVmMTY0YTc5NzYxOC4uMWJkNWU0YzZiZjVmIDEwMDY0NA0KPiA+IC0tLSBhL2Ry
aXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+ICsrKyBiL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IEBAIC03MjM4LDYgKzcyMzgsNyBA
QCBzdGF0aWMgYm9vbCBpbnRlbF9lZHBfaW5pdF9jb25uZWN0b3Ioc3RydWN0IGludGVsX2RwDQo+
ICppbnRlbF9kcCwNCj4gPiAgCXN0cnVjdCBpbnRlbF9lbmNvZGVyICplbmNvZGVyID0gJmRwX3Rv
X2RpZ19wb3J0KGludGVsX2RwKS0+YmFzZTsNCj4gPiAgCWJvb2wgaGFzX2RwY2Q7DQo+ID4gIAlj
b25zdCBzdHJ1Y3QgZHJtX2VkaWQgKmRybV9lZGlkOw0KPiA+ICsJaW50IHJldDsNCj4gPg0KPiA+
ICAJaWYgKCFpbnRlbF9kcF9pc19lZHAoaW50ZWxfZHApKQ0KPiA+ICAJCXJldHVybiB0cnVlOw0K
PiA+IEBAIC03MjYwLDcgKzcyNjEsMTUgQEAgc3RhdGljIGJvb2wgaW50ZWxfZWRwX2luaXRfY29u
bmVjdG9yKHN0cnVjdA0KPiBpbnRlbF9kcCAqaW50ZWxfZHAsDQo+ID4gIAlpbnRlbF9iaW9zX2lu
aXRfcGFuZWxfZWFybHkoZGlzcGxheSwgJmNvbm5lY3Rvci0+cGFuZWwsDQo+ID4gIAkJCQkgICAg
ZW5jb2Rlci0+ZGV2ZGF0YSk7DQo+ID4NCj4gPiAtCWlmICghaW50ZWxfcHBzX2luaXQoaW50ZWxf
ZHApKSB7DQo+ID4gKwlyZXQgPSBpbnRlbF9wcHNfaW5pdChpbnRlbF9kcCk7DQo+ID4gKwlpZiAo
cmV0ID09IC1FQlVTWSkgew0KPiA+ICsJCWRybV9pbmZvKGRpc3BsYXktPmRybSwNCj4gPiArCQkJ
ICJbRU5DT0RFUjolZDolc10gUFBTIGFscmVhZHkgaW4gdXNlLCBkaXNhYmxpbmcNCj4gZURQXG4i
LA0KPiA+ICsJCQkgZW5jb2Rlci0+YmFzZS5iYXNlLmlkLCBlbmNvZGVyLT5iYXNlLm5hbWUpOw0K
PiA+ICsJCWdvdG8gb3V0X2ZpbmlfcGFuZWw7DQo+ID4gKwl9DQo+ID4gKw0KPiA+ICsJaWYgKHJl
dCkgew0KPiA+ICAJCWRybV9pbmZvKGRpc3BsYXktPmRybSwNCj4gPiAgCQkJICJbRU5DT0RFUjol
ZDolc10gdW51c2FibGUgUFBTLCBkaXNhYmxpbmcgZURQXG4iLA0KPiA+ICAJCQkgZW5jb2Rlci0+
YmFzZS5iYXNlLmlkLCBlbmNvZGVyLT5iYXNlLm5hbWUpOyBAQCAtDQo+IDczOTEsNiArNzQwMCw3
IEBADQo+ID4gc3RhdGljIGJvb2wgaW50ZWxfZWRwX2luaXRfY29ubmVjdG9yKHN0cnVjdCBpbnRl
bF9kcCAqaW50ZWxfZHAsDQo+ID4NCj4gPiAgb3V0X3ZkZF9vZmY6DQo+ID4gIAlpbnRlbF9wcHNf
dmRkX29mZl9zeW5jKGludGVsX2RwKTsNCj4gPiArb3V0X2ZpbmlfcGFuZWw6DQo+ID4gIAlpbnRl
bF9iaW9zX2ZpbmlfcGFuZWwoJmNvbm5lY3Rvci0+cGFuZWwpOw0KPiA+DQo+ID4gIAlyZXR1cm4g
ZmFsc2U7DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50
ZWxfcHBzLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHBzLmMN
Cj4gPiBpbmRleCA0NDJiMDA0OTFhODguLmNiMjQwYjdkNGFjZiAxMDA2NDQNCj4gPiAtLS0gYS9k
cml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bwcy5jDQo+ID4gKysrIGIvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wcHMuYw0KPiA+IEBAIC0zODQsMTIgKzM4NCwz
NCBAQCBzdGF0aWMgYm9vbCBpbnRlbF9wcHNfaXNfdmFsaWQoc3RydWN0IGludGVsX2RwDQo+ICpp
bnRlbF9kcCkNCj4gPiAgCXJldHVybiB0cnVlOw0KPiA+ICB9DQo+ID4NCj4gPiArc3RhdGljIGJv
b2wgcHBzX2luX3VzZShzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwLCBpbnQgcHBzX2lkeCkgew0K
PiA+ICsJc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXkgPSB0b19pbnRlbF9kaXNwbGF5KGlu
dGVsX2RwKTsNCj4gPiArCXN0cnVjdCBpbnRlbF9lbmNvZGVyICplbmNvZGVyOw0KPiA+ICsNCj4g
PiArCWZvcl9lYWNoX2ludGVsX2RwKGRpc3BsYXktPmRybSwgZW5jb2Rlcikgew0KPiA+ICsJCXN0
cnVjdCBpbnRlbF9kcCAqZHAgPSBlbmNfdG9faW50ZWxfZHAoZW5jb2Rlcik7DQo+ID4gKw0KPiA+
ICsJCWlmIChkcCA9PSBpbnRlbF9kcCB8fCBlbmNvZGVyLT50eXBlICE9IElOVEVMX09VVFBVVF9F
RFApDQo+ID4gKwkJCWNvbnRpbnVlOw0KPiA+ICsNCj4gPiArCQlpZiAoZHAtPnBwcy5wcHNfaWR4
ID09IHBwc19pZHgpDQo+ID4gKwkJCXJldHVybiB0cnVlOw0KPiA+ICsJfQ0KPiA+ICsNCj4gPiAr
CXJldHVybiBmYWxzZTsNCj4gPiArfQ0KPiA+ICsNCj4gPiAgc3RhdGljIGludA0KPiA+IC1ieHRf
aW5pdGlhbF9wcHNfaWR4KHN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5LCBwcHNfY2hlY2sg
Y2hlY2spDQo+ID4gK2J4dF9pbml0aWFsX3Bwc19pZHgoc3RydWN0IGludGVsX2RwICppbnRlbF9k
cCwgcHBzX2NoZWNrIGNoZWNrKQ0KPiA+ICB7DQo+ID4gKwlzdHJ1Y3QgaW50ZWxfZGlzcGxheSAq
ZGlzcGxheSA9IHRvX2ludGVsX2Rpc3BsYXkoaW50ZWxfZHApOw0KPiA+ICAJaW50IHBwc19pZHgs
IHBwc19udW0gPSBpbnRlbF9udW1fcHBzKGRpc3BsYXkpOw0KPiA+DQo+ID4gIAlmb3IgKHBwc19p
ZHggPSAwOyBwcHNfaWR4IDwgcHBzX251bTsgcHBzX2lkeCsrKSB7DQo+ID4gKwkJaWYgKHBwc19p
bl91c2UoaW50ZWxfZHAsIHBwc19pZHgpKQ0KPiA+ICsJCQljb250aW51ZTsNCj4gPiArDQo+ID4g
IAkJaWYgKGNoZWNrKGRpc3BsYXksIHBwc19pZHgpKQ0KPiA+ICAJCQlyZXR1cm4gcHBzX2lkeDsN
Cj4gPiAgCX0NCj4gPiBAQCAtMzk3LDcgKzQxOSw3IEBAIGJ4dF9pbml0aWFsX3Bwc19pZHgoc3Ry
dWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXksDQo+IHBwc19jaGVjayBjaGVjaykNCj4gPiAgCXJl
dHVybiAtMTsNCj4gPiAgfQ0KPiA+DQo+ID4gLXN0YXRpYyBib29sDQo+ID4gK3N0YXRpYyBpbnQN
Cj4gPiAgcHBzX2luaXRpYWxfc2V0dXAoc3RydWN0IGludGVsX2RwICppbnRlbF9kcCkgIHsNCj4g
PiAgCXN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5ID0gdG9faW50ZWxfZGlzcGxheShpbnRl
bF9kcCk7IEBADQo+ID4gLTQwOCw3ICs0MzAsNyBAQCBwcHNfaW5pdGlhbF9zZXR1cChzdHJ1Y3Qg
aW50ZWxfZHAgKmludGVsX2RwKQ0KPiA+DQo+ID4gIAlpZiAoZGlzcGxheS0+cGxhdGZvcm0udmFs
bGV5dmlldyB8fCBkaXNwbGF5LT5wbGF0Zm9ybS5jaGVycnl2aWV3KSB7DQo+ID4gIAkJdmx2X2lu
aXRpYWxfcG93ZXJfc2VxdWVuY2VyX3NldHVwKGludGVsX2RwKTsNCj4gPiAtCQlyZXR1cm4gdHJ1
ZTsNCj4gPiArCQlyZXR1cm4gMDsNCj4gPiAgCX0NCj4gPg0KPiA+ICAJLyogZmlyc3QgYXNrIHRo
ZSBWQlQgKi8NCj4gPiBAQCAtNDIyLDEzICs0NDQsMTUgQEAgcHBzX2luaXRpYWxfc2V0dXAoc3Ry
dWN0IGludGVsX2RwICppbnRlbF9kcCkNCj4gPg0KPiA+ICAJLyogVkJUIHdhc24ndCBwYXJzZWQg
eWV0PyBwaWNrIG9uZSB3aGVyZSB0aGUgcGFuZWwgaXMgb24gKi8NCj4gPiAgCWlmIChpbnRlbF9k
cC0+cHBzLnBwc19pZHggPCAwKQ0KPiA+IC0JCWludGVsX2RwLT5wcHMucHBzX2lkeCA9IGJ4dF9p
bml0aWFsX3Bwc19pZHgoZGlzcGxheSwNCj4gcHBzX2hhc19wcF9vbik7DQo+ID4gKwkJaW50ZWxf
ZHAtPnBwcy5wcHNfaWR4ID0gYnh0X2luaXRpYWxfcHBzX2lkeChpbnRlbF9kcCwNCj4gPiArcHBz
X2hhc19wcF9vbik7DQo+ID4gIAkvKiBkaWRuJ3QgZmluZCBvbmU/IHBpY2sgb25lIHdoZXJlIHZk
ZCBpcyBvbiAqLw0KPiA+ICAJaWYgKGludGVsX2RwLT5wcHMucHBzX2lkeCA8IDApDQo+ID4gLQkJ
aW50ZWxfZHAtPnBwcy5wcHNfaWR4ID0gYnh0X2luaXRpYWxfcHBzX2lkeChkaXNwbGF5LA0KPiBw
cHNfaGFzX3ZkZF9vbik7DQo+ID4gKwkJaW50ZWxfZHAtPnBwcy5wcHNfaWR4ID0gYnh0X2luaXRp
YWxfcHBzX2lkeChpbnRlbF9kcCwNCj4gPiArcHBzX2hhc192ZGRfb24pOw0KPiA+ICAJLyogZGlk
bid0IGZpbmQgb25lPyBwaWNrIGFueSAqLw0KPiA+ICAJaWYgKGludGVsX2RwLT5wcHMucHBzX2lk
eCA8IDApIHsNCj4gPiAtCQlpbnRlbF9kcC0+cHBzLnBwc19pZHggPSBieHRfaW5pdGlhbF9wcHNf
aWR4KGRpc3BsYXksIHBwc19hbnkpOw0KPiA+ICsJCWludGVsX2RwLT5wcHMucHBzX2lkeCA9IGJ4
dF9pbml0aWFsX3Bwc19pZHgoaW50ZWxfZHAsIHBwc19hbnkpOw0KPiA+ICsJCWlmIChpbnRlbF9k
cC0+cHBzLnBwc19pZHggPCAwKQ0KPiA+ICsJCQlyZXR1cm4gLUVCVVNZOw0KPiA+DQo+ID4gIAkJ
ZHJtX2RiZ19rbXMoZGlzcGxheS0+ZHJtLA0KPiA+ICAJCQkgICAgIltFTkNPREVSOiVkOiVzXSBu
byBpbml0aWFsIHBvd2VyIHNlcXVlbmNlciwNCj4gYXNzdW1pbmcgJXNcbiIsDQo+ID4gQEAgLTQ0
MSw3ICs0NjUsMTMgQEAgcHBzX2luaXRpYWxfc2V0dXAoc3RydWN0IGludGVsX2RwICppbnRlbF9k
cCkNCj4gPiAgCQkJICAgIHBwc19uYW1lKGludGVsX2RwKSk7DQo+ID4gIAl9DQo+ID4NCj4gPiAt
CXJldHVybiBpbnRlbF9wcHNfaXNfdmFsaWQoaW50ZWxfZHApOw0KPiA+ICsJaWYgKHBwc19pbl91
c2UoaW50ZWxfZHAsIGludGVsX2RwLT5wcHMucHBzX2lkeCkpDQo+ID4gKwkJcmV0dXJuIC1FQlVT
WTsNCj4gPiArDQo+ID4gKwlpZiAoIWludGVsX3Bwc19pc192YWxpZChpbnRlbF9kcCkpDQo+ID4g
KwkJcmV0dXJuIC1FTk9ERVY7DQo+ID4gKw0KPiA+ICsJcmV0dXJuIDA7DQo+ID4gIH0NCj4gPg0K
PiA+ICB2b2lkIHZsdl9wcHNfcmVzZXRfYWxsKHN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5
KSBAQCAtMTcwNSw5DQo+ID4gKzE3MzUsOSBAQCB2b2lkIGludGVsX3Bwc19lbmNvZGVyX3Jlc2V0
KHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHApDQo+ID4gIAl9DQo+ID4gIH0NCj4gPg0KPiA+IC1i
b29sIGludGVsX3Bwc19pbml0KHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHApDQo+ID4gK2ludCBp
bnRlbF9wcHNfaW5pdChzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwKQ0KPiA+ICB7DQo+ID4gLQli
b29sIHJldDsNCj4gPiArCWludCByZXQ7DQo+ID4NCj4gPiAgCWludGVsX2RwLT5wcHMuaW5pdGlh
bGl6aW5nID0gdHJ1ZTsNCj4gPiAgCUlOSVRfREVMQVlFRF9XT1JLKCZpbnRlbF9kcC0+cHBzLnBh
bmVsX3ZkZF93b3JrLA0KPiA+IGVkcF9wYW5lbF92ZGRfd29yayk7IEBAIC0xNzE2LDEwICsxNzQ2
LDExIEBAIGJvb2wNCj4gPiBpbnRlbF9wcHNfaW5pdChzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2Rw
KQ0KPiA+DQo+ID4gIAl3aXRoX2ludGVsX3Bwc19sb2NrKGludGVsX2RwKSB7DQo+ID4gIAkJcmV0
ID0gcHBzX2luaXRpYWxfc2V0dXAoaW50ZWxfZHApOw0KPiA+IC0NCj4gPiAtCQlwcHNfaW5pdF9k
ZWxheXMoaW50ZWxfZHApOw0KPiA+IC0JCXBwc19pbml0X3JlZ2lzdGVycyhpbnRlbF9kcCwgZmFs
c2UpOw0KPiA+IC0JCXBwc192ZGRfaW5pdChpbnRlbF9kcCk7DQo+ID4gKwkJaWYgKHJldCAhPSAt
RUJVU1kpIHsNCj4gPiArCQkJcHBzX2luaXRfZGVsYXlzKGludGVsX2RwKTsNCj4gPiArCQkJcHBz
X2luaXRfcmVnaXN0ZXJzKGludGVsX2RwLCBmYWxzZSk7DQo+ID4gKwkJCXBwc192ZGRfaW5pdChp
bnRlbF9kcCk7DQo+ID4gKwkJfQ0KPiA+ICAJfQ0KPiA+DQo+ID4gIAlyZXR1cm4gcmV0Ow0KPiA+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bwcy5oDQo+
ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bwcy5oDQo+ID4gaW5kZXgg
ZjdjOTZkNzViZTQ1Li5iMWUwNGZjNzQ0YmIgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUv
ZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wcHMuaA0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfcHBzLmgNCj4gPiBAQCAtNDMsNyArNDMsNyBAQCB2b2lkIGludGVs
X3Bwc192ZGRfb2ZmX3N5bmMoc3RydWN0IGludGVsX2RwDQo+ID4gKmludGVsX2RwKTsgIGJvb2wg
aW50ZWxfcHBzX2hhdmVfcGFuZWxfcG93ZXJfb3JfdmRkKHN0cnVjdCBpbnRlbF9kcA0KPiA+ICpp
bnRlbF9kcCk7ICB2b2lkIGludGVsX3Bwc193YWl0X3Bvd2VyX2N5Y2xlKHN0cnVjdCBpbnRlbF9k
cA0KPiA+ICppbnRlbF9kcCk7DQo+ID4NCj4gPiAtYm9vbCBpbnRlbF9wcHNfaW5pdChzdHJ1Y3Qg
aW50ZWxfZHAgKmludGVsX2RwKTsNCj4gPiAraW50IGludGVsX3Bwc19pbml0KHN0cnVjdCBpbnRl
bF9kcCAqaW50ZWxfZHApOw0KPiA+ICB2b2lkIGludGVsX3Bwc19pbml0X2xhdGUoc3RydWN0IGlu
dGVsX2RwICppbnRlbF9kcCk7ICB2b2lkDQo+ID4gaW50ZWxfcHBzX2VuY29kZXJfcmVzZXQoc3Ry
dWN0IGludGVsX2RwICppbnRlbF9kcCk7DQo+ID4NCj4gPiAtLQ0KPiA+IDIuMzQuMQ0KDQo=
