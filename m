Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796339332;
	b=K6oLEid7znjoWtWQ4VdhVVbUUkPS060GbBEBVb56U1NBx2M4JswL8OJgF9fa8s1G4rpV
	 f+AIdd7cKb2QMbwr2JQutBZefAdvHoI+qOL7nIohxEUZTl5tWCGcymJbzfywEmzdBco1h
	 jL1qScBMMq0dKUgX1HE1is5MGENwyvUtPnfwjatAPnuEawF2je8TYaHux3tFr0BWcwIBd
	 84C47eSbPbuANwc0Zj8/5pMUFnH2h8g4voyECnm3QwTzhnG948I3BbbrR3vKwAvGxu/i6
	 ZxUHatswTK6Ohg8MrSUvvkx7FBuGzDhqnumP7ouBAQmzCdIbeJycVow9v2ai04eeQSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339332;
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
	bh=XkxwnA07BOr0dHYV5oMi8xGsuBkxQqH9gBkhB/XnWPc=;
	b=Z0vMjfTi2WrR0Zf/4IsMQV+xlcIywhWNO0k+6z6t8RY9bozgn1GxaBAw3cHTObJg4VZs
	 qFySB5d8t/1bXbpEfC9fPisvr6qURlGJRMymqS0XfTA8uw4o5Fwnqf0N/qh2zdLii2fuY
	 TtG+dABmF5BAc+PhOUCREMh2y4IbJJKsbbdrp+TJJYb0QqpDZ2iFCKxds4DAWZ935MMLR
	 QhOANd54OOpVv0xzcAclpah+1/dhRwnZY93ItbvSGFqy6s8gblrJy/haggAfSNHzEg8mi
	 AvSeAUGTtqk6hPDB5pI5b7fZM+uGja7FX/OAuGoIc5Pe0hxehBgDWsei2s825doD1Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h1Eb2h3T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53B3606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 23:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h1Eb2h3T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796339332; x=1827875332;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=XkxwnA07BOr0dHYV5oMi8xGsuBkxQqH9gBkhB/XnWPc=;
  b=h1Eb2h3TSSpsmEPCfFlpaNwVZmp22LCwBdG+QpaaRnANul36IQLMGakE
   u3y0Fdkq0m507m65lz38HhOnjsD2lfKr6EXS0EaWmwCQ4dzcPnxwtWSXl
   CF1vgO/V0xYJu5khekPOtBN9UWbfatYkBw3rARyg0U2N6VsoRP3C1qbZW
   1Bs2AIm4iwnWzyZgQU24eGvxM5n7YOpetcLhtvkUbqO726RPeF77xYv/t
   7nMb+mImZNeZ1cVBR4A/x59WyTFSI4AXJCVSDk7/yx9fbrxCqQL+082Mf
   ULVMuMXUw4/sS1ukC2s1oo1y1PBc4oaDqsEeuwy/SU1U98nKo6suSo1Ai
   g==;
