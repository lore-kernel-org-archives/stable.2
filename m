Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991189;
	b=4nKr53gmS5NQSBZSGx3L8eL0H+6unLsMDgB8eyOG446Kwjic6a17giZDONWtKuOG4pds
	 b2p98hb76YbIklST249cykiOVEbOMpRuzNhLbSNHaLWr8tULGbRhpdjuI2Hp0htihk4Zc
	 2KnnVlfFa7Jbgp8cxOy8dD1OTPUcnBrm1GjvBswsj2Wv+JP0Tovy8IhX/gEVgZmBFF2RI
	 DbX9FQ9XDpb38n1HwxQEgpFYBau+Yfcixtba7cDnoi/Dz1SRMUu/EljQJLdR20TvI/Trc
	 0nVG2RK7o8vyqueObkRMrjPpS8ieLw9M2zu2qj38kdUWuE7Bqmj32ZGIp9VudM2dUfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991189;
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
	bh=9lxfqlw4oFEf7i/rlH467FOXA3AWWqIDB0xtKtAAZw8=;
	b=L+0DYzBYJyPLbeuczHqcdoApKmnY/u+G8GkrbFK5+tXrFSViQBnoFmangCoyu2ht9Nab
	 /OL+kQeHAcRqd6rY0XwXzqvruiVGqZxXjiL+nSpyq4at259u7zpwBQUqRKu+YJWIOjU/P
	 cw97arpuLzSVXVE/ml2EgWklTgrHU9lb+UKJlJZVENLeQx6oyvgflXv7Mf6eptVfZeuow
	 gsrN3WrJNiIQjcpTxnoZfLHap6PEh1mFc6W4kK+4wrRlHdI+glL3aAiQ3P0P+TPGR2Cyf
	 hm7FRZ9qDUkDQRsFaAzeCaK1ow0oxzIWfhCaPJiCqZR7NPAqjR/UMUk6nYGRSf1xatQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dQ3BOqfm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360D5606A32E;
	Fri, 11 Dec 2026 12:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360D5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dQ3BOqfm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796991184; x=1828527184;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9lxfqlw4oFEf7i/rlH467FOXA3AWWqIDB0xtKtAAZw8=;
  b=dQ3BOqfmKlPn7ne5Khzto4VAne+ag3BdIioPxjP3AOXgzMTwibrAVNzo
   2Pb1dG4UjXA2Gn4QQzLbDEJFBkf41w+fPA7//TuMVPY2+jmTRB34AIDYM
   HTOTE9w5RKWo1Gxfi7KP+qR3+iyIjDjRzYQkDoaEPgHhQj4Y8PT5NKueZ
   gggMFzEttsmvBKxBMTO3cLOK822tQ18HwXN2yUq2Ka5ZAsZ/wxGYmif7C
   YVA3XlLGLx+oeP5mvTGqP1KMcoNZ/UACHkPuaEGdI7hxyaJuLBEjvmvvo
   r/h+j0aiyTqAPKXnRG5+W1oHe/o9Ig8tq9NqWLVmAemAy34n8smIbURgx
   g==;
