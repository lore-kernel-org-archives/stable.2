Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797040634;
	b=l7oiuPStXV09JCBtMdBEo04ZBMPhTFaQT4DflqNeilQRwp/zBCrLAf/vaD6ytjPtLERA
	 oc45sYF5QC87FwDXqdi9wxNbS+8kwUxzVOlu1TwdGP0IOuPJjEqVHB98N1ddaLVnJu3ww
	 KQCfq4nRRfYwtGvzEyDkwtS13QOiQrdgWnj8i8CDDPnD4JOh61lHaYRDoXW82wHjwJetx
	 NubcANqaEXUAqqXyX+TQwSUVb2vBY1sO8+h5DUlhG/JhByzD7E0FidjY4HbpYxbhEoocZ
	 f/Bt8NJ4HycQWcPvyURmHkWqVmH1QMEzhca9t63Q4+/XcpvOG3p4Z8moZclqCQtOh/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040634;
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
	bh=PVy7/Z75OSAv2E1e13hACFFa13RZ+s8O2XgjRk/Jc5M=;
	b=pvN9C93QpKHPYZb94VJKBuZKLkTYQED2c7mrU55c81lQm8RvNp+XpmENL+Oyng3tS+hC
	 ke3e5t5nkIjLsTCFBqf8teMZVECJoA3ORwaQF2pKavS1orZyfxP63npcjeUzvGkDe9nF/
	 oHuLT6JZ40Z9pIAiRezszRZ06/qVeTIqTxg5NVEkx0+enm+9j5hWmMtvcx1/YLG3m2D4h
	 kFXCdl10rHhcSyvzL+79wPTnLJ6k/o8NH5pIUyiGxzjsMnDOdlr6+tilvhE6YG8Npdjy9
	 +A5N08hshbx/2+wGKGCLV8Dg+A8iU1LrOYze0aUoK25aCWMpjZm7D2jpnpv/kcJmtdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VoB0fte6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAE9606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 01:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VoB0fte6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797040634; x=1828576634;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=PVy7/Z75OSAv2E1e13hACFFa13RZ+s8O2XgjRk/Jc5M=;
  b=VoB0fte69Gkozf4NKTX0chtlv8vA4BdYD9gxnq29qJOrIy66pGCWk24s
   jDQmVNcpVdL5zikwKrBS9tyKvwqK2r5G4xdvShsQRnBQAO+2op7Bp9+lF
   Ig1weiJRuibrcAVWL8bNapAb4PQRFxUt5PKjYp8+SFquVKaI77+vYOWad
   vuk7WpZsbNcG9kxM0PG6S+cloJaHypTEOrHJL69xxsBv3HZYSWvryu8sm
   Nlc8OJFhMfZT9JKrFlhYkBCL9g9UmFMsgxOcyFRzpRMYuO3VAVlvV1ai+
   cAe9e/etpvOMpKyLqwu7iLcSHERzmvDoEYPNXSq6ulgBeoGVA1oZCeeMg
   Q==;
