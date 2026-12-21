Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797850600;
	b=l7LvtL3Cqfn0xS9+7IK4TVwIEelxsfoAaQgc9kEsywarwTCVAedlBFvDY3dcrgrRPDyP
	 QyEXjX4gU4Bv31t+3eE2bIuGoZPI0hiRlrkmeGVxdiNsgHHTARoeZ2xVDj7MW/EjDeBAG
	 9WYoDE51Lk72ipnh47fByaFh7rBwWoMBx7FLMZGK/Vbv3iI0iby49cMA1doSlhr2NWRQ9
	 OJNGNvW19nwyAKrflicWEfVBfz1eielUNyZU3YPDKmWH6eXH5Lqe4ciNYzhEx1VSBFk2r
	 Az9LEmo+MCId4hrMkRXy5HLDdwoPXMVpb+3sk7K09Gux2on5H0I+M5MTbkjGYxdqDuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850600;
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
	bh=a3RzXHYX1HXJqznZiHfIs9p+cdooTIAHetJlc8YZD4s=;
	b=d/UqAaIlYFDbUjCwul16XD08NyU7VGT4m941mz7gqElwXD+fgzVMM8cCSsG5SPxZrn2h
	 9m6yNFm811hHYbWDVdCD8Ht0GIKhjHt+uo3Ix9hf0Jtiv/PQssXaU7v7lhMCtf5+vqhgq
	 QaZUdjq1KT2nM4xDp3dYPHut3bos90iAkpV2wjm3kOCfuBXyMW4PH0on8IaomFMfYsi5M
	 s14GroRAPLHicMey4hDmDjpCwz8gq2m4oJNPjO9UTfllj6iP83Ww8pMi/Hvbs8T5/acem
	 UIAl+Cx5moJks+2s9U1eG6BVkReSLuZWqUnVOscSF3U0A5y7B7Amx5vfJj1J+4a6+dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nQiHtwL0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2526606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2526606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nQiHtwL0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797850600; x=1829386600;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=a3RzXHYX1HXJqznZiHfIs9p+cdooTIAHetJlc8YZD4s=;
  b=nQiHtwL0e7JWGnbhHP+e4m/IrHv6cE0XbMeT5ysTAWX7Q6MXPntEMTty
   gIzQieugjihVQ3s1VPhvs1dL+mTGgHctYwBES3ifnqkkVcfEpZ8AMJcSW
   Rr8m66gtob6AK3cwQiSRLUuonelf1Iv4BK2Km2n9kRIRF+oTjHjlPaF8Y
   1z2euOCslKlTOYR3qdjfC/noIso65jxvvwFBX97Satyx2Ns0EDxh3n/dL
   6un5x49wHgioLmSSQjOgrDM/W8L5Nizn37FwZLrxqerwvCzCAFjvMlo1r
   NygMd9bNpBilRwkKPAU8WI4V8wIE+h1Re239j+M0SGpXjYlMXrrKFWPiS
   w==;