X-CSE-ConnectionGUID: dlB3QdLeQieWD7G+RTxQ9A==
X-CSE-MsgGUID: rvkiuuc+T+WHUtKTji2WCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5914998"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5914998"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:13:03 -0800
X-CSE-ConnectionGUID: dEcrQXWwQa6oNsz46uhvaw==
X-CSE-MsgGUID: c0SjHT65Qm+CY7GUnsKboA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16018673"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:13:02 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:13:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:13:02 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.0) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:13:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gtvxsM6y6MaRdE/+0DFJV/kX76PZr447BMu15Vtdaf7HZwJED215aWP3N8hql7ykw2/wpkvtiCBJrp1UhOLCprBxm8S8PelNZQC1njSB/26sdPn8uhPyx5Ld/pXD+8w1isAsKs96g3hRquzNrz03cRZEBcZOceCwg7et5Xi8OUX3goccwWQnvKCq4h+08RCK9aLTRDB05n1YeFQGcvH5EZR/k2ArcZS5j1i5eUjuAXKqDmTDyekEaSDnyBFBNAaJmRYuFhPGaggMV9drq/NYxc8aFkk54RlgA3BaTADFmGDC7Q955RNZCCZlYgLPwp42kyo3avNcDAIH28bLvjil9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9lxfqlw4oFEf7i/rlH467FOXA3AWWqIDB0xtKtAAZw8=;
 b=N2MmTkBDnNTG0OOpo9YdDQRc+0EKcqrYecUVWtd6/v/0gxPHrJ6xPU0YaG1SlIQ2wvOry8iAtwJtDF/OpfQNz0yad+FqmMFOvENsmqe0F0GdvYzzd7hg3Q7y1N7DXsBfBYTXEpUDu+596XQSF/1LrUz9Bld4kDkr6XntO7MMJRuhwAU1+hM1jeRkXcE8vSqqAptsVtr6gRqxjOOEijvNYbWdm5KKiC2UCFXmomVvo0ULUsTqzDW2hvk7heB68HJOG6ykQd0ZahdT6rrIHmcYIT47SUe3vaJ0f4IBKF6RAaVIo5E1ZHzPH9/lJtHTQDatIMMur76JirEOQmfcYTMTcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS6PR11MB641336.namprd11.prod.outlook.com (2603:10b6:8:468::8)
 by IA4PR11MB9012.namprd11.prod.outlook.com (2603:10b6:208:56d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:12:58 +0000
Received: from DS6PR11MB641336.namprd11.prod.outlook.com
 ([fe80::d0e2:c76c:7ba5:c272]) by DS6PR11MB641336.namprd11.prod.outlook.com
 ([fe80::d0e2:c76c:7ba5:c272%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:12:58 +0000
From: "Holda, Patryk" <patryk.holda@intel.com>
To: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>,
	"Dominik.Dvorak@econ.muni.cz" <Dominik.Dvorak@econ.muni.cz>,
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Fijalkowski, Maciej"
	<maciej.fijalkowski@intel.com>, "Nguyen, Anthony L"
	<anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
	<przemyslaw.kitszel@intel.com>, "Lobakin, Aleksander"
	<aleksander.lobakin@intel.com>, Michal Kubiak <michal.kubiak@intel.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH iwl-net v2] ice: fix Rx byte accounting for dropped XDP
 frames
Thread-Topic: [PATCH iwl-net v2] ice: fix Rx byte accounting for dropped XDP
 frames
Thread-Index: AQHdcG589ZeYzPCoK0ysb9OyczkCFrc1XUSAgCKTtXA=
Date: Fri, 11 Dec 2026 12:12:57 +0000
Message-ID: <DS6PR11MB641336D42A55E0959F95DCA9868A532@DS6PR11MB641336.namprd11.prod.outlook.com>
References: <20261109-ice-xdp-rx-bytes-v2-1-7d6035e687e2@econ.muni.cz>
 <CH3PR11MB56689596494C5226DA91089269E5792@CH3PR11MB566895.namprd11.prod.outlook.com>
In-Reply-To: <CH3PR11MB56689596494C5226DA91089269E5792@CH3PR11MB566895.namprd11.prod.outlook.com>
Accept-Language: en-US, pl-PL
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB641336:EE_|IA4PR11MB9012:EE_
x-ms-office365-filtering-correlation-id: 6b5ea4a0-68ee-458d-19aa-08df57801802
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|6133799003|3023799007|38070700021|22082099003|18002099003|56012099006|261102123227099003|261022075727099003|261021135927099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: +NY9xcEdP0XqD/7nsVu0C9N84SXxV/p1QVqh3nKWM4UXQHoKhmscR8PNzfhtTqB6UWotJxAPzgEVilE5+jJpCxOsKpO0Ms+zDAuFbGmVtwC+sIhZuRXoatdqUhug8hL1e+C6WSymSXxU0twgr2cb7cRlU96yfDWSr2gxu25RmUuci1nNda6ZvMILXhRB0xh8Xql85IR4IRxXeDlpCcCBaU3fer8DJdSczOvTuQ81PFMiblYONtVeHl14y/pwsBhNeUbhb44v14w9AW+nqEBYu2FWk74X9D10imAp4NpmDAo2m9sHuG+tMv9u3Un7ymcEINSzOyzifqV48VhhAuX+QhccKcjggOBWxMY1VYAqY5R5Io5MGseurRLCQr1SF5bqA7lR7Vxq1jJw6pgvveAV3cYBCndVqTmYRZuKqweXSnlBWvSKjddV6Y7BONPBNCFD9NEie4rYNGnLhzGP2OgB6PeEcaQ6gf3v9bP8hijIsmpqW1Y6CHxg/WiDwoQ9B4K77LS7s2hcY2+7d0gt3KgNxmOWIrtEtNxVn6ztby8ULiljd+kPMWeAnMx/0Mxi37GlpT0vWL+d1OXJWyIAUYrMDEY3Soqv9X+0/WfEW4hjp+9HvIOml3oVxjE/Gkz4hHGuWLmp0NSaqhCj9+L4dMcnnVJsSu8U4i9CVEoRK1edzzw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB641336.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(38070700021)(22082099003)(18002099003)(56012099006)(261102123227099003)(261022075727099003)(261021135927099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SkNSQTUyd3Z0RE1GM3dZZXZGQVl1UFBVaWVZaEVjWXFCRDV2Z2lsanpWZldP?=
 =?utf-8?B?ZXJleHpSbjliNW1qd0pnT3ZGbzlTbGVhMXBvZ3JsU1hrbHZNM3BBT2JJZlMv?=
 =?utf-8?B?a2pERjNveDhxcTFBRE8zK1BWZTAyYS8rcjRybjJ4alh0UUVSQnV6ZUtYeXI0?=
 =?utf-8?B?VG5wanV0UFd0RE43R2J4Rm5QOFdXL1pPNDBFNWY5Skxvek5DTWxKbjFoRlRk?=
 =?utf-8?B?YjhEWldMM3hEYjQ4K3R6SkxmcC85Rm1OYTRJM1hqT2JhcXB5SE5OSXdvV1Zu?=
 =?utf-8?B?THFjYmg1SE9tN25GTktXWTJHQTNWa1NsVjB3b0dyK3ZrYmZNMlBxaXM1ckhR?=
 =?utf-8?B?RlFJZnFaSURFVDlZbnZQQUoyT0tMQWVSd3Y4aHRLL3RxVWdmMXFBR05KODdz?=
 =?utf-8?B?Tk96MzhsRVdidkpRS1IwQnlTQ0VpdFR6SExTbE5taDEzU0lQU2FEcm9UcGhF?=
 =?utf-8?B?c21xSUNxRDk3T3BVMERxVkdwTVU5NFlmdmtBMHh2SGE2VnB6VDdac1l1cGIw?=
 =?utf-8?B?eWJraWE0YXpJQ0JTZHFvZHBMejVUSkVnTGp1YXZlK0ROOXN3akZLN3dtZG8z?=
 =?utf-8?B?aWN3MnhOZHlhZWM1UUpJQm5VWHpwSjVEMDV5RFJVVDV4OWRNQlZkdmlzaHVJ?=
 =?utf-8?B?S0M0YnBaV3FpeXF0UjB2L3ZSZThaTk9qVlhzYklvNmpRREJvbWNpdTBxVWtt?=
 =?utf-8?B?cDB3bkxpcllVOUw0ZmdOSHZLVlBLaGYrT0Y3N2FlaWcrNENOamVHYmkzSU1Z?=
 =?utf-8?B?Q1V5RVNuVktxcjkxdUhSYTUxb1BJbjVMUE9hL1hhZDlwM2RTNWxENk5jZDZJ?=
 =?utf-8?B?SjlKOUZDVDdxRktBTlp4ZHpZSHAxQlVRY1N6djVINDZWM2lGZ3BSdlFJNmdx?=
 =?utf-8?B?ck1uSGtHWFZ2YWhUS05uREYvZm56WkpKMnVucGZjK2d2YnhvaXIxSXNTc25D?=
 =?utf-8?B?OFJHNW5XOWt6alU2UHlJTDdPbTBYTUF3OWc1M1NxMld2T3hyVjQ1OGNncDNU?=
 =?utf-8?B?ZHNCSS9aRE5lbU0vTzhaUis1YlJEUkhKSFRmNHBWcnIrUlhJWno2REs4V09s?=
 =?utf-8?B?OEVXa2VrWTYvOHZKcEEreU1MeXFQUjdneDZ6L2xpZC9ValJ2c1YwdVlkTGxt?=
 =?utf-8?B?YW8yY3FiNDc2Um9Sd1BiUGs5aXFnbmpKZkUxblh2R2lycGp5aUovSmdTR0E1?=
 =?utf-8?B?RS96SDFEaFBPbGVXQ2hDZlFrdlJEb2k1NHp3TlFMdDYvL2o4MlZDcktYNjdG?=
 =?utf-8?B?bzQ0ZUpvR0ZVVGFMb3EzRDdOWWZxTGJkTXppaEVNd08wcTZ6anl0M0xSeUVJ?=
 =?utf-8?B?WmVabDdtOG1PVk5yTk1Za1lVQXVTd0pTSWEzWUdFNk9tMFdoMHFmQzRuRUNK?=
 =?utf-8?B?MTdSUlpnS3pwSjZrTlI2WEpZOVFjZi9GM0M0ZVdBV2drMXAxK2pQRWFRTkF2?=
 =?utf-8?B?WVpnblo2UkJINy9PWnZ5SkMvVStMaTJIRXhVYjJwbndNemRYbk5mUzlwZmtH?=
 =?utf-8?B?Q2VwUVU5ZUJCWUIrcklDUnJiWVhLN3c3S2JzWXROTkp0aFF2YUswNzJOMWZJ?=
 =?utf-8?B?ZS80TlBxTXNvMW1JOVNtZHpBUmx6dmlUbVlPVjVTUzljZXgwYXZIWlhLUGlz?=
 =?utf-8?B?UnBvOU05UFBFbW5na2dVNHpSeVlZWVRjRGFmdzNuWktoY0xMM2duU2p5L2Rx?=
 =?utf-8?B?ck1UVnI4S29RSVNPZkJvQzVGNzNpQWxmN0EyV1J2NjZMNEtsZ25Fdll4b0lv?=
 =?utf-8?B?aVN0NXA0ajBuK0szelAwSElkTWVZcFkxKy84TnhlRzh5N1N6V3AvMGxoR1lZ?=
 =?utf-8?B?TTRsbG43RWxGNGZJcWtQWXFleHhNNUN3WmVRR2pyOFlKNXQzQ2sxeXR3bzNp?=
 =?utf-8?B?K2ZDNTBiVmN2Wmp3eElYd28vYkk0Unlud05TY0lxR09zUGRuSTFZMmgvZmJH?=
 =?utf-8?B?ZDhML01rUnAzbXB5M3ZMV0ViUUE2ZTFyVjA2bS9LWS8xZEVGTVV3eGxRQ2VI?=
 =?utf-8?B?bUtxcm9SYmhRUndiT2EwT2JUNE9UNnFDVDhDL3Fwa3NJaHpubnNWenp1dUd1?=
 =?utf-8?B?eldNeU9zRUdUbS9MbmlzckFmMnB0aHFvUVJURGJXTUxBeWZDcTJFVjgwQk9x?=
 =?utf-8?B?c3ZlcThoazZId0FjanZ3RFhWaDYvZS9Hd1huOU54VFpCa0laWjVyK3oxY0s0?=
 =?utf-8?B?THd1M2s5UTRBbHZJOFZ4NVh2YlVHWUZLUmdUa0dtZ3pSbjhObldORUNlT2FG?=
 =?utf-8?B?cVpuZ2dEUHBPRXNEOVQvQ0lyR1VHVlhaaFgwRmJpYlVRcGpEY1pwMGVOSlFQ?=
 =?utf-8?B?SUY2RzcvTFEyV1ZOeDZXbmhoQVpJd2xrMFk5eG9BckYwUDVZc0VwQT09?=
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
X-Exchange-RoutingPolicyChecked: JaI5HFGJCadP1qbYmlk9p9UhMuWdRSWhoyeBvpVRnN7ln20cO9P67QupPuIIGBEBrkb+iLmxCUzKdNHYSVTxZNk0BOX19YWMD5u6iBMSuBiLjgE4z0AuDAgOkb6CcETbP3x296SvyC/4B0Hb8mlAtijp0lZgmERf6mHKpl1CTt93Tv8/uZ/8IRWT2/tIY6W+WL3pplAjfyUvUHlpB5G92apZMLryo4prMMigXleRi26AlEAhFMmQU7x38r4vZhgWJ1e4D6MRB22BfIVz351g3WEsGQqvRYeGMDa/fFn25aI3wcYETd7o9962VUpfR0CAExLm73jg+UAa9rCGW4+ibQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB641336.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b5ea4a0-68ee-458d-19aa-08df57801802
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 12:12:58.0019
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Zdji87vxHCB/7NfSrAtdPPGcG5DqlKN4bZZvHBRIvRpghD4sYmcgqzNKSZ+I3YGckleDHr+J1RvT/O8hlAB7hg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9012
X-OriginatorOrg: intel.com

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IExva3Rpb25vdiwgQWxla3Nh
bmRyIDxhbGVrc2FuZHIubG9rdGlvbm92QGludGVsLmNvbT4NCj4gU2VudDogVGh1cnNkYXksIE5v
dmVtYmVyIDE5LCAyMDI2IDE6MTEgUE0NCj4gVG86IERvbWluaWsuRHZvcmFrQGVjb24ubXVuaS5j
ejsgaW50ZWwtd2lyZWQtbGFuQGxpc3RzLm9zdW9zbC5vcmcNCj4gQ2M6IG5ldGRldkB2Z2VyLmtl
cm5lbC5vcmc7IEZpamFsa293c2tpLCBNYWNpZWoNCj4gPG1hY2llai5maWphbGtvd3NraUBpbnRl
bC5jb20+OyBOZ3V5ZW4sIEFudGhvbnkgTA0KPiA8YW50aG9ueS5sLm5ndXllbkBpbnRlbC5jb20+
OyBLaXRzemVsLCBQcnplbXlzbGF3DQo+IDxwcnplbXlzbGF3LmtpdHN6ZWxAaW50ZWwuY29tPjsg
TG9iYWtpbiwgQWxla3NhbmRlcg0KPiA8YWxla3NhbmRlci5sb2Jha2luQGludGVsLmNvbT47IE1p
Y2hhbCBLdWJpYWsgPG1pY2hhbC5rdWJpYWtAaW50ZWwuY29tPjsNCj4gc3RhYmxlQHZnZXIua2Vy
bmVsLm9yZw0KPiBTdWJqZWN0OiBSRTogW1BBVENIIGl3bC1uZXQgdjJdIGljZTogZml4IFJ4IGJ5
dGUgYWNjb3VudGluZyBmb3IgZHJvcHBlZCBYRFANCj4gZnJhbWVzDQo+IA0KPiANCj4gDQo+ID4g
LS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gPiBGcm9tOiBEb21pbmlrIER2b8WZw6FrIHZp
YSBCNCBSZWxheQ0KPiA+IDxkZXZudWxsK0RvbWluaWsuRHZvcmFrLmVjb24ubXVuaS5jekBrZXJu
ZWwub3JnPg0KPiA+IFNlbnQ6IE1vbmRheSwgTm92ZW1iZXIgOSwgMjAyNiA5OjI0IEFNDQo+ID4g
VG86IGludGVsLXdpcmVkLWxhbkBsaXN0cy5vc3Vvc2wub3JnDQo+ID4gQ2M6IG5ldGRldkB2Z2Vy
Lmtlcm5lbC5vcmc7IEZpamFsa293c2tpLCBNYWNpZWoNCj4gPiA8bWFjaWVqLmZpamFsa293c2tp
QGludGVsLmNvbT47IE5ndXllbiwgQW50aG9ueSBMDQo+ID4gPGFudGhvbnkubC5uZ3V5ZW5AaW50
ZWwuY29tPjsgS2l0c3plbCwgUHJ6ZW15c2xhdw0KPiA+IDxwcnplbXlzbGF3LmtpdHN6ZWxAaW50
ZWwuY29tPjsgTG9iYWtpbiwgQWxla3NhbmRlcg0KPiA+IDxhbGVrc2FuZGVyLmxvYmFraW5AaW50
ZWwuY29tPjsgTWljaGFsIEt1Ymlhaw0KPiA+IDxtaWNoYWwua3ViaWFrQGludGVsLmNvbT47IHN0
YWJsZUB2Z2VyLmtlcm5lbC5vcmc7IERvbWluaWsgRHZvxZnDoWsNCj4gPiA8RG9taW5pay5Edm9y
YWtAZWNvbi5tdW5pLmN6Pg0KPiA+IFN1YmplY3Q6IFtQQVRDSCBpd2wtbmV0IHYyXSBpY2U6IGZp
eCBSeCBieXRlIGFjY291bnRpbmcgZm9yIGRyb3BwZWQNCj4gPiBYRFAgZnJhbWVzDQo+ID4NCj4g
PiBGcm9tOiBEb21pbmlrIER2b8WZw6FrIDxEb21pbmlrLkR2b3Jha0BlY29uLm11bmkuY3o+DQo+
ID4NCj4gPiBTaW5jZSB0aGUgUnggcGF0aCB3YXMgY29udmVydGVkIHRvIHBhZ2UgcG9vbCBhbmQg
bGliZXRoLCBpY2VfcnVuX3hkcCgpDQo+ID4gcmV0dXJucyB0aGUgYnVmZmVyIGl0c2VsZiB2aWEg
bGliZXRoX3hkcF9yZXR1cm5fYnVmZigpIG9uIFhEUF9EUk9QLA0KPiA+IFhEUF9BQk9SVEVEIGFu
ZCBvbiBhIGZhaWxlZCBYRFBfVFggb3IgWERQX1JFRElSRUNULiBUaGF0IGhlbHBlciBhbHNvDQo+
ID4gc2V0cyB4ZHAtPmRhdGEgdG8gTlVMTC4gaWNlX2NsZWFuX3J4X2lycSgpIHRoZW4gY2FsbHMN
Cj4gPiB4ZHBfZ2V0X2J1ZmZfbGVuKCkgb24gdGhlIHNhbWUgYnVmZmVyIHRvIHVwZGF0ZSB0aGUg
UnggYnl0ZSBjb3VudGVyLA0KPiA+IHdoaWNoIGV2YWx1YXRlcw0KPiA+IHhkcC0+ZGF0YV9lbmQg
LSBOVUxMIGFuZCBhZGRzIHRoZSBsb3cgMzIgYml0cyBvZiBhIGtlcm5lbCBhZGRyZXNzIHRvDQo+
ID4gdGhlIHJpbmcncyBieXRlIGNvdW50ZXIgZm9yIGV2ZXJ5IHN1Y2ggZnJhbWUuIEZvciBtdWx0
aS1idWZmZXIgZnJhbWVzDQo+ID4gaXQgd291bGQgYWxzbyByZWFkIHNrYl9zaGFyZWRfaW5mbyBm
cm9tIGEgcGFnZSB0aGF0IGhhcyBhbHJlYWR5IGJlZW4NCj4gPiByZXR1cm5lZCB0byB0aGUgcGFn
ZSBwb29sLg0KPiA+DQo+ID4gT24gYW4gRTgxMCB3aXRoIGFuIFhEUCBibG9ja2xpc3QgYXR0YWNo
ZWQgdG8gYW4gODAyLjNhZCBib25kLCB0aGlzDQo+ID4gc2hvd3MgdXAgYXMganVtcHMgb2YgdXAg
dG8gNCBHaUIgaW4gdGhlIHBlci1xdWV1ZSBhbmQgbmV0ZGV2IHJ4X2J5dGVzDQo+ID4gY291bnRl
cnMsIG9uZSBwZXIgZHJvcHBlZCBwYWNrZXQsIHdoaWxlIHRoZSBwYWNrZXQgY291bnRlcnMgYW5k
IHRoZQ0KPiA+IGhhcmR3YXJlIGJ5dGUgY291bnRlciAocnhfYnl0ZXMubmljKSBzdGF5IGNvcnJl
Y3QuIFRoZSBib2d1cyB2YWx1ZXMNCj4gPiBhcmUgYWxzbyBleHBvc2VkIHRvIHVucHJpdmlsZWdl
ZCB1c2VycyB0aHJvdWdoIHRoZSBuZXRkZXYgc3RhdGlzdGljcy4NCj4gPg0KPiA+IENvdW50IHRo
ZSBmcmFtZSBsZW5ndGggb25jZSwgYmVmb3JlIHJ1bm5pbmcgdGhlIFhEUCBwcm9ncmFtLCBhbmQg
dXNlDQo+ID4gaXQgZm9yIHRoZSBieXRlIGNvdW50ZXIgb24gZXZlcnkgcGF0aDsgdGhpcyBhbHNv
IGRyb3BzIHRoZSBkdXBsaWNhdGUNCj4gPiBza2ItPmxlbiBhY2NvdW50aW5nIHRoYXQgdGhlIFhE
UF9QQVNTIHBhdGggZGlkIGFmdGVyd2FyZHMuIFRoZSBmcmFtZQ0KPiA+IGxlbmd0aCBhcyByZWNl
aXZlZCBpcyBjb3VudGVkLCByYXRoZXIgdGhhbiB0aGUgbGVuZ3RoIGFmdGVyIGEgcG9zc2libGUN
Cj4gPiBicGZfeGRwX2FkanVzdF9oZWFkKCkvYnBmX3hkcF9hZGp1c3RfdGFpbCgpLg0KPiA+DQo+
ID4gVGhlIHByb2JsZW0gd2FzIHRyYWNrZWQgZG93biBhbmQgdGhpcyBmaXggd3JpdHRlbiB3aXRo
IHRoZSBoZWxwIG9mDQo+ID4gQ2xhdWRlIE9wdXMgNS41IChBbnRocm9waWMpLCB3b3JraW5nIGZy
b20gbmV0ZGV2IGFuZCBldGh0b29sIGNvdW50ZXJzDQo+ID4gY29sbGVjdGVkIG9uIHRoZSBhZmZl
Y3RlZCBzeXN0ZW0gYW5kIGZyb20gdGhlIGRyaXZlciBzb3VyY2UuDQo+ID4NCj4gPiBUZXN0ZWQg
b24gYW4gRTgxMC1YWFYgKDcuMC4xNCBrZXJuZWwsIHNhbWUgY29kZSBhcyBjdXJyZW50IG1hc3Rl
cikNCj4gPiB3aXRoIGFuIFhEUCBibG9ja2xpc3QgYXR0YWNoZWQgdG8gYW4gODAyLjNhZCBib25k
OiB3aXRob3V0IHRoZSBmaXgsDQo+ID4gZWFjaCBkcm9wcGVkIHBhY2tldCBhZGRlZCBhYm91dCAy
LjUgR0IgdG8gcnhfcXVldWVfTl9ieXRlczsgd2l0aCB0aGUNCj4gPiBmaXgsIDQwIGRyb3BwZWQg
cGFja2V0cyBwcm9kdWNlZCBubyBzdWNoIGp1bXBzLg0KPiA+DQo+ID4gRml4ZXM6IDkzZjUzZGI5
ZjlkYyAoImljZTogc3dpdGNoIHRvIFBhZ2UgUG9vbCIpDQo+ID4gQ2M6IHN0YWJsZUB2Z2VyLmtl
cm5lbC5vcmcgIyA2LjE4LngNCj4gPiBMaW5rOg0KPiA+DQo+IGh0dHBzOi8vbG9yZS5rZXJuZWwu
b3JnL25ldGRldi9EQjdQUjAzTUI0NjAxNThCOTBBNjREMDI1OTYyNjcwRTBEDQo+IDU3NzJADQo+
ID4gREIgN1BSMDNNQjQ2MDEuZXVycHJkMDMucHJvZC5vdXRsb29rLmNvbS8NCj4gPiBTaWduZWQt
b2ZmLWJ5OiBEb21pbmlrIER2b8WZw6FrIDxEb21pbmlrLkR2b3Jha0BlY29uLm11bmkuY3o+DQo+
ID4gLS0tDQo+ID4gQmFzZWQgb24gdGhlIHN0YWJsZSB2Ny4wLjE0IHRyZWUsIHdoaWNoIGlzIHdo
YXQgdGhlIGFmZmVjdGVkIGJveCBydW5zOw0KPiA+IHRoZSBjaGFuZ2VkIGNvZGUgaXMgaWRlbnRp
Y2FsIGluIGN1cnJlbnQgbWFzdGVyLiBUZXN0ZWQgb24gdGhhdCBib3gNCj4gPiB3aXRoIHRoZSBm
aXhlZCBtb2R1bGUgYnVpbHQgYWdhaW5zdCB0aGUgNy4wLjE0LTI2LXB2ZSBoZWFkZXJzLg0KPiA+
IC0tLQ0KPiA+IENoYW5nZXMgaW4gdjI6DQo+ID4gLSBBY2NvdW50IGZvciBSeCBieXRlcyBhbmQg
cGFja2V0cyBvbmNlLCBiZWZvcmUgaWNlX3J1bl94ZHAoKSwgYW5kIGRyb3ANCj4gPiAgIHRoZSBz
ZXBhcmF0ZSBza2ItPmxlbiBhY2NvdW50aW5nIG9uIHRoZSBYRFBfUEFTUyBwYXRoIChPbGVrKS4N
Cj4gPiAtIEFkZCBDYzogc3RhYmxlIHdpdGggdGhlIG1pbmltdW0gYWZmZWN0ZWQgdmVyc2lvbiAo
T2xlaykuDQo+ID4gLS0tDQo+ID4gIGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2Vf
dHhyeC5jIHwgMTUgKysrKysrKy0tLS0tLS0tDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCA3IGluc2Vy
dGlvbnMoKyksIDggZGVsZXRpb25zKC0pDQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9u
ZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV90eHJ4LmMNCj4gPiBiL2RyaXZlcnMvbmV0L2V0aGVy
bmV0L2ludGVsL2ljZS9pY2VfdHhyeC5jDQo+ID4gaW5kZXgNCj4gPg0KPiA0Y2ExYTA2MDIzMDdk
MDc2MTUzZjc3NjcxZThjOWE2ZmY0ZjhkZDI4Li44ZTRjZGE5YTM0YjY3M2E2YzVhNzUNCj4gZTVh
YTc0OQ0KPiA+IDJjDQo+ID4gMThiYjBmM2YxOSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL25l
dC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX3R4cnguYw0KPiA+ICsrKyBiL2RyaXZlcnMvbmV0L2V0
aGVybmV0L2ludGVsL2ljZS9pY2VfdHhyeC5jDQo+ID4gQEAgLTEwMjgsMTQgKzEwMjgsMTkgQEAg
c3RhdGljIGludCBpY2VfY2xlYW5fcnhfaXJxKHN0cnVjdCBpY2VfcnhfcmluZw0KPiA+ICpyeF9y
aW5nLCBpbnQgYnVkZ2V0KQ0KPiA+ICAJCWlmIChpY2VfaXNfbm9uX2VvcChyeF9yaW5nLCByeF9k
ZXNjKSB8fCB1bmxpa2VseSgheGRwLQ0KPiA+ID5kYXRhKSkNCj4gPiAgCQkJY29udGludWU7DQo+
ID4NCj4gPiArCQkvKiBBY2NvdW50IGZvciBSeCBieXRlcyBoZXJlLCBiZWZvcmUgaWNlX3J1bl94
ZHAoKSBtYXkNCj4gPiBmcmVlIHRoZQ0KPiA+ICsJCSAqIGJ1ZmZlciBhbmQgY2xlYXIgeGRwLT5k
YXRhOyB0aGUgWERQIGFuZCBza2IgcGF0aHMgc2hhcmUNCj4gPiB0aGUNCj4gPiArCQkgKiBzYW1l
IGxlbmd0aC4NCj4gPiArCQkgKi8NCj4gPiArCQl0b3RhbF9yeF9ieXRlcyArPSB4ZHBfZ2V0X2J1
ZmZfbGVuKCZ4ZHAtPmJhc2UpOw0KPiA+ICsJCXRvdGFsX3J4X3BrdHMrKzsNCj4gPiArDQo+ID4g
IAkJeGRwX3ZlcmRpY3QgPSBpY2VfcnVuX3hkcChyeF9yaW5nLCB4ZHAsIHhkcF9wcm9nLCB4ZHBf
cmluZywNCj4gPiByeF9kZXNjKTsNCj4gPiAgCQlpZiAoeGRwX3ZlcmRpY3QgPT0gSUNFX1hEUF9Q
QVNTKQ0KPiA+ICAJCQlnb3RvIGNvbnN0cnVjdF9za2I7DQo+ID4NCj4gPiAgCQlpZiAoeGRwX3Zl
cmRpY3QgJiAoSUNFX1hEUF9UWCB8IElDRV9YRFBfUkVESVIpKQ0KPiA+ICAJCQl4ZHBfeG1pdCB8
PSB4ZHBfdmVyZGljdDsNCj4gPiAtCQl0b3RhbF9yeF9ieXRlcyArPSB4ZHBfZ2V0X2J1ZmZfbGVu
KCZ4ZHAtPmJhc2UpOw0KPiA+IC0JCXRvdGFsX3J4X3BrdHMrKzsNCj4gPg0KPiA+ICAJCXhkcC0+
ZGF0YSA9IE5VTEw7DQo+ID4gIAkJY29udGludWU7DQo+ID4gQEAgLTEwNTMsMTggKzEwNTgsMTIg
QEAgc3RhdGljIGludCBpY2VfY2xlYW5fcnhfaXJxKHN0cnVjdCBpY2VfcnhfcmluZw0KPiA+ICpy
eF9yaW5nLCBpbnQgYnVkZ2V0KQ0KPiA+DQo+ID4gIAkJdmxhbl90Y2kgPSBpY2VfZ2V0X3ZsYW5f
dGNpKHJ4X2Rlc2MpOw0KPiA+DQo+ID4gLQkJLyogcHJvYmFibHkgYSBsaXR0bGUgc2tld2VkIGR1
ZSB0byByZW1vdmluZyBDUkMgKi8NCj4gPiAtCQl0b3RhbF9yeF9ieXRlcyArPSBza2ItPmxlbjsN
Cj4gPiAtDQo+ID4gIAkJLyogcG9wdWxhdGUgY2hlY2tzdW0sIFZMQU4sIGFuZCBwcm90b2NvbCAq
Lw0KPiA+ICAJCWljZV9wcm9jZXNzX3NrYl9maWVsZHMocnhfcmluZywgcnhfZGVzYywgc2tiKTsN
Cj4gPg0KPiA+ICAJCWljZV90cmFjZShjbGVhbl9yeF9pcnFfaW5kaWNhdGUsIHJ4X3JpbmcsIHJ4
X2Rlc2MsIHNrYik7DQo+ID4gIAkJLyogc2VuZCBjb21wbGV0ZWQgc2tiIHVwIHRoZSBzdGFjayAq
Lw0KPiA+ICAJCWljZV9yZWNlaXZlX3NrYihyeF9yaW5nLCBza2IsIHZsYW5fdGNpKTsNCj4gPiAt
DQo+ID4gLQkJLyogdXBkYXRlIGJ1ZGdldCBhY2NvdW50aW5nICovDQo+ID4gLQkJdG90YWxfcnhf
cGt0cysrOw0KPiA+ICAJfQ0KPiA+DQo+ID4gIAlyeF9yaW5nLT5uZXh0X3RvX2NsZWFuID0gbnRj
Ow0KPiA+DQo+ID4gLS0tDQo+ID4gYmFzZS1jb21taXQ6IDQ1OGM2MDc5ZmMxZDQxZDU2NGMzNzY3
OWM4YWNlMDJjZDgzZWU4MTcNCj4gPiBjaGFuZ2UtaWQ6IDIwMjYxMTA1LWljZS14ZHAtcngtYnl0
ZXMtNGFjYTRhYzBlMmMyDQo+ID4NCj4gPiBCZXN0IHJlZ2FyZHMsDQo+ID4gLS0NCj4gPiBEb21p
bmlrIER2b8WZw6FrIDxEb21pbmlrLkR2b3Jha0BlY29uLm11bmkuY3o+DQo+ID4NCj4gDQo+IFJl
dmlld2VkLWJ5OiBBbGVrc2FuZHIgTG9rdGlvbm92IDxhbGVrc2FuZHIubG9rdGlvbm92QGludGVs
LmNvbT4NCg0KVGVzdGVkLWJ5OiBQYXRyeWsgSG9sZGEgPHBhdHJ5ay5ob2xkYUBpbnRlbC5jb20+
wqANCg0KDQo=