X-CSE-ConnectionGUID: /aY92pX4RIuSQBrjI7H20Q==
X-CSE-MsgGUID: wINJzqw2RECsIOWsO7x5lA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5990503"
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="5990503"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:57:13 -0800
X-CSE-ConnectionGUID: xQQvMmwdSMq04/rPBd954w==
X-CSE-MsgGUID: 490J2zRcTDyrMA638W4tMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,95,1794902400"; 
   d="scan'208";a="15782602"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 17:57:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 17:57:12 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 17:57:12 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.61) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 17:57:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ci265nyCZf4NYN/Rh/yO81sKkzHLpd3BdBx5U9SErc6OCvKnY4fc9A1fnr8SRHRrxKPtFGlLC/NDJXaxIQdWZTCRlZmYYdwrRL3oLnJqjPBbUQHqL3bihfRWwoaKrDpWIz8yUu30qHQg//8aiEspR3AeyzRwCrneC3W20lAQu+aYcuRmse/r9YbygYtyW6cq1GGA1ya00gUrjP6W/kGPmeeAH2VYwK8kiGpNJ07caIgb+Xq7ttyGjyl7iFIUwXpFZseCidELIpZ4ilA/dp2QfIA1jld/F5aw9LLBYKDbW5ThjD9b10v+HPQOUsL22HWfsxajVvGUzTkur+MZUeLJGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PVy7/Z75OSAv2E1e13hACFFa13RZ+s8O2XgjRk/Jc5M=;
 b=Bmgmy+zyaHt6/eubOkElPtUxyokMSStUHGJhfrZ9jKeoaMRayyr8x3N4UiA9vos5hey75+S8CGYp1tT9e9bqmpwsz7rsND12uO6lJaKJOhdyrTxZGo83DZstmmtXHotE5orCQFVoUGsxxGX5NJCI+q7mNjsEv07s5jg/slYM8fiK0wgOhHDUe6TRPBy/MbYxVEW1LERhc0BHCzWCu0wgUCc0/Dhu8ecfDV1V67w94meoWOXBcoDdh8vTKn+WHqxYdi+nugOeKaLCsGQExmsWInkt2WzISm2IeFw53xxFJqFPHIRBigmnoiKiJH82LDJT96cqKVDoHkync833PBCo9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS6PR11MB281697.namprd11.prod.outlook.com (2603:10b6:8:529::12)
 by PH7PR11MB6697.namprd11.prod.outlook.com (2603:10b6:510:1ab::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Sat, 12 Dec
 2026 01:56:59 +0000
Received: from DS6PR11MB281697.namprd11.prod.outlook.com
 ([fe80::e581:a963:8374:69ba]) by DS6PR11MB281697.namprd11.prod.outlook.com
 ([fe80::e581:a963:8374:69ba%7]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 01:56:59 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Li, Xiaoyao" <xiaoyao.li@intel.com>, "nik.borisov@suse.com"
	<nik.borisov@suse.com>, "x86@kernel.org" <x86@kernel.org>
CC: "mingo@kernel.org" <mingo@kernel.org>, "kees@kernel.org"
	<kees@kernel.org>, "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"Annapurve, Vishal" <vannapurve@google.com>, "kas@kernel.org"
	<kas@kernel.org>, "dan.j.williams@intel.com" <dan.j.williams@intel.com>,
	"naveen@kernel.org" <naveen@kernel.org>, "suzuki.poulose@arm.com"
	<suzuki.poulose@arm.com>, "arnd@arndb.de" <arnd@arndb.de>,
	"mpe@ellerman.id.au" <mpe@ellerman.id.au>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Thread-Topic: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Thread-Index: AQHdg07rMHf1M4I+n0urRnOpz6rz0rdVzfmAgADSyYCAAPPIAIABHPwA
Date: Sat, 12 Dec 2026 01:56:59 +0000
Message-ID: <935c745ef128c732e9965abfcab44696780853d7.camel@intel.com>
References: <20261130120003.136771-1-nik.borisov@suse.com>
	 <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
	 <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
	 <4b945c2a-3d7a-454e-8685-ea3ba2b01aae@suse.com>
In-Reply-To: <4b945c2a-3d7a-454e-8685-ea3ba2b01aae@suse.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB281697:EE_|PH7PR11MB6697:EE_
x-ms-office365-filtering-correlation-id: bc385046-1cc1-41e2-7e43-08df57f33545
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|7416014|376014|1800799024|22082099003|18002099003|38070700021|261026140227099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|10067099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info: 1ptZUxlbLmSoHNFLyL2n/up/d39hXfzepFDbC/WlXuj4HA45CdPhMv+KSr+s4eH68t5KFLl/j6+41d12I/Bmhu4Rn8LPP8b1Lj1y8qynCPCjgub/hd2okqXiMhhHOwIvHxmnTVM26j36JXXpYRl7pUpuoxC1vvw6dFk8DcRz74/ppTxTMPiko8/pOmXc4s9ezTrxBfN6YL/eD+wEux5rF7TOfJ8qdFFg1TMRIxedCcnvKoEz8+EuGXcb055q2UdyOyjheUHdKuKF3utXEbfjAzajWNTzcGjjQANyD/iFbVSyrWjliitmsMndWQR5Vag7phCE9XYt1o1bz8SfK0zJ2KNEw1sVxbBM9uxJPSj77+OSLYlVeYuUEK6Z3/Z2XC+jkNKC4Kbkt0lggNUsfjBh6OxiODUXt7X5qzpqmIM+C7aIza2bPZYNQbF4u8dbtUDR0EUOlZZzC9AlV6/bbgBzTE8TtngRStk26fahu/WNyijSEzKMkzBuhYB78xbDNK5f3XFdDhb1rFx42Ry8Q1QYEctDhI177RjUed4f4xOKzMuaaZPrmIr2lePq0ktkQa5JCMqoCXax/DKHopb9prNPGmusre0D0KlSGERx3AkxnZbfA9JBdNk8k6ehbQWxwLZU36oVMup8gWD9sHo4iRoatRVBospZZ4cukNGbHiKYydgLbwqu2GLGfsEBQjI2BvXp0GNbzr70P9z7PRHlYcjbuVfOccXk5VwTFQ3lgc9WP/Q=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB281697.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(7416014)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(261026140227099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(10067099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VmxqQXRrUkYwV2xLSWtvVjV5bkhBSXRoSDcxNjNWaG1WWXZGT1MwSnVaeFZl?=
 =?utf-8?B?QlE5b3NrQmF5ZHJrMXcra2JGdWlqczdPVFB1YytPcTRrNVVmdmJIc1RTS0sy?=
 =?utf-8?B?SlBRSVRId0V6cmtaWGxjTGpjRnlBWk1MMFplTFltbmdPQm0wYmFUQlBmNlpB?=
 =?utf-8?B?c2JURHJ2TlJ1ajlpVFdHWk9kV2hLTXhwdDdxbzBLU1dlRXFFYVJFTVEySCtE?=
 =?utf-8?B?WjVSbXBIK3lNczFWNXdDeXdXR1hSZWtVN21uUEhiNmRwYUcreDZjNitXY0RG?=
 =?utf-8?B?TFRYUmFRbllIMzV0R0MxSUhrQWM4QXR0azZoRUxwT0J0M2pWUVI5dk9rM0JD?=
 =?utf-8?B?bTJtMUp1OTRSNjQ2U0swNTVIVnJ3RXRsclAyWkdsOUdwcXU3Uy9NS1VIbnBZ?=
 =?utf-8?B?NExQbmw0ams1M2h6N3ZMS05vYUl2QzVhZlpLa2VZVnM5c0VEMVNjWWtJbmly?=
 =?utf-8?B?dHVNTlBqQVZWckx3VVJ5MVAvemtxaXRQSnBIWkJ6ZDZEVmhCaFdrM01ucTFH?=
 =?utf-8?B?Z0dUNk92eDJTNWdObWo2QklRNWZWMlJwS25lOURQWVloNlo5aExJWkpGZE9P?=
 =?utf-8?B?TFRhQ25xWUd1MXJyWVc3b2JnaFhPcWp1S1B5VXU5SnVhQ3hQdGFEODM2YVRW?=
 =?utf-8?B?b3ZiL0pIYlpxVTFtSm55SVlKVjJyVStFdlpxMXJJZG0zSW00VDdrSjduQVps?=
 =?utf-8?B?bmkvTmxHYmJLa1ZSdTdPVWlBQytKVGx3RDFlRTdSY2RaRW5WaXBpWHRLZDZY?=
 =?utf-8?B?VDJOelBDK1lTSFllNXJqcis5bkhSdEkrT0dRUTFIdUw5VHgrZGFlZFBWSk0x?=
 =?utf-8?B?MEV4RDlkZWVySWdrMk1xYTFkeTRrdmhYS3hzRXJic3orWmU3WG5PL2pabGVs?=
 =?utf-8?B?VkhCSUtBTkw0bjltWDdXNXAyQWlUNVZZNmsybW9lNUFycUVpWDl6T0ZxTmVj?=
 =?utf-8?B?WkJDbjJ4c2pHTll4aXdBSFBHRDdwUzFKNUJXU0N2SWxOZW5UOXh5Ylg4dnB6?=
 =?utf-8?B?dmE5aDhNTkExdVVHMVFIL0d1SDlUUnZlVUhOU1dxa3o4ZU9RUGlXL0VPaHl4?=
 =?utf-8?B?QzRCQjF2QnpZMTRFSzBkZzFIS1hRRnFjNXNkMDU3cEJLdnZhS0pNS3pPZ09r?=
 =?utf-8?B?dXNCUlRhbllZdnJvLzVyNkdhTWhtamE0TFhIRmljSEUwWlUyWCttWGVNczkr?=
 =?utf-8?B?S2lVOXdrTW1sUlpRUXZYdzF0dDhoczJpOHNkVEpoMWpkS2txNjVwWUZDU2Vk?=
 =?utf-8?B?TVloYktRd2czVldxU1FDQVk2MDBPSThRaWtHdHRONGJ1cStoRFQxOWtpdWZy?=
 =?utf-8?B?NE5hK1NYMGlzU3VQUVBZUjRGVWxQSVFRdXBOTUJlWkYxby9aN2lqQTAyenZv?=
 =?utf-8?B?QTRkak1KWStDWEJ0VkJ1YzRRVDV5NllqdThJanBpeE1HTThkY2Nxa1kyUTdh?=
 =?utf-8?B?cGEvVXJzYTZUZ3VRSjVzSzBsck5hVktnbWk4TmcyUlg3QU5xbTJIZXNzaWQ4?=
 =?utf-8?B?TGtwVjVzVzZpdVZOallBMVk4TGxRS01FSHJobk12UnpoSVNRdU9PdkVPVXFZ?=
 =?utf-8?B?Q2dHMnNWUkJwdlBIZThkZkZKS24rcTEzNUxrNkp0bWtIWERXdCtsTkFJVFdR?=
 =?utf-8?B?QzV6blhFa2wxUkFzWjR1cmIwMm43bGxzS0tyRnpqWlNYQ01DdmU4SjRldGRF?=
 =?utf-8?B?VFF4ZFBENWRCQ1hYbS9oTzQ3S1FTZ2tER09CREtGb0VPRGNac1dxeCtBZG16?=
 =?utf-8?B?VzBtTGVNWW1yaU1yQXI5eFZ1cHk0RENpWnNQMFdOdS9MMytqSURHLzFTZERK?=
 =?utf-8?B?ckNkZFloN2dCV1R1NUxhZzFDRzVhL0xOcWhQUEg2WDVkZzNpUFE1eFl2Ryt3?=
 =?utf-8?B?N2pzRG91Z3UvWlduREF5eGxwWVhiZndibmRnMHFuNzcvVmlYZmdlNHp6Skl4?=
 =?utf-8?B?Mmp2QnRrMktYWWdXUzE5eE9JWmtCd01KOS9tR2tkMXo5WlBLajdqMkgyQUpC?=
 =?utf-8?B?eG9xdFNlckhyUW5ydy9xM2dYWEFTOHNzVitOdTBKcU5CSVZEUVl6ZmtmZzJT?=
 =?utf-8?B?QVlseGRwWjlpdGhHeUJIUTM0cy9nRlErRVJGWnU2bTVZZHBXdVV0amVtKzlX?=
 =?utf-8?B?ZWY1VmRXUDRyelFqS0g5b3oxMTZJd28wWFp4c2ZzVWZEc0dFTGJDVnJvTjl1?=
 =?utf-8?B?eS9ZSEFaYkJkTVBpUlJJOWF3Z3F6aTRFWVQ1MU5hTTVCTW0zNjdvK1ZmTnZL?=
 =?utf-8?B?Vnk0ZnBibFFBWEoyS3lXK1VsV01Dck4rWVJyWVpIb0NvendDdHRTRFk3ZEFU?=
 =?utf-8?B?d21ZaW92WmJSU0wrVnV5MDZQRGgwYTFOUmNwQ3dUNGNhS3ZUK3NUcGV2clhJ?=
 =?utf-8?Q?bCb6/7R1HhSe24eo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <377BB7738AFA5C47836AE24ADE7C27ED@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: apTywKgolQ1u/5gH6hztqj0Ly+fDYPWh6liEpVx872GP3SIizJrd+b9drF3n+5KHFKqZ0nKtK96MvuJysB2NAwkcX/KjtIq+pRLbwnUyesA85DNDvkyJ3ZDhlQ/7xtawk/DbEQI1srpFhb19hzF2cUK3lSPjI/O05g3Zd+mOfHJqDSgzZow5EtOklT8RRucbVX6b5n2xmH/GFa9FWwQas9qyG24u4NwXV3ixJu1CY/J+da4UGDlrNpYFpbEfoZyiBjhGPoZjvKRKoiR5heHe69l2RhAfGmKp1bBlTaVrRG4BZ3A1gjkJUbLgbKYYWemc+lLVMv7I/zSfQQBEKkz2YQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB281697.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bc385046-1cc1-41e2-7e43-08df57f33545
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 01:56:59.1699
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /e9ZVs+t8D3XcwkBk/8K/FY+4cI2vlaBQTagB5O7BEJe5ddgsyEjaZIHuRotetNdHGH78+e+yx5CbRMVlpaWa1lUqrMcZGHRpLKoKhAMjIE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6697
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTExIGF0IDEwOjU2ICswMjAwLCBOaWtvbGF5IEJvcmlzb3Ygd3JvdGU6
DQo+IE5pa29sYXkgcmVwb3J0ZWQgdGhhdCBhY2Nlc3NpbmcgQklPUyBkYXRhIChmaXJzdCAxTUIg
b2YgdGhlIHBoeXNpY2FsDQo+IGFkZHJlc3Mgc3BhY2UpIHZpYSAvZGV2L21lbSByZXN1bHRzIGlu
IGEgImNyYXNoIiAvIHRlcm1pbmF0ZWQgVk0NCj4gKHVuaGFuZGxlZCBTRVBUIHZpb2xhdGlvbiku
IFNlZSByZXBvcnQgWzFdIGZvciBkZXRhaWxzLiBUaGlzIHBhcnRpY3VsYXINCj4gaXNzdWUgd2Fz
IGZpeGVkIGJ5IDgxMjU2YTUwYWEwZiAoeDg2L21tOiBNYWtlIG1lbXJlbWFwKE1FTVJFTUFQX1dC
KS4NCg0KSSB0aGluayBpdCBpcyBleHRyYSBpbmZvIG5vdy4NCg0KPiANCj4gVW5mb3J0dW5hdGVs
eSB0aGlzIGlzIG5vdCB0aGUgZW5kIG9mIHRoZSBzdG9yeSBhcyB0aGUgZm9sbG93aW5nIGNhc2Vz
DQo+IGFsbG93IGZvciBhIENvQ28gZ3Vlc3QgdG8gY2F1c2UgYSB2aW9sYXRpb246DQoNCldlIG5l
ZWQgdG8gZXhwbGFpbiB3aGF0IHRoZSB2aW9sYXRpb24gaXMuIEkgdGhpbmsgWGlhb3lhbyB3YXMg
Z29pbmcgdG8gcHJvcG9zZQ0Kc29tZSB2ZXJiaWFnZS4NCg0KPiANCj4gLSBkZXZtZW0gYWNjZXNz
IHRvICJ1bmFjY2VwdGVkIiBjb25maWRlbnRpYWwgbWVtb3J5LA0KPiANCj4gLSBGb3IgKnN5c3Rl
bSBSQU0qIGFib3ZlIDFNQiwgaXQncyBwb3NzaWJsZSB0aGUga2VybmVsIG1hcHMgaXQgYXMgc2hh
cmVkIA0KPiB3aGljaA0KPiDCoMKgIHdpbGwgY29uZmxpY3Qgd2l0aCB0aGUgYWNjZXNzIHZpYSAv
ZGV2L21lbQ0KPiANCj4gLSBBY2Nlc3NpbmcgYW4gYWRkcmVzcyB3aXRob3V0IGEgYmFja2luZyBt
ZW1vcnksIGFzIHN1Y2ggYWNjZXNzIHZpYQ0KPiDCoMKgIC9kZXYvbWVtIGlzIG1hcHBlZCBwcml2
YXRlLCB3aGljaCBpbiB0dXJuIHdvdWxkIGNhdXNlIGFuDQo+IMKgwqAgRVBUX1ZJT0xBVElPTiwg
d2hpY2ggZXZlbnR1YWxseSB3aWxsIGJlIHByb3BhZ2F0ZWQgdG8gUUVNVSBhcw0KPiDCoMKgIEtW
TV9FWElUX01FTU9SWV9GQVVMVCBhbmQgcmVzdWx0IGluIGd1ZXN0IHRlcm1pbmF0aW9uDQo+IA0K
PiBBZGRpdGlvbmFsbHkgU0VWLVNOUCBhbHNvIHN1ZmZlcnMgZnJvbSBjcmFzaGVzIHdoZW4gdGhl
IGZpcnN0IG1lZ2FieXRlDQo+IG9mIG1lbW9yeSBpcyBhY2Nlc3NlZCB2aWEgL2Rldi9tZW0uIElu
IHN1bW1hcnksIGl0IGlzIGZyYXVnaHQgdG8gYWxsb3cNCj4gdW5jb29yZGluYXRlZCB1c2Vyc3Bh
Y2UgbWFwcGluZyBvZiBjb25maWRlbnRpYWwgbWVtb3J5Lg0KDQpCdXQgdGhhdCB3YXMgZml4ZWQ/
IElzIGl0IHRoZSBzYW1lIHByaXZhdGUvc2hhcmVkIGNvbmZsaWN0IGFzIFREWCBvciBzb21ldGhp
bmcNCkJJT1Mgc3BlY2lmaWMgdGhhdCBpcyBub3cgZml4ZWQ/DQoNCj4gDQo+IFdoaWxlIHRoZXJl
IGlzIGFuIGV4aXN0aW5nIG1pdGlnYXRpb24gdG8gc2ltdWxhdGUgYW5kIHJlZGlyZWN0IGFjY2Vz
cyB0bw0KPiB0aGUgQklPUyBkYXRhIGFyZWEgd2l0aCBTVFJJQ1RfREVWTUVNPXksIGl0IGlzIGlu
c3VmZmljaWVudC4NCj4gU3BlY2lmaWNhbGx5LCBTVFJJQ1RfREVWTUVNPXkgdHJhcHMgcmVhZCgy
KSBhY2Nlc3MgdG8gdGhlIEJJT1MgZGF0YQ0KPiBhcmVhLCBhbmQgcmV0dXJucyBhIHplcm9lZCBi
dWZmZXIuwqAgSG93ZXZlciwgaXQgdHVybnMgb3V0IHRoZSBrZXJuZWwNCj4gZmFpbHMgdG8gZW5m
b3JjZSB0aGUgc2FtZSB2aWEgbW1hcCgyKSwgYW5kIGEgZGlyZWN0IG1hcHBpbmcgaXMNCj4gZXN0
YWJsaXNoZWQuIFRoaXMgaXMgYSBob2xlLCBhbmQgdW5mb3J0dW5hdGVseSB1c2Vyc3BhY2UgaGFz
IGxlYXJuZWQgdG8NCj4gZXhwbG9pdCBpdCBbMl0uDQo+IA0KPiBUaGlzIG1lYW5zIHRoZSBrZXJu
ZWwgZWl0aGVyIG5lZWRzOiBhIG1lY2hhbmlzbSB0byBlbnN1cmUgY29uc2lzdGVudA0KPiBwbHVz
IGFjY2VwdGVkICJlbmNyeXB0ZWQiIG1hcHBpbmdzIG9mIHRoaXMgL2Rldi9tZW0gbW1hcCgpIGhv
bGUsIGNsb3NlDQo+IHRoZSBob2xlIGJ5IG1hcHBpbmcgdGhlIHplcm8gcGFnZSBpbiB0aGUgbW1h
cCgyKSBwYXRoLCBibG9jayBvbmx5IEJJT1MNCj4gZGF0YSBhY2Nlc3MgYW5kIGxldCB0eXBpY2Fs
IFNUUklDVF9ERVZNRU0gcHJvdGVjdCB0aGUgcmVzdCwgb3IgZGlzYWJsZQ0KPiAvZGV2L21lbSBh
bHRvZ2V0aGVyLg0KPiANCj4gVGhlIHNpbXBsZXN0IG9wdGlvbiBmb3Igbm93IGlzIHRvIHJldm9r
ZSBtZW1vcnkgYWNjZXNzIHZpYSAvZGV2L21lbSBmb3INCj4gY29uZmlkZW50aWFsIGd1ZXN0cy4g
UmVxdWlyZSBjb25maWRlbnRpYWwgZ3Vlc3QgdXNlcnNwYWNlIHRvIGpldHRpc29uDQo+IGxlZ2Fj
eSBkZXBlbmRlbmNpZXMgb24gL2Rldi9tZW0gc2ltaWxhciB0byBob3cgb3RoZXIgbGVnYWN5IG1l
Y2hhbmlzbXMNCj4gYXJlIGpldHRpc29uZWQgZm9yIGNvbmZpZGVudGlhbCBvcGVyYXRpb24uIFJl
Y2FsbCB0aGF0IG1vZGVybiBtZXRob2RzDQo+IGZvciBCSU9TIGRhdGEgYWNjZXNzIGFyZSBhdmFp
bGFibGUgbGlrZSAvc3lzL2Zpcm13YXJlL2RtaS90YWJsZXMuDQoNCkxpa2UgSSBtZW50aW9uZWQg
YmVmb3JlLCB3ZSBzaG91bGQgY2FsbCBvdXQgdGhhdCB0aGlzIGNvdWxkIGFmZmVjdCB1c2Vyc3Bh
Y2UgYW5kDQp3aHkgd2UgdGhpbmsgaXQgd29uJ3QuDQo=