X-CSE-ConnectionGUID: cZPUclaJT7OPnZ4Tc8cr+g==
X-CSE-MsgGUID: WwkenW/ST9awXiJr3zTpfw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6815686"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6815686"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:56:39 -0800
X-CSE-ConnectionGUID: QiO16I1BQgacMYiV3cal/Q==
X-CSE-MsgGUID: VbowNBrbStukWtMjxaLyIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18930936"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:56:38 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:56:38 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 02:56:38 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.31)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 02:56:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rdFI/rycKQrvhFMb8iFauHwvksC7ucYe221WPl7kZEgm2UMRCcbKueNhawf9vvr6Mrirl71xXuiR8ho9Vk+w4GWedLJRhZFJmua8khQCYUcjrrRq6iKu72iSzHfkilKrufLYokZ243tLisMizc5CtI0bH5pvx5E0QGlxyAmmU4Ue9vEsSNqo3zKgz11pRnRbE46xt8MdZYawil7/e7vLqwpbkumdHZHsBLtRsNZCrU9KCQakIpZeXQNOoxRm/YJlRWrSJt7Hum89qPYG0NpOEE/q86SE7IYpLCJh7qrnn0KJOyOg4/CagtfcummDAJo79qGa/UMblRUNUC2+6vFn8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a3RzXHYX1HXJqznZiHfIs9p+cdooTIAHetJlc8YZD4s=;
 b=v2JxAho/a8ldxWZD+zGSi2Nj7/aAKRecmSn+UXMn4Gg403Za96+3yiusha/yfP2+I18keq8aXUPwVNDQw3AIVHwJNE0DH7diIpwZZ4IYg0uSx2pmUrB/ZJZnIRjYmGrCWVkEd4pPqrmyTk7gaZdqpzyrI5vv6cRDq+QiKYPgCasgfBBxeFt8Tu2/m8vwv+rF3wf5HS/v1J6RguNa5aviqnCE7UnVrpK6xmFc1vfc/UNMSFS+TGJrq/4LNkPW58umiP7OlfeiyyjZci/MPjjd+mOTzKn/4bZYXrXbwAd0vhpedjJGwMUbam0RPy4sdxuEZW0fUWT9SYDRhUxZn+CwlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 LVUPR11MB9589.namprd11.prod.outlook.com (2603:10b6:408:3a4::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:56:35 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:56:35 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"antiani100@gmail.com" <antiani100@gmail.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "jani.nikula@linux.intel.com"
	<jani.nikula@linux.intel.com>
Subject: Re: [PATCH v2] drm/i915/psr: Add quirk to ignore PSR setup time on
 Dell XPS 15 9520
Thread-Topic: [PATCH v2] drm/i915/psr: Add quirk to ignore PSR setup time on
 Dell XPS 15 9520
Thread-Index: AQHdkR8Y+aT9i5vuc0aaWMVrDRgmELdnUaQA
Date: Mon, 21 Dec 2026 10:56:35 +0000
Message-ID: <7a7fd25fba2ff84d250ed0ce757ce21746a7d325.camel@intel.com>
References: <20261220-xps9520-psr-setup-time-v2-1-096a6da87027@gmail.com>
In-Reply-To: <20261220-xps9520-psr-setup-time-v2-1-096a6da87027@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|LVUPR11MB9589:EE_
x-ms-office365-filtering-correlation-id: 329cf573-9b14-40b4-17ec-08df5f5114a5
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|38070700021|261026121527099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|6133799003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info: Pucg9PkLfM3nYeYuWxoBNrelhnzKSuSgWFLiIu5v7RkFSxzTrxmZCZGIOPqEIBmOM1W9mszHNdhEO9XVnogl/PTflDOEFVcvkTt9s5HQ/tmVfN0w8WKmPBifktmxbaIOOAwxUeflhVhGslodOYiCfiPsqPCmTVmIlJyt1b34AZ3jMJXwtKsA+tPnJakoL+G6EwrVOnp3uoKNDzPuck2YGAwPV0g/1S0d8VlM6RlVLmAioNnpAoCHABZd7SqF67MJMheUnMbl1Xloh/Us2+Pg9ykTZK8QBr0AG+8UWGTZGZpFzWZjaRm7vfFCCwY0iWpWMvCT8fTjGSE74Xkiy2s5/28804PXmahf+zC5X4rdD9JRj0Ak/IzefsjEurf6RiiaLU/BVVU6J9kVNbpWRn0t4cD3FATi2h/qdqFYjsTU3RSHOAASSDA8LiNVoP3EVLwGUUqlQ6c1uu0juf4bmlMGEfZtrptLvfCWh8s3ny1/EKzfgbZX9gWub/cy4a/+uY5QFVFfEyxw2dFjK6hSr7c1vmtQmifnn7fqXR/9NN5tfpl0VBRVs4aRwLdpx0Yme5WBF0i8zLWj3w1BNOuxWeciKhS0aGERSkSd4JNyDB33aoeSIBln6Thp5slp0Mc+kIWf6F1iqZQBZ+eznJvo6hZs6tBW3d5u/P0cBbIH12zTCSg=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6019.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(38070700021)(261026121527099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y2hxbHlNTVpRdVJ4OEFpQzg2L1NkZ0lRcHQ3RFFmZzJZdUtaa1dqYkx4R2JR?=
 =?utf-8?B?Sjk3VHNSbkF2ejQwVElzWVdXZnZjd3FjaHF6d1Q1R0NVU3VwbTVNQzd1QmhE?=
 =?utf-8?B?QTE3WDhFM1NGbGxUUlR5bU1Bb3RQanZJaHYxMmJzamY5UmVQdlp0SUtMT0Yz?=
 =?utf-8?B?SWpxRkpIRHpDKzUxaEdQV2RoY0t0TnpLb2tsY3pMQ2JLdzVMMjJSUkdETEVi?=
 =?utf-8?B?OXRrdVhXSVE3cXJTVmVoYTZjeGxSYVBOM0NtMVRoNGhiQjZjbFpzYitMMHNG?=
 =?utf-8?B?ZTQ2czU1elZQZ2toTUh5TjlYZFAyODd6ZE80UmQrZm1sOXVzMkxyd0dEdlpW?=
 =?utf-8?B?cjhLM0lCRFI1Rk1DUldOVWFRTG5GbVBkeHVKWmNXRnAxK1oyZzN5eEFOb2FC?=
 =?utf-8?B?Z1JNbnhNQ2xQbVZQNjBJeThKY0pvUXBubSt4M2N1MHVuaUc4K2xITVc0aU1s?=
 =?utf-8?B?blJzaVBBdlhuTnQ5MlRtT2tnUkwrZGhLY2hIVy9TUFdPSGFLQ2t1dFhvazFU?=
 =?utf-8?B?dmVwNURoRjFDQWNtRkFmUmd2Rm5vd0dkdXJZRWVHU3Z2bytRTmhlR0lwWTRm?=
 =?utf-8?B?WVVWUXd3SnEzWHlqYnNBNkhGQmhhVG4zNmZyelI4SkUzQUZJalV4TUg5YUZF?=
 =?utf-8?B?U2JSQ1RQa1k1MTVYK0Y4dzA1Q2xJV2JITjBOenA3N1RyeHoxY3c4MjBPOG9S?=
 =?utf-8?B?dU1yWFNVY2RTYVVHdEFOb2lPelZiaCtuMjFWSXN1b0tMcFBpbzR3SjBRU3Bn?=
 =?utf-8?B?SnMycUIzOVpLaCtWNzRnSkZDaEZLU3plYXFJZHcrVzF5ZWJiMm1qL09hWHZu?=
 =?utf-8?B?d3VZWUtDUXNPMzNZZ0ZIdUNyODRZMGpUYXNmOEFycFpXVUxpc292MDYrOG83?=
 =?utf-8?B?eVd6NEwyWGptMlN1WGJsYnpaTHRRbExKWkZMVmRPdEx5R000SGxtTC9MTVFt?=
 =?utf-8?B?MDZkbGNxTnZaUWlETGJuT2d4SHkwNXdDRmFONFpaZXRUa2RXb1pNUDhIZXR2?=
 =?utf-8?B?WWw4cWlPdmpDcndQaTFmWll5bkpvUVNFUTBpRlJsR2daVzllLzZVdDFOd01i?=
 =?utf-8?B?Zmx6UlJIbldGSjMrN2tIK216aml2b0gzOHA2TWtJNVpYUm9hcmdHcjZ4RGtS?=
 =?utf-8?B?Ui82aTFiUW02TWxma2VGYlBVdEJ2aWZkaDUzSGxLT2hpd2FGYW82Tm9tOWVF?=
 =?utf-8?B?UERYVkY3ckdVeXVvWXgxSm0rUmdzbFlZNXZxcm1vbEVkYmgyRDFta013ZFNK?=
 =?utf-8?B?VThveS9zM1hVa0pjTGpoMVA4dWZ0MUNyYXEvVThOdFJkMnJBNnp6ckJkQlZP?=
 =?utf-8?B?T1huTUUyUGx0Zjdwdmc1TnZNblNxc0ZIOHZCckdEeTBGeHNnSmRnME02ZTZO?=
 =?utf-8?B?dE8yZmZjYkNZTUQwUFdCOUNWWEtoTWV6WjVCM080NHk3WEw5bEkyNXlYVmY0?=
 =?utf-8?B?cmtGZ1N1YzJiY2w5c0FlRkdCeFowVyt6RnJWdTRQd3VlSWl6VnZZRndUbGpi?=
 =?utf-8?B?ejVMUmtRY3UxZnNva1lCRVJtY1BSVmpaUXYwWWxvVUJDNW5JY1dCOGg1UG1V?=
 =?utf-8?B?N0p1RHhQMGQyRk5HR2FMQWJNZTc2b3oxN293eWdrRy9tSzgrdEZyN29sKy9S?=
 =?utf-8?B?eXBPZmdPS3pkNWgzOHdsWHdHWmg1NWtseHUraG9jMG5VNjdZUk5TU0x1U05H?=
 =?utf-8?B?Ym1Jb1pvRUp3Q0tnNThpRkxOYmJFS0FzUk40UUptZ1cwaHhtRmJsckZwa1VG?=
 =?utf-8?B?UWhYMGo1MnNMZ3FyN1ZzWWMxKytPRGlQME9BVk9LQkhEYlQ1eEw1ZzJBL1VS?=
 =?utf-8?B?UEhNYVJLNmhaWjhCYXBvZUN6eUlsdUVGeVdEcFFnc3drdDVEejdQL25jT2g2?=
 =?utf-8?B?UDA4dC9yUlcwZ0RLVHU2MTRYejNEeTh3S1Z3YnpVZ1VIZlBhQzArRXo5K1FL?=
 =?utf-8?B?WHpnV0UwNjQ3ZzhPRTNXT0ZYSktFY3VPZEY5OXhSZWozZjcwVDkyczNIOXcv?=
 =?utf-8?B?bk8vS1ZGUnNPL0h6Y2FlNnZxamhIN2dRRDhORDRtbjF2VVdXK0padnd6RmZn?=
 =?utf-8?B?ejcyRCtyd2NtRHY0WlVYZks3bTQyaXByVFJiQWIvK3N2U0dibUlFV285dXFM?=
 =?utf-8?B?MEN2MUk0d0k5QVR3elg4a1FDWERTWWRMekVpMFcvbVRVMGgvNHRPamdJcEs4?=
 =?utf-8?B?bk1KQUttQUdqeWJmRUlFcGh3MHdCUTFLTlNwa3o3RkdtZDZ1VlUvMmlZVkRY?=
 =?utf-8?B?dG83SDZLSXF5ZzRKbFoyUnA0elFtd1pSVTJWa29tQ3R3VDZXUm9haUJqd0JU?=
 =?utf-8?B?TUZGNHlQbGNOczJMSWoreG1xb1NxOVl4cVNmWlZac0VKZVFaaC9TWWd5SWVp?=
 =?utf-8?Q?EGpfB6W357gG9e2M=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <1A151C47D4548943B7FEE3B0255AC57C@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: LaN2Imo8A0k1Kg225j8qeGGHjFarwWfw6Y9NEd3t/JESxOJb0lIfrIAymz0N625AsiJIIXnnLVuzf8XCT/+gh743wQ4giqP5+jwmPbFn+msnvDX+TllCiFfOkIyo0QjjA7Gnzp9PyJXbZ8UScjUXk2tjhrLlwMnjOISMabc4YO6RNURP73Ec+r7gtx9olrzhnIz3dbEs/ykBcS6NvDCAEgk/UTn3DMWOLudLuC1GeDj+Q9jxVVAxxMZsp8HN0Od9sd9kCvQM3QHs7QgSJkILYmNEBFt4Ir1Shdh00kGmKz6bhMVm5tqSB2pc+Ti34ePRTMHuSDEv1aNGZAgA6aV0kA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 329cf573-9b14-40b4-17ec-08df5f5114a5
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 10:56:35.2235
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: C/bvgI6YpMhffJ/FePjpEzjhGwoP9GhdUCkizYB4uIi9AnbfgTu0er/mIyyFoO/w1Bs2b0YNhlqMmCKbdSTmoH8G8L0R8FZZITr1N2pSpXk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVUPR11MB9589
X-OriginatorOrg: intel.com

T24gU3VuLCAyMDI2LTEyLTIwIGF0IDIzOjQzIC0wODAwLCBBbmkgQWdnYXJ3YWwgdmlhIEI0IFJl
bGF5IHdyb3RlOg0KPiBGcm9tOiBBbmkgQWdnYXJ3YWwgPGFudGlhbmkxMDBAZ21haWwuY29tPg0K
PiANCj4gVGhlIFNhbXN1bmcgT0xFRCBwYW5lbCAoRURJRCBTREMgMHg0MTRkLCBzaW5rIE9VSSBi
YTo0MTo1OSkgaW4gdGhlDQo+IERlbGwgWFBTIDE1IDk1MjAgcmVwb3J0cyBhIFBTUiBzZXR1cCB0
aW1lIG9mIDMzMCB1czogRFBDRCAweDA3MSBiaXRzDQo+IDM6MSBhcmUgMDAwYiwgdGhlIGRlZmF1
bHQgZW5jb2RpbmcuIEl0cyBvbmx5IG1vZGUsIDM0NTZ4MjE2MEA2MCB3aXRoDQo+IGENCj4gNTI4
LjE5IE1IeiBwaXhlbCBjbG9jaywgaHRvdGFsIDQwMTYgYW5kIHZ0b3RhbCAyMTkyLCBoYXMgYSAz
MiBsaW5lDQo+IHZlcnRpY2FsIGJsYW5rIG9mIGFib3V0IDI0MyB1cy4gaW50ZWxfcHNyX2VudHJ5
X3NldHVwX2ZyYW1lcygpDQo+IHRoZXJlZm9yZSByZWplY3RzIFBTUiBvbiB0aGlzIGRpc3BsYXkg
dmVyc2lvbiAxMyAoQURMLVApIHBsYXRmb3JtOg0KPiANCj4gwqAgUFNSIGNvbmRpdGlvbiBmYWls
ZWQ6IFBTUiBzZXR1cCB0aW1lICgzMzAgdXMpIHRvbyBsb25nDQo+IA0KPiBzbyB0aGUgcGFuZWwg
bmV2ZXIgZ2V0cyBQU1IsIERDNS9EQzYgYXJlIG5ldmVyIGVudGVyZWQgYW5kIHRoZQ0KPiBwYWNr
YWdlDQo+IGRvZXMgbm90IGdvIGJlbG93IFBDMyB3aXRoIHRoZSBwYW5lbCBvbi4NCj4gDQo+IEZv
cmNpbmcgdGhlIGNoZWNrIHRvIHBhc3MgKGEgMjIwIHVzIHNldHVwIHRpbWUsIHdoaWNoIGZpdHMg
dGhlDQo+IHZibGFuaykNCg0KSSBkb24ndCBzZWUgMjIwIHVzIHNldHVwIHRpbWUgYW55d2hlcmUg
aW4gdGhlIHBhdGNoPyBJIGp1c3Qgc2VlDQppbnRlbF9wc3JfZW50cnlfc2V0dXBfZnJhbWVzIHJl
dHVybmluZyAwIHdoZW4gcXVpcmsgaXMgYXBwbGllZC4NCg0KPiBsZXRzIFBTUjEgZW5hYmxlLiBU
aGUgc2luayBlbnRlcnMgc2VsZiByZWZyZXNoIG9uIGEgc3RhdGljIHNjcmVlbiwgbm8NCj4gUFNS
IGF1eCBvciBzaW5rIGVycm9ycyB3ZXJlIHNlZW4sIGFuZCBpZGxlIHBhY2thZ2UgQy1zdGF0ZSBy
ZXNpZGVuY3kNCj4gbW92ZXMgZnJvbSBQQzIvUEMzIHRvIFBDNiBhbmQgUEM4Lg0KPiANCj4gSW50
ZWwncyBXaW5kb3dzIGRyaXZlciBhbHNvIG92ZXJyaWRlcyB0aGUgUFNSMSBzZXR1cCB0aW1lIGZv
ciB0aGlzDQo+IHBhbmVsLiBJdHMgcmVnaXN0cnkga2V5IG9uIHRoaXMgbWFjaGluZSAoZHJpdmVy
IDMyLjAuMTAxLjY4ODEsIElORg0KPiBzZWN0aW9uIGlBRExQRF93MTFfRFMsIG1hdGNoZWQgb24N
Cj4gUENJXFZFTl84MDg2JkRFVl80NkE2JlNVQlNZU18wQjE5MTAyOCkNCj4gY29udGFpbnMNCj4g
DQo+IMKgICJQc3IxU2V0dXBUaW1lXzRDODM0RDQxMDAwMDAwMDAwMDAwIj1kd29yZDowMDAwMDAw
Mg0KDQpUaGF0IHZhbHVlIG1lYW5zIDIyMHVzLg0KDQo+IA0KPiB3aGVyZSA0QzgzNEQ0MSBpcyB0
aGUgcGFuZWwncyBFRElEIG1hbnVmYWN0dXJlciBhbmQgcHJvZHVjdCBJRCAoU0RDDQo+IDB4NDE0
ZCkuIFRoZSBvdGhlciBwYW5lbCBjaG9pY2UgZm9yIHRoZSBYUFMgMTUgOTUyMCAoU0hQIDB4MTUx
NikgZGlkDQo+IG5vdCBoYXZlIHRoaXMgZW50cnkuDQo+IA0KPiBCZWZvcmUgZGlzcGxheSB2ZXJz
aW9uIDIwIHRoZSBzZXR1cCB0aW1lIGlzIG9ubHkgY29tcGFyZWQgd2l0aCB0aGUNCj4gdmJsYW5r
IGxlbmd0aCBhbmQgaXMgbm90IHByb2dyYW1tZWQgaW50byB0aGUgaGFyZHdhcmUsIHNvIGFkZCBh
IERQQ0QNCj4gcXVpcmsgZm9yIHRoaXMgbWFjaGluZSBhbmQgcGFuZWwgdGhhdCBza2lwcyB0aGUg
Y2hlY2suDQoNCkkgZG9uJ3Qgc2VlIGRpc3BsYXkgdmVyc2lvbiBiZWluZyByZWxhdGVkIGF0IGFs
bC4gUGFuZWwgaXMganVzdA0KaW5mb3JtaW5nIHdyb25nIFBTUiBzZXR1cCB0aW1lIGluIFBBTkVM
IFNFTEYgUkVGUkVTSCBDQVBBQklMSVRJRVMgZHBjZA0Kb2Zmc2V0Lg0KDQo+IA0KPiBDbG9zZXM6
IGh0dHBzOi8vZ2l0bGFiLmZyZWVkZXNrdG9wLm9yZy9kcm0vaTkxNS9rZXJuZWwvLS9pc3N1ZXMv
MTc5NDMNCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gU2lnbmVkLW9mZi1ieTogQW5p
IEFnZ2Fyd2FsIDxhbnRpYW5pMTAwQGdtYWlsLmNvbT4NCj4gLS0tDQo+IEkndmUgYmVlbiBydW5u
aW5nIHYxIGJhY2twb3J0ZWQgdG8gNi4xOC42NCBhcyBteSBkYWlseSBrZXJuZWwgc2luY2UNCj4g
Tm92IDI0IChhYm91dCBmb3VyIHdlZWtzKSB3aXRoIG5vIFBTUiBlcnJvcnMgb3IgZGlzcGxheSBw
cm9ibGVtcy4gdjINCj4gb25seSBtb3ZlcyB0aGUgZGlzcGxheSB2ZXJzaW9uIGNoZWNrIGFuZCBh
ZGRzIGNvbW1lbnRzOyBidWlsZC10ZXN0ZWQNCj4gd2l0aCBXPTEgb24gZHJtLWludGVsLW5leHQu
DQo+IC0tLQ0KPiBDaGFuZ2VzIGluIHYyOg0KPiAtIEtlZXAgb25seSB0aGUgcXVpcmsgY2hlY2sg
aW4gaW50ZWxfcHNyLmM7IG1vdmUgdGhlIGRpc3BsYXkgdmVyc2lvbg0KPiDCoCBjaGVjayBhbmQg
aXRzIGNvbW1lbnQgaW50byBxdWlya19pZ25vcmVfcHNyX3NldHVwX3RpbWUoKSAoSmFuaSkNCj4g
LSBOb3RlIGluIHRoZSBjb21taXQgbWVzc2FnZSBhbmQgYSBjb2RlIGNvbW1lbnQgdGhhdCBJbnRl
bCdzIFdpbmRvd3MNCj4gwqAgZHJpdmVyIGFsc28gb3ZlcnJpZGVzIHRoZSBQU1IxIHNldHVwIHRp
bWUgZm9yIHRoaXMgcGFuZWwgKEpvdW5pKQ0KPiAtIFJlYmFzZSBvbiBkcm0taW50ZWwtbmV4dA0K
PiAtIExpbmsgdG8gdjE6DQo+IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8yMDI2MTEyNy14cHM5
NTIwLXBzci1zZXR1cC10aW1lLXYxLTEtNjkyYzE3ODU5MzAxQGdtYWlsLmNvbQ0KPiAtLS0NCj4g
wqBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jwqDCoMKgIHzCoCAzICsr
Kw0KPiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmMgfCAyNw0K
PiArKysrKysrKysrKysrKysrKysrKysrKysrKysNCj4gwqBkcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX3F1aXJrcy5oIHzCoCAxICsNCj4gwqAzIGZpbGVzIGNoYW5nZWQsIDMxIGlu
c2VydGlvbnMoKykNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNw
bGF5L2ludGVsX3Bzci5jDQo+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9w
c3IuYw0KPiBpbmRleCA2YzY4ZDYzYTIuLmU1MGI5NWE1YyAxMDA2NDQNCj4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+IEBAIC0xMzQ3LDYgKzEzNDcsOSBAQCBzdGF0
aWMgaW50IGludGVsX3Bzcl9lbnRyeV9zZXR1cF9mcmFtZXMoc3RydWN0DQo+IGludGVsX2RwICpp
bnRlbF9kcCwNCj4gwqAJCXJldHVybiAtRVRJTUU7DQo+IMKgCX0NCj4gwqANCj4gKwlpZiAoaW50
ZWxfaGFzX2RwY2RfcXVpcmsoaW50ZWxfZHAsDQo+IFFVSVJLX0lHTk9SRV9QU1JfU0VUVVBfVElN
RSkpDQo+ICsJCXJldHVybiAwOw0KPiArDQoNCkhvdyBhYm91dCBkb2luZyBzYW1lIHRoaW5nIGFz
IGluIFdpbmRvd3MuIEkuZS4gcXVpcmsgcHNyIHNldHVwIHRpbWUgdG8NCjIyMCB1czoNCg0KaWYg
KGludGVsX2hhc19kcGNkX3F1aXJrKGludGVsX2RwLCBRVUlSS19JR05PUkVfUFNSX1NFVFVQX1RJ
TUUpKQ0KCXBzcl9zZXR1cF90aW1lID0gMjIwIHVzOw0KDQpJcyB0aGF0IHNvbHZpbmcgeW91ciBw
cm9ibGVtPw0KDQo+IMKgCWlmIChpbnRlbF91c2Vjc190b19zY2FubGluZXMoYWRqdXN0ZWRfbW9k
ZSwgcHNyX3NldHVwX3RpbWUpDQo+ID4NCj4gwqAJwqDCoMKgIGFkanVzdGVkX21vZGUtPmNydGNf
dnRvdGFsIC0gYWRqdXN0ZWRfbW9kZS0NCj4gPmNydGNfdmRpc3BsYXkgLSAxKSB7DQo+IMKgCQlp
ZiAoRElTUExBWV9WRVIoZGlzcGxheSkgPj0gMjApIHsNCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0v
aTkxNS9kaXNwbGF5L2ludGVsX3F1aXJrcy5jDQo+IGluZGV4IGVjM2E3OWM4Ny4uYWIwMmFhMmZj
IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3F1aXJr
cy5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmMN
Cj4gQEAgLTk0LDYgKzk0LDIyIEBAIHN0YXRpYyB2b2lkIHF1aXJrX2Rpc2FibGVfZWRwX3BhbmVs
X3JlcGxheShzdHJ1Y3QNCj4gaW50ZWxfZHAgKmludGVsX2RwKQ0KPiDCoAlkcm1faW5mbyhkaXNw
bGF5LT5kcm0sICJBcHBseWluZyBkaXNhYmxlIFBhbmVsIFJlcGxheQ0KPiBxdWlya1xuIik7DQo+
IMKgfQ0KPiDCoA0KPiArc3RhdGljIHZvaWQgcXVpcmtfaWdub3JlX3Bzcl9zZXR1cF90aW1lKHN0
cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHApDQo+ICt7DQo+ICsJc3RydWN0IGludGVsX2Rpc3BsYXkg
KmRpc3BsYXkgPSB0b19pbnRlbF9kaXNwbGF5KGludGVsX2RwKTsNCj4gKw0KPiArCS8qDQo+ICsJ
ICogQmVmb3JlIGRpc3BsYXkgdmVyc2lvbiAyMCB0aGUgc2V0dXAgdGltZSBpcyBvbmx5IGNoZWNr
ZWQNCj4gYWdhaW5zdA0KPiArCSAqIHRoZSB2YmxhbmsgbGVuZ3RoLCBub3QgcHJvZ3JhbW1lZCwg
c28gdGhlIGNoZWNrIGNhbiBiZQ0KPiBza2lwcGVkDQo+ICsJICogZm9yIHBhbmVscyB0aGF0IHJl
cG9ydCBhIHNldHVwIHRpbWUgdGhleSBkb24ndCBuZWVkLg0KPiArCSAqLw0KPiArCWlmIChESVNQ
TEFZX1ZFUihkaXNwbGF5KSA+PSAyMCkNCj4gKwkJcmV0dXJuOw0KDQpJIGRvbid0IHJlYWxseSBz
ZWUgbmVlZCBmb3IgZGlzcGxheSB2ZXJzaW9uIGNoZWNrIGF0IGFsbC4gVGhpcyBxdWlyayBpcw0K
bm90IHN1cHBvc2VkIHRvIGJlIHNldCBvbiBvbiBkZXZpY2UgdGhhdCBkb2Vzbid0IG5lZWQgaXQu
IEFueXdheXMgaXQgaXMNCm5vdCByZWxhdGVkIHRvIGRpc3BsYXkgdmVyc2lvbiBhdCBhbGwgYXMg
bWVudGlvbmVkIGFib3ZlLg0KDQpCUiwNCkpvdW5pIEjDtmdhbmRlcg0KDQoNCj4gKw0KPiArCWlu
dGVsX3NldF9kcGNkX3F1aXJrKGludGVsX2RwLCBRVUlSS19JR05PUkVfUFNSX1NFVFVQX1RJTUUp
Ow0KPiArCWRybV9pbmZvKGRpc3BsYXktPmRybSwgIkFwcGx5aW5nIGlnbm9yZSBQU1Igc2V0dXAg
dGltZQ0KPiBxdWlya1xuIik7DQo+ICt9DQo+ICsNCj4gwqBzdGF0aWMgdm9pZCBxdWlya19kaXNh
YmxlX3BzcjIoc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXkpDQo+IMKgew0KPiDCoAlpbnRl
bF9zZXRfcXVpcmsoZGlzcGxheSwgUVVJUktfRElTQUJMRV9QU1IyKTsNCj4gQEAgLTMwMyw2ICsz
MTksMTcgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBpbnRlbF9kcGNkX3F1aXJrDQo+IGludGVsX2Rw
Y2RfcXVpcmtzW10gPSB7DQo+IMKgCQkuc2lua19vdWkgPSBTSU5LX09VSSgweDAwLCAweDIyLCAw
eGI5KSwNCj4gwqAJCS5ob29rID0gcXVpcmtfZGlzYWJsZV9lZHBfcGFuZWxfcmVwbGF5LA0KPiDC
oAl9LA0KPiArCS8qDQo+ICsJICogRGVsbCBYUFMgMTUgOTUyMCB3aXRoIHRoZSAzLjVLIE9MRUQg
cGFuZWwuIEludGVsJ3MNCj4gV2luZG93cyBkcml2ZXINCj4gKwkgKiBhbHNvIG92ZXJyaWRlcyB0
aGUgUFNSMSBzZXR1cCB0aW1lIGZvciB0aGlzIHBhbmVsLg0KPiArCSAqLw0KPiArCXsNCj4gKwkJ
LmRldmljZSA9IDB4NDZhNiwNCj4gKwkJLnN1YnN5c3RlbV92ZW5kb3IgPSAweDEwMjgsDQo+ICsJ
CS5zdWJzeXN0ZW1fZGV2aWNlID0gMHgwYjE5LA0KPiArCQkuc2lua19vdWkgPSBTSU5LX09VSSgw
eGJhLCAweDQxLCAweDU5KSwNCj4gKwkJLmhvb2sgPSBxdWlya19pZ25vcmVfcHNyX3NldHVwX3Rp
bWUsDQo+ICsJfSwNCj4gwqAJLyogRGVsbCBYUFMgMTYgREExNjI2MCAqLw0KPiDCoAl7DQo+IMKg
CQkuZGV2aWNlID0gREVWSUNFX0lEX0FOWSwNCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmgNCj4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX3F1aXJrcy5oDQo+IGluZGV4IGM2NGQwZmMzOS4uMWQwNWZkNDM5IDEwMDY0
NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3F1aXJrcy5oDQo+
ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmgNCj4gQEAg
LTI1LDYgKzI1LDcgQEAgZW51bSBpbnRlbF9xdWlya19pZCB7DQo+IMKgCVFVSVJLX0RJU0FCTEVf
UFNSMiwNCj4gwqAJUVVJUktfRU5BQkxFX0RQQ0RfQkFDS0xJR0hULA0KPiDCoAlRVUlSS19BTExP
V19FRFBfSk9JTkVSLA0KPiArCVFVSVJLX0lHTk9SRV9QU1JfU0VUVVBfVElNRSwNCj4gwqB9Ow0K
PiDCoA0KPiDCoHZvaWQgaW50ZWxfaW5pdF9xdWlya3Moc3RydWN0IGludGVsX2Rpc3BsYXkgKmRp
c3BsYXkpOw0KPiANCj4gLS0tDQo+IGJhc2UtY29tbWl0OiBjYzUyM2IwYjlhNTBhMjljZGVmYjIz
YjUxYTUzODUwZGY0ZGVmNGU5DQo+IGNoYW5nZS1pZDogMjAyNjExMjQteHBzOTUyMC1wc3Itc2V0
dXAtdGltZS1jMjRkMzUxMmNmMmINCj4gDQo+IEJlc3QgcmVnYXJkcywNCj4gLS3CoCANCj4gQW5p
IEFnZ2Fyd2FsIDxhbnRpYW5pMTAwQGdtYWlsLmNvbT4NCj4gDQo=