X-CSE-ConnectionGUID: 3r70rvGdR0i6wajIj1jZDA==
X-CSE-MsgGUID: rjAuh3W/RNCgQHw/4w5Scw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5419022"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5419022"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:08:39 -0800
X-CSE-ConnectionGUID: XRg29JCuRNGxA0lagIMzQw==
X-CSE-MsgGUID: xbklHJedTZ+VWonon9HMzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14304870"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:08:38 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:08:37 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:08:37 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.62)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:08:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PwYynZe+3rA/h6kz/PNKOKkZYpXEHbp0QE6hszVQjhMhXCETeU6j0yGmBUZf+WfZdnfaq/Zz9IXHkjtCfNWVqzpqTzK2/mD9P5wBMJVV7NXsSZrhMNeGg5iRE8AKSRo3gVifeOApuY/Zdk1LNOpUb28DFQi1fWgu8uTsG+11GR8c2AZnzRYNXEEnKIJqujSTBv9lhf0xIhrXrS5qTmG2TEQZ4UO0v6uy7KP+3kEZrlhlaEKghEftF89fjdtTRJ/FVP4ZXNwCDwVJiSTbD/+sgJmMZ4OB0WrChUFVkHbndMhDBKgiYp3QLjCvJG0jpfdK0aHyAYBtBplmKusZzjh+rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XkxwnA07BOr0dHYV5oMi8xGsuBkxQqH9gBkhB/XnWPc=;
 b=pqdWK17G1lqLxGG7E2ZEw0B++YwrfZxqf6o/yz6XWW9CdxQQqhjdRFfOT2i+z19O8zGgMnC28Lq2DOuIYdIxSe0WK9PxnkLFAtZSuhsKL/wA/WzAOQYiMUOxY2dBsI5OqFlNwyRU6kgfkXo5owxOE86lRPyAzQQAhmKBSf8KtEoOwYDwNo8Th9ZZ+R1ZccvnKqgthgpdd6eubIqHeI3WatbvwzquuxAYaoCa35OoukJR8sdhw+SzUBQkzfDtYXVDD77/UfPw7ZNJKG2XwmjU4RoMkd2gzabJxip434PQ7GDGOMzi82uEuV8dmzCABwdzgZAvHHiVn35R1Vymkh0+aA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DSVPR11MB9696.namprd11.prod.outlook.com
 (2603:10b6:8:352::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:08:29 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 23:08:29 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "nik.borisov@suse.com" <nik.borisov@suse.com>, "x86@kernel.org"
	<x86@kernel.org>
CC: "kees@kernel.org" <kees@kernel.org>, "mingo@kernel.org"
	<mingo@kernel.org>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>,
	"suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, "naveen@kernel.org"
	<naveen@kernel.org>, "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
	"arnd@arndb.de" <arnd@arndb.de>, "mpe@ellerman.id.au" <mpe@ellerman.id.au>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Thread-Topic: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Thread-Index: AQHdg07rMHf1M4I+n0urRnOpz6rz0rdL78sA
Date: Thu, 3 Dec 2026 23:08:29 +0000
Message-ID: <72e1cc61ffc87dbae62a56681803af0b6c1ccc4a.camel@intel.com>
References: <20261130120003.136771-1-nik.borisov@suse.com>
In-Reply-To: <20261130120003.136771-1-nik.borisov@suse.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DSVPR11MB9696:EE_
x-ms-office365-filtering-correlation-id: e88bbe09-f01e-4248-ccf8-08df519257ff
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|11063799006|3023799007;
x-microsoft-antispam-message-info: 9Ectww98esTn57G7WjQiGFN5eVwXFYBKZ9hbD/8c4v6qV9DIz9O4uFYa2h0QPPYk7oYuywMgWRZV9HtQkbGa4wnD0+TQ3CIRcfouXWxSwSNr4Rkt2TJ6OVdifUxIxsRpw3lcEMhCQx8otaqFX61FvKUop91PMKN6Ys4YkqxFvTG3Z1S1Bm+jnMzWXGrhxkQLTfiZknCQ3GxVTAUiWhgn6E/SDceQvgeyW5yT8Z8JIlkLwAbAZFwbtBB+8/+kDjh/k7WbcoaBiOTzEPJaIALNQ0xDeuAJd0Gmy7FQPY9U7A7YOWsExS8LAWkLstifIVFgYRkZuO9EyOXC/7sFAPJIv8emwBdXC8ZVkkkPJLeJ1I0DIY0BhuWPhkZmcW1jRAdd59uBHahYA5sRlA21ObtcVVHPuyn+KhY1GXsWWp0s//iMOZxXG5S9Rt5lxIcDuDyBiKVQhbRdtpIuZvE5bxPA+aUI2tOpLrxP+nTBOAyyaOccRa+4Qrz7NWWb8dd6b/AEwMFUcjTM6EK6rEaNLCa2HalIkf+xjtE6g/P7FeRUlSjFK7p6Rjyl2gm0sR4mHmyv6IaYWbhwRvpvCo/xWEbsOZEhhZtF2i9UR9qoSKUlKeADTNm1Acuw8gNe3WnTC7VGptSY84bBU7VxVONkKBg4F/mSD17awDDRkOxE5lKhBEdS6RAPopa73klhYVHXwi16
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NXc3OVFsL3FIM01tOTYzUlB1L1V4UGhTVHNRd00vckFLTnNncnlmNExVV2JU?=
 =?utf-8?B?VCtMR0x4OHFWUzdnL1JVYUFCWHJwKzRvbEQvWWtxTXplOXNiZ2JHS1RPck9O?=
 =?utf-8?B?eVNCSWQ3dWw2Q2d6M0FvYjY5OGVwKzBBQWgyTnZFa3NEaXVBRHJGMmpZZHpa?=
 =?utf-8?B?dmxmME5xNDJOcG5DNmdEOHhQYWRTcUF5WUxBY2ZWL3FCYk9xKy8zRHN1dFkw?=
 =?utf-8?B?QmxzcGcxR1BIdGF6UDlCM2ZURElzaUpZZWJrYk9BVjZENmtsUExVSGh2VXMv?=
 =?utf-8?B?ZElhYUR2NWJQdEkwQTliNEhXcWRmR3ZodVJNSTRuZEx6YmczL1A2cHV2Y1dK?=
 =?utf-8?B?a2hpQUlGRjBYMTVrYmdId2NFRHczYjl4cUlkWWVSZmtEQWludGE4UlIzOENH?=
 =?utf-8?B?NWFVMVY2ejk5STQwL29zN2VOZUh0VWFRU0k3RnNPT1dxVEgzZXJZT0ZMV21H?=
 =?utf-8?B?ZUlqN0RrYVkwYmVZMGlPNHNaUVR4ZFNOb2pvbk9NSUkxM2NkNHhSM0hidEtK?=
 =?utf-8?B?Z01vS0tCN3VKVE96T0hmS0NiQkRhSVhiRG1uOWxTTjZuZHo2WVJEMXI1TTN5?=
 =?utf-8?B?SWZWNTdOSHpJMGlYd2FQM3NiNGRCdWNCUGdLSUczNVN0aGFyc3RrditPUEZy?=
 =?utf-8?B?eGcxa3FzcUsyQmFDVWdoditFOHhmQWlLYkVyOHA3YWVCN0VablIwaXZ6T2Rq?=
 =?utf-8?B?UVhSNDc3OFNzSGhHVFk4dFJqL0l0djhmMFU2cU9YTW50cHFDRit1cUsraC9j?=
 =?utf-8?B?Yk8zWmRzeklKakFTWEs3elU0Sy8xUFR6cW1EM3VTRHV6MU1qUy9iM2FRQ0k3?=
 =?utf-8?B?RWtOQVIrckFyaU9nOVlkMlBHcXJPVDg3STRxb0hjWVBCZ3RiS1pSbTE0d1N4?=
 =?utf-8?B?a2VqVzlvTnhSN1FmaEF5cEpVQVhNSi9lR1lBWmVhUlNQVVBpVHQwRU4xYVpS?=
 =?utf-8?B?dWJacHIzOTJQQ3NhSGcyU2ZOVU9kMlo2VGpqaWpkRldrN2FXK3h3Vys4S000?=
 =?utf-8?B?aWN5NXlhU2IzckdsUityRVkzU2hWU0NlOU9EZTZub3IvSUVydTJGM25mQlgw?=
 =?utf-8?B?ZlhBdENjaXlpbXY2OElhK2RDUzlZWG5mN3RRNDNHUFZqbm04ZUplbzE4NDBG?=
 =?utf-8?B?Z1VMeTFiK2xydnc1cHpiY0hGclljU2I5MTJSeFdGcUd1L1dkbXdRQStDdGZK?=
 =?utf-8?B?bFhweGZqczFJQVM3OTdnM01QSDQvQWltNk1QSklySHFLcjM1OEZZdzdUZVBJ?=
 =?utf-8?B?dnZva3pGU0ZUVFZKVTBDdXVsanpBMlZYb3VIeXlLZTEzZ2tleGd1NzlVd1h5?=
 =?utf-8?B?azdQMUJycjRZMmE3bmkrRGVKWVdxUmFlSE5icHQxS2F5NGVHNVREMlpISWRz?=
 =?utf-8?B?UWZYWkJlWitzMFVGcmhLYytUNm5jbHNYZWFtMUNVQm5RdmxnTUVXT0tBRWxQ?=
 =?utf-8?B?K1RmWFptbTdMYnBIbXc2ejhvV1djTjB4UGhPYnNBVDZueHNVM1ZVMUNPVVJy?=
 =?utf-8?B?LzBpRkFzWEJTeE5zaFZVeHZZaDgvdmhmSlpBNHhYa3gxelFCMTlxSGlITTFC?=
 =?utf-8?B?SnFjbE9MU00yWUs0cFF4UGh0cGhRQzI3SXhRWVVOdzZuSWs0UXloR0RCeFJJ?=
 =?utf-8?B?cHZTY3Z6NFFKYndzRkcxN0pDWUxEL3NmNTBmckJ0U0xWVlFZRXJnL1d4bC9p?=
 =?utf-8?B?cnhuOXNuejhPQkdpNVdxdEZXNHJpVEhHSk1HRHI4enUyWjdGMTk2TEd1SnA2?=
 =?utf-8?B?RWgrS0xkVUVqbTRLcGRUenF3VzJQSXNIRkhSVWh6NGpPc0k4dVR2czdMdFJH?=
 =?utf-8?B?Smh1T3Vnc3VwNE5PTDRmYk1qdVhWQk80cTdZWkd3amdtU3Q5WENtTXh6RkNJ?=
 =?utf-8?B?VWlIZmNEZVpiZGprNlNFaHJtV2lCNkpvbGtBV3ZmRlJjUUlkbFgwekp6SWVw?=
 =?utf-8?B?ejJmVFdPSlArL2huMjVxSUNKMEZlWTV2WHhJK2c1K3JRSXExTDVla0tnOWRM?=
 =?utf-8?B?YXAxdWpjdXpPLy9xVWpzdHI1R1cyT3dsaXBSQ2R6VTRPYk0wWkNBc1ZWMHFJ?=
 =?utf-8?B?TzNoOVZoZXpxalNoNGpGaXVTc09pV1J6dzk4ZXVtZkNRei9OUnZIeEEvREJO?=
 =?utf-8?B?T0pBZUpOU0JqNlphbnBrZTR6YTNndmFhVEhSSmpJMnp3YWZhTEtwTjJDS0xm?=
 =?utf-8?B?RHkxWHF4MC9JR0hVak93THpEamtEbUk3WGxkUU0yN3lMbmhXcjRLNWp4QUlF?=
 =?utf-8?B?RS9oUjlGSmhLWldENDlVTmE3bGU5Uk1XVGd2UlQ1LzhNeHRBQU8zbmV1WEx6?=
 =?utf-8?B?QzVMVkh4OEtyY092aUFTaW1SUEE1Unl2blZuVWtMY2JJbVJJdW9nUDFPTk5P?=
 =?utf-8?Q?vNz1oROLIED1KsUc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <60F5D70B2777A04EBD8DE88885AF5785@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: cXuSYyPP6aqUKyFSdxRc4tRZx1i0HGl3a4dEfEkSQCd2uqkxuto1bbLJWdbLKhw2Ug5I/c0EgQNwLavoJfTmb82yKRVK+Oul+CK1W5bfoqPxuvDidvFW3xG2qJrAK8n1/vq71UXo3uSMZxtUr++wsmQzNgIrYp0durWd4XF68KJFWv2f7uxjPMk73f+dFH+dkM/dEEbQv6tEh+fgHuY1/exxXCKbW2hKzZ1Kg7wCZsID0hGJ3mXxjKRuTyEUX8mliTO0SjQlrLAj2FEK7qKwKQ97Oa4Qq+BFr3Tsv+cj+7LGbM9JV89uiCG6EOrPWRmdFpASMgm2UtJJ7EuFvm7iYw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e88bbe09-f01e-4248-ccf8-08df519257ff
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 23:08:29.3088
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: q22RnENzZ0luJA8DOR0eGpxqQjH2Z1ENNI2Op08jneiiBZ4uLaIeZcGvYPkTHQuV48Wi2T7wOcA+yTED8s7jffajOk6xqjT4Xst56ZiQerU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR11MB9696
X-OriginatorOrg: intel.com

T24gTW9uLCAyMDI2LTExLTMwIGF0IDE0OjAwICswMjAwLCBOaWtvbGF5IEJvcmlzb3Ygd3JvdGU6
DQo+IEZyb206IERhbiBXaWxsaWFtcyA8ZGFuLmoud2lsbGlhbXNAaW50ZWwuY29tPg0KPiANCj4g
Tmlrb2xheSByZXBvcnRzIHRoYXQgYWNjZXNzaW5nIEJJT1MgZGF0YSAoZmlyc3QgMU1CIG9mIHRo
ZSBwaHlzaWNhbA0KPiBhZGRyZXNzIHNwYWNlKSB2aWEgL2Rldi9tZW0gcmVzdWx0cyBpbiBhICJj
cmFzaCIgLyB0ZXJtaW5hdGVkIFZNDQo+ICh1bmhhbmRsZWQgU0VQVCB2aW9sYXRpb24pLiBTZWUg
cmVwb3J0IFsxXSBmb3IgZGV0YWlscy4NCj4gDQo+IFRoZSBjYXVzZSBpcyBpb3JlbWFwKCkgKHZp
YSB4bGF0ZV9kZXZfbWVtX3B0cigpKSBlc3RhYmxpc2hlcyBhbg0KPiB1bmVuY3J5cHRlZCBtYXBw
aW5nIHdoZXJlIHRoZSBrZXJuZWwgaGFkIGVzdGFibGlzaGVkIGFuIGVuY3J5cHRlZA0KPiBtYXBw
aW5nIHByZXZpb3VzbHkuIFRoZSBDUFUgZW5mb3JjZXMgbWFwcGluZyBjb25zaXN0ZW5jeSB3aXRo
IGEgZmF1bHQNCj4gdXBvbiBkZXRlY3RpbmcgYSBtaXNtYXRjaC4gQSBzaW1pbGFyIHNpdHVhdGlv
biBhcmlzZXMgd2l0aCBkZXZtZW0gYWNjZXNzDQo+IHRvICJ1bmFjY2VwdGVkIiBjb25maWRlbnRp
YWwgbWVtb3J5LiBJbiBzdW1tYXJ5LCBpdCBpcyBmcmF1Z2h0IHRvIGFsbG93DQo+IHVuY29vcmRp
bmF0ZWQgdXNlcnNwYWNlIG1hcHBpbmcgb2YgY29uZmlkZW50aWFsIG1lbW9yeS4NCj4gDQo+IFdo
aWxlIHRoZXJlIGlzIGFuIGV4aXN0aW5nIG1pdGlnYXRpb24gdG8gc2ltdWxhdGUgYW5kIHJlZGly
ZWN0IGFjY2VzcyB0bw0KPiB0aGUgQklPUyBkYXRhIGFyZWEgd2l0aCBTVFJJQ1RfREVWTUVNPXks
IGl0IGlzIGluc3VmZmljaWVudC4NCj4gU3BlY2lmaWNhbGx5LCBTVFJJQ1RfREVWTUVNPXkgdHJh
cHMgcmVhZCgyKSBhY2Nlc3MgdG8gdGhlIEJJT1MgZGF0YQ0KPiBhcmVhLCBhbmQgcmV0dXJucyBh
IHplcm9lZCBidWZmZXIuICBIb3dldmVyLCBpdCB0dXJucyBvdXQgdGhlIGtlcm5lbA0KPiBmYWls
cyB0byBlbmZvcmNlIHRoZSBzYW1lIHZpYSBtbWFwKDIpLCBhbmQgYSBkaXJlY3QgbWFwcGluZyBp
cw0KPiBlc3RhYmxpc2hlZC4gVGhpcyBpcyBhIGhvbGUsIGFuZCB1bmZvcnR1bmF0ZWx5IHVzZXJz
cGFjZSBoYXMgbGVhcm5lZCB0bw0KPiBleHBsb2l0IGl0IFsyXS4NCj4gDQo+IFRoaXMgbWVhbnMg
dGhlIGtlcm5lbCBlaXRoZXIgbmVlZHM6IGEgbWVjaGFuaXNtIHRvIGVuc3VyZSBjb25zaXN0ZW50
DQo+IHBsdXMgYWNjZXB0ZWQgImVuY3J5cHRlZCIgbWFwcGluZ3Mgb2YgdGhpcyAvZGV2L21lbSBt
bWFwKCkgaG9sZSwgY2xvc2UNCj4gdGhlIGhvbGUgYnkgbWFwcGluZyB0aGUgemVybyBwYWdlIGlu
IHRoZSBtbWFwKDIpIHBhdGgsIGJsb2NrIG9ubHkgQklPUw0KPiBkYXRhIGFjY2VzcyBhbmQgbGV0
IHR5cGljYWwgU1RSSUNUX0RFVk1FTSBwcm90ZWN0IHRoZSByZXN0LCBvciBkaXNhYmxlDQo+IC9k
ZXYvbWVtIGFsdG9nZXRoZXIuDQo+IA0KPiBUaGUgc2ltcGxlc3Qgb3B0aW9uIGZvciBub3cgaXMg
dG8gcmV2b2tlIG1lbW9yeSBhY2Nlc3MgdmlhIC9kZXYvbWVtIGZvciBjb25maWRlbnRpYWwgZ3Vl
c3RzLg0KDQpMb25nIGxpbmVeDQoNCj4gUmVxdWlyZSBjb25maWRlbnRpYWwgZ3Vlc3QgdXNlcnNw
YWNlIHRvIGpldHRpc29uIGxlZ2FjeSBkZXBlbmRlbmNpZXMgb24NCj4gL2Rldi9tZW0gc2ltaWxh
ciB0byBob3cgb3RoZXIgbGVnYWN5IG1lY2hhbmlzbXMgYXJlIGpldHRpc29uZWQgZm9yDQo+IGNv
bmZpZGVudGlhbCBvcGVyYXRpb24uIFJlY2FsbCB0aGF0IG1vZGVybiBtZXRob2RzIGZvciBCSU9T
IGRhdGENCj4gYWNjZXNzIGFyZSBhdmFpbGFibGUgbGlrZSAvc3lzL2Zpcm13YXJlL2RtaS90YWJs
ZXMuDQoNCkF0IGEgaGlnaCBsZXZlbCB0aGUgaGlzdG9yeSBvZiAvZGV2L21lbSwgaXMgdGhhdCB2
YXJpb3VzIGlzc3VlcyB3ZXJlIGZvdW5kLiBUbw0KcHJldmVudCBicmVha2luZyB1c2Vyc3BhY2Ug
dGhleSB3ZXJlIGZpeGVkIGJlaGluZCBvcHRpb25hbCBLY29uZmlnIG9wdGlvbnMsDQp3aGljaCBi
ZWNhbWUga2luZCBvZiB0aGUgZGVmYXVsdCBjb25maWcgb3ZlciB0aW1lLiBSaWdodD8gTm93IGFu
b3RoZXIgaXNzdWUgd2FzDQpmb3VuZCB3aXRoIHRoZSBCSU9TIHJhbmdlIGFuZCBtbWFwKCkuIFRo
ZSBwcm9wb3NhbCBoZXJlIGlzIHRvIHJlbW92ZSB0aGUNCi9kZXYvbWVtIGFsdG9nZXRoZXIgZm9y
IGNvY28gVk1zLCBpbiBhIHBvdGVudGlhbGx5IGJhY2t3YXJkIGluY29tcGF0aWJsZSB3YXkNCihv
ZmZsaW5lIE5pa29sYXkgc3VnZ2VzdGVkIHRoaXMgaXMgbm90IGxpa2VseS4gSSBjYW4gc2VlIGl0
KS4gQnV0IHRoaXMgbWFrZXMNCmNvY28gc3BlY2lhbCBtYW5kYXRlZCBiZWhhdmlvciwgcmVtb3Zl
cyBwb3NzaWJseSB3b3JraW5nIGNhc2VzLCBhbmQgZG9lc24ndCBmaXgNCnRoZSBpc3N1ZSBmb3Ig
bm9uLWNvY28gVk1zLg0KDQpXaHkgbm90IGZpeCB0aGUgbW1hcCBpc3N1ZSBpbiB0aGUgc2FtZSB3
YXkgYXMgdGhlIG90aGVyIC9kZXYvbWVtIGxvY2tkb3ducz8NCg0KPiANCj4gTm93LCB0aGlzIGJl
Z3MgdGhlIHF1ZXN0aW9uIHdoYXQgdG8gZG8gd2l0aCBQQ0kgc3lzZnMgd2hpY2ggYWxsb3dzDQo+
IHVzZXJzcGFjZSBtYXBwaW5ncyBvZiBjb25maWRlbnRpYWwgTU1JTyB3aXRoIHNpbWlsYXIgbWFw
cGluZyBjb25zaXN0ZW5jeQ0KPiBhbmQgYWNjZXB0YW5jZSBleHBlY3RhdGlvbnM/IEhlcmUsIHRo
ZSBleGlzdGluZyBtaXRpZ2F0aW9uIG9mDQo+IElPX1NUUklDVF9ERVZNRU0gaXMgbGlrZWx5IHN1
ZmZpY2llbnQuIFRoZSBrZXJuZWwgaXMgZXhwZWN0ZWQgdG8gdXNlDQo+IHJlcXVlc3RfbWVtX3Jl
Z2lvbigpIHdoZW4gdG9nZ2xpbmcgdGhlIHN0YXRlIG9mIE1NSU8uIFdpdGgNCj4gSU9fU1RSSUNU
X0RFVk1FTSB0aGF0IGVuZm9yY2VzIGtlcm5lbC1leGNsdXNpdmUgYWNjZXNzIHVudGlsDQo+IHJl
bGVhc2VfbWVtX3JlZ2lvbigpLCBpLmUuIG1hcHBpbmcgY29uZmxpY3RzIGFyZSBwcmV2ZW50ZWQu
IEhvd2V2ZXIsDQo+IHRoaXMgaXMgbGVmdCBvdXQgZm9yIHJlbGV2YW50IHNlcmllcyB3aGVuIHNl
Y3VyZSBNTUlPIHN1cHBvcnQgc3RhcnRzDQo+IGxhbmRpbmcuDQoNCkhtbS4gTWlnaHQgYmUgcmFj
eSB0aG91Z2g/DQoNCj4gDQo+IENjOiB4ODZAa2VybmVsLm9yZw0KPiBDYzogS2VlcyBDb29rIDxr
ZWVzQGtlcm5lbC5vcmc+DQo+IENjOiBJbmdvIE1vbG5hciA8bWluZ29Aa2VybmVsLm9yZz4NCj4g
Q2M6IFZpc2hhbCBBbm5hcHVydmUgPHZhbm5hcHVydmVAZ29vZ2xlLmNvbT4NCj4gQ2M6IEFybmQg
QmVyZ21hbm4gPGFybmRAYXJuZGIuZGU+DQo+IENjOiBHcmVnIEtyb2FoLUhhcnRtYW4gPGdyZWdr
aEBsaW51eGZvdW5kYXRpb24ub3JnPg0KPiBDYzogTWljaGFlbCBFbGxlcm1hbiA8bXBlQGVsbGVy
bWFuLmlkLmF1Pg0KPiBDYzogU3V6dWtpIEsgUG91bG9zZSA8c3V6dWtpLnBvdWxvc2VAYXJtLmNv
bT4NCj4gTGluazogaHR0cHM6Ly9zb3VyY2VzLmRlYmlhbi5vcmcvc3JjL2xpYmRlYmlhbi1pbnN0
YWxsZXIvMC4xMjUvc3JjL3N5c3RlbS9zdWJhcmNoLXg4Ni1saW51eC5jLz9obD0xMTMjTDkzIFsy
XQ0KPiBSZXBvcnRlZC1ieTogTmlrb2xheSBCb3Jpc292IDxuaWsuYm9yaXNvdkBzdXNlLmNvbT4N
Cj4gQ2xvc2VzOiBodHRwOi8vbG9yZS5rZXJuZWwub3JnLzIwMjUwMzE4MTEzNjA0LjI5NzcyNi0x
LW5pay5ib3Jpc292QHN1c2UuY29tIFsxXQ0KPiBGaXhlczogOWFhNmVhNjk4NTJjICgieDg2L3Rk
eDogTWFrZSBwYWdlcyBzaGFyZWQgaW4gaW9yZW1hcCgpIikNCj4gQ2M6IHN0YWJsZUB2Z2VyLmtl
cm5lbC5vcmcNCj4gU2lnbmVkLW9mZi1ieTogRGFuIFdpbGxpYW1zIDxkYW4uai53aWxsaWFtc0Bp
bnRlbC5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IE5pa29sYXkgQm9yaXNvdiA8bmlrLmJvcmlzb3ZA
c3VzZS5jb20+DQo+IC0tLQ0KPiANCj4gQ2hhbmdlcyBpbiBWMzoNCj4gICogT25seSBzZWxlY3Qg
U1RSSUNUX0RFVk1FTSBpZiBERVZNRU0gaXMgYWxzbyBzZWxlY3RlZCAoU2FzaGlrbywgTmF2ZWVu
KQ0KPiAgKiBSZW1vdmUgc3VwZXJmbHVvdXMgY2hlY2sgZm9yIENPTkZJR19TVFJJQ1RfREVWTUVN
LCBkZXZtZW1faXNfYWxsb3dlZCBpcyBvbmx5DQo+ICBjYWxsZWQgd2hlbiBpdCdzIGVuYWJsZWQN
Cj4gICogU2xpZ2h0bHkgbW9kaWZ5IHRoZSBsYXN0IDIgcGFyYWdyYXBocyBvZiB0aGUgY2hhbmdl
bG9nIHRvIHJlZmxlY3QgdGhhdCB0aGlzIG5vDQo+ICBsb25nZXIgZm9sbG93cyB0aGUgTE9DS0RP
V04gbW9kZWwgYW5kIHNpbXBseSByZXZva2VzIG1lbW9yeSBhY2Nlc3MuIEFuZA0KPiAgZXhwbGlj
aWx0eSBjYWxsIG91dCB0aGUgb21pc3Npb24gb2YgSU9fU1RSSUNUX0RFVk1FTQ0KPiAgKiBSZW1v
dmVkIHRhZ3MgYXMgdGhlIHBhdGNoIGlzIHN1ZmZpY2llbnRseSBkaWZmZXJlbnQgbm93Lg0KPiAN
Cj4gIGFyY2gveDg2L0tjb25maWcgICB8IDIgKysNCj4gIGFyY2gveDg2L21tL2luaXQuYyB8IDkg
KysrKysrKysrDQo+ICAyIGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKykNCj4gDQo+IGRp
ZmYgLS1naXQgYS9hcmNoL3g4Ni9LY29uZmlnIGIvYXJjaC94ODYvS2NvbmZpZw0KPiBpbmRleCAz
MTU5ODUyZmQ2YjMuLjUyZGFhYjQ3NThjZiAxMDA2NDQNCj4gLS0tIGEvYXJjaC94ODYvS2NvbmZp
Zw0KPiArKysgYi9hcmNoL3g4Ni9LY29uZmlnDQo+IEBAIC05MDEsNiArOTAxLDcgQEAgY29uZmln
IElOVEVMX1REWF9HVUVTVA0KPiAgCWRlcGVuZHMgb24gWDg2X1gyQVBJQw0KPiAgCWRlcGVuZHMg
b24gRUZJX1NUVUINCj4gIAlkZXBlbmRzIG9uIFBBUkFWSVJUDQo+ICsJc2VsZWN0IFNUUklDVF9E
RVZNRU0gaWYgREVWTUVNDQoNCkkgdGhpbmsgdGhlcmUgYXJlIHZhcmlvdXMgcmVjb21tZW5kYXRp
b25zIHRvIGRvIHRoaXMgYWxyZWFkeSBmb3IgVERYIGd1ZXN0cy4NClRoZXJlIGFyZSBxdWl0ZSBh
IGJpdCBvZiBsb2NrZG93bnMgc3VnZ2VzdGVkIGZvciBURFggZ3Vlc3RzIHRoYXQgd2UgZG9uJ3QN
CmVuZm9yY2UgaW4gdGhlIGtlcm5lbCBzb3VyY2UuIFNvIHdoeSB0cmVhdCB0aGlzIG9uZSBzcGVj
aWFsPw0KDQo+ICAJc2VsZWN0IEFSQ0hfSEFTX0NDX1BMQVRGT1JNDQo+ICAJc2VsZWN0IFg4Nl9N
RU1fRU5DUllQVA0KPiAgCXNlbGVjdCBYODZfTUNFDQo+IEBAIC0xNDkwLDYgKzE0OTEsNyBAQCBj
b25maWcgQU1EX01FTV9FTkNSWVBUDQo+ICAJYm9vbCAiQU1EIFNlY3VyZSBNZW1vcnkgRW5jcnlw
dGlvbiAoU01FKSBzdXBwb3J0Ig0KPiAgCWRlcGVuZHMgb24gWDg2XzY0ICYmIENQVV9TVVBfQU1E
DQo+ICAJZGVwZW5kcyBvbiBFRklfU1RVQg0KPiArCXNlbGVjdCBTVFJJQ1RfREVWTUVNIGlmIERF
Vk1FTQ0KPiAgCXNlbGVjdCBETUFfQ09IRVJFTlRfUE9PTA0KPiAgCXNlbGVjdCBBUkNIX1VTRV9N
RU1SRU1BUF9QUk9UDQo+ICAJc2VsZWN0IElOU1RSVUNUSU9OX0RFQ09ERVINCj4gZGlmZiAtLWdp
dCBhL2FyY2gveDg2L21tL2luaXQuYyBiL2FyY2gveDg2L21tL2luaXQuYw0KPiBpbmRleCAwNzlm
OGM3ZTllM2MuLmI0ZmYwMTVjZDc3MCAxMDA2NDQNCj4gLS0tIGEvYXJjaC94ODYvbW0vaW5pdC5j
DQo+ICsrKyBiL2FyY2gveDg2L21tL2luaXQuYw0KPiBAQCAtOCw2ICs4LDcgQEANCj4gICNpbmNs
dWRlIDxsaW51eC9rbWVtbGVhay5oPg0KPiAgI2luY2x1ZGUgPGxpbnV4L3NjaGVkL3Rhc2suaD4N
Cj4gICNpbmNsdWRlIDxsaW51eC9leGVjbWVtLmg+DQo+ICsjaW5jbHVkZSA8bGludXgvY2NfcGxh
dGZvcm0uaD4NCj4gIA0KPiAgI2luY2x1ZGUgPGFzbS9zZXRfbWVtb3J5Lmg+DQo+ICAjaW5jbHVk
ZSA8YXNtL2NwdV9kZXZpY2VfaWQuaD4NCj4gQEAgLTg2Niw2ICs4NjcsMTQgQEAgdm9pZCBfX2lu
aXQgcG9raW5nX2luaXQodm9pZCkNCj4gICAqLw0KPiAgaW50IGRldm1lbV9pc19hbGxvd2VkKHVu
c2lnbmVkIGxvbmcgcGFnZW5yKQ0KPiAgew0KPiArCS8qDQo+ICsJICogRW5mb3JjZSBlbmNyeXB0
ZWQgbWFwcGluZyBjb25zaXN0ZW5jeSBhbmQgYXZvaWQgdW5hY2NlcHRlZA0KPiArCSAqIG1lbW9y
eSBjb25mbGljdHMsICJsb2NrZG93biIgL2Rldi9tZW0gZm9yIGNvbmZpZGVudGlhbA0KPiArCSAq
IGd1ZXN0cy4NCj4gKwkgKi8NCj4gKwlpZiAoY2NfcGxhdGZvcm1faGFzKENDX0FUVFJfR1VFU1Rf
TUVNX0VOQ1JZUFQpKQ0KPiArCQlyZXR1cm4gMDsNCg0KVGhpcyBpbmNsdWRlcyBTRVYgYW5kIFNF
Vi1FUyB3aGljaCBJJ2QgdGhpbmsgd291bGQgbm90IGhhdmUgdGhlIHByb2JsZW0/IE9yIGF0DQps
ZWFzdCB0aGUgc2FtZSBzeW1wdG9tcy4NCg0KPiArDQo+ICAJaWYgKHJlZ2lvbl9pbnRlcnNlY3Rz
KFBGTl9QSFlTKHBhZ2VuciksIFBBR0VfU0laRSwNCj4gIAkJCQlJT1JFU09VUkNFX1NZU1RFTV9S
QU0sIElPUkVTX0RFU0NfTk9ORSkNCj4gIAkJCSE9IFJFR0lPTl9ESVNKT0lOVCkgew0KPiAtLQ0K
PiAyLjU2LjANCj4gDQoNCg==
