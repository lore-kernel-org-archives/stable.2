Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798026031;
	b=0FiBP67cJvyHtJz3BetTc159MdeIMCuvu83zyU6tX9ylGhkmb/6lZG7n0jQbqaZXc+H1
	 IPdkujOC8fKyVQJ1IKJkCa6sk2pkOtXX/AeIZYZC8S7tP633mrYr7dwo8jKB7nnX6yjDh
	 QwF1O7ndRdoQhawrJo5YTd9heODqJDbr3qHDJPVNUjwq9HsTJSpHEBOKlxYTxmFMeeIi+
	 HDtLndTTe0RF76tepMD+I6ZDyRDmkMT3gfAS5J3jUaPgqiDf6Mn1uEavXkQ2i1afF3ZG+
	 zJ9xkZKl3yvKi6y+2UnZ3V3Szk3+0DUGNUdOk0nI/E2uyOFFGNemtwJlZh+XpPor0aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026031;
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
	bh=SAhRUzfHKq3DtpKnuHYpFWsFnzhkJBrfcMUkQ0iQWAw=;
	b=e3ZhuM3a5E9yHo1/TQOxZlzXYT61QRX+jxCcDJ0Mvk/V1rKQXT4+EaUEUSJCn9tcU2HJ
	 qY1wKe9P6lunmnRR9LT+0IOswkvA4K1eIYdoNZ47p2Zrq4VN/lTS/AI0kUUvE6ppumsYK
	 6hmzMQvgR5s0/q6D3Dky1dcbGIxIjEnzcQIPNi+kxtuKsRux3o89YYNO6qUXrpOZpG4aX
	 R2xhF4Aa3xdfK5usqG+q5YSPO7qC3/hrVpj470waplA5U19fXp08sJe36+3NSRtKsPcCE
	 H5cGABeEv85AMGpyGU/1Vc18InqyJ6NoJ+bMad0raBwN4Opv5hFtvIcnWZRAeuDnpPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GXhRxqpf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF5C606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GXhRxqpf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798026031; x=1829562031;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=SAhRUzfHKq3DtpKnuHYpFWsFnzhkJBrfcMUkQ0iQWAw=;
  b=GXhRxqpft4/lSA/gce91lQasxwsX0p9kCW2CzotkHJXxg8FJ2qIpL+ic
   L7Rmn2g4CKzD/htCvmpZi1kmNI9Q32e2NNrujdm8uncDwDb3G+bxB3Gbd
   yx0uCbmex/Lcv91iLpBVPg87ILJ9mYjZTW6zpJw6qmGdJo70U9Bl8bq23
   qEydXr1KfsVUEfv8/S9QB3yNun860aItQjUIqK4S6J7lKeIuQORGPaY2M
   7VskEs4sc4OTIdRI+pfiwraI6zGSe1viVKieGoz1ZcvjAPTAsG6CTKGMO
   sbUpMYJA1Ftz12BiyHaVx5keacRaBnU47WJ0L83vZG/+ygSUB8IAaMvNC
   Q==;
X-CSE-ConnectionGUID: OBTVAwB7T1eVLzOgifyT/A==
X-CSE-MsgGUID: D6Dr16ulSHqpIL8Z6URiZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7046177"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7046177"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 03:40:31 -0800
X-CSE-ConnectionGUID: ftInIUgMRNK2QI/iHb+Dpw==
X-CSE-MsgGUID: 2FE1ONyWRY6HLoKecmk/sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19974835"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 03:40:30 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 03:40:29 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 03:40:29 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.19)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 03:40:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vsB3QZDVjDhuUZaAmcNJ+VV6dhHvWU8uuKWFMF9pF/5kdkhuOth3OuVQL3PizjQSn0NU3gW+D+0lcqlvYBsozHKyPQRzqmW+/D7JNOqPzzUoqVwYgmZiWv/fw+278X+M9XUtejo/1WnWEAXXnwbd5UrpOaoj49HtaQDmWw+BfurnhCFrIDPnOXt7KwWYYe0apoomsqzHdz1ji0PN1dm/mmdhN4SxVrKzel4QSazzB/wFExYSU6GLe/NfajuZU891UtS2xA6b8fAhWztVRtVi1mPkp2oEkoK/485TcCoFXeGVRTNIVtp1VPsvGa7MI9skXMTrYIBxV7um5vwcECpOAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SAhRUzfHKq3DtpKnuHYpFWsFnzhkJBrfcMUkQ0iQWAw=;
 b=k7/3IoOsdf1tb9x4CD1gUKC1UUXPxT5CGZq08KN1cuMnzOAFQpIdrTUYYoaoZWBIS4FpH281gFn9LLh8LP7+1bRk0gFIa9SBIIOM568/534hMylPcV0H92421or9tDUnXfYy+m1if2Yq0EyhPdz7FTJO/TO8nIOQQBLAI/DmAMs69Bz/gPE9a5xiCYLCHqVbTT3Umz1jrY8w8SBU83otl3xSwNqCggn31V38v95FGd5VdYi53qVccgdcRng5Tht4+zm6BMRbRQCmgujq4CyVpCrmMUgcbugTbTmI+ziJyCnZulLnMJcYEMfwDsniXzMkHFXO1adqEoN0E5xODvF1WQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 DS6PR11MB495485.namprd11.prod.outlook.com (2603:10b6:8:46a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 11:40:27 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 11:40:27 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"antiani100@gmail.com" <antiani100@gmail.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, "jani.nikula@linux.intel.com"
	<jani.nikula@linux.intel.com>
Subject: Re: [PATCH v3] drm/i915/psr: Add quirk to override PSR setup time on
 Dell XPS 15 9520
Thread-Topic: [PATCH v3] drm/i915/psr: Add quirk to override PSR setup time on
 Dell XPS 15 9520
Thread-Index: AQHdkY3CyX7SEdi6Hku/sFXrx3tvM7dqgbGA
Date: Wed, 23 Dec 2026 11:40:27 +0000
Message-ID: <07936516da47cc59375c58ad86dc12d3a3c1cc7f.camel@intel.com>
References: <20261221-xps9520-psr-setup-time-v3-1-7e9a47e21eb1@gmail.com>
In-Reply-To: <20261221-xps9520-psr-setup-time-v3-1-7e9a47e21eb1@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|DS6PR11MB495485:EE_
x-ms-office365-filtering-correlation-id: 5a4d76c9-083a-4ea8-3e2c-08df60e98a47
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|10067099003|261028144727099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022105027099003|6133799003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: 4O2Ygl+T6ZfyvRZjafJ46V1gVc/LwwWywLUEFZQeM8FU5bkV/1Xtp8IsP5/Xt1YYaG8x5KqrRuHhF/WC6XHFsPZxsMKSRNEoC2NWI0dOoasUXrfGx2u6SsS3xsJUjPg5fSIG4bpNoYnYjVYzvamtVy3jpG7yNkvorZMerz0FeKOw+eQ3eJNapGYtA0z1qS43KPb4BOK1eKAVB3UhntrlnXafD3ydZVWtQPfHsWg/LD6xMi70WGOHjGLubaxDZWRORlk1yyzFKqNPh4IaSddTcFanXq+1QUCUHI/gkEWbUEeVTpLsH9l++yKGjxwlE4z3M/SyhsnLA0HtA/1vR6RcucrZKPdimZyUny/nKQH+lHfLfIw92jEImE+pLGkn3wypX8/rIfmt7vnCyQMAIUUDlR3t8jKZDiHuJrD14gk4vJzQq6YTBKmAwDeFIz5So6PtqvowKt5kQea0Gty0IQIaQ6jccZMHAkCLoeYEpQfS55yKFdV0H4Ot4Ci4t6ekVvnuXV08M74eKdEN9MU8PwHNgsAKNJoRvl65kv8U0Px5tIx5BuT/8zof2PY9qpJCt/9t9lrWjKmyAffb7Uaft7vM1Gb++5b5Jmmz+JnlWlvHox/1+YD8JNzgWn7rIYDk6uYFpVy85ZsxLiu5U0YXDCh9bc+h9qm6ELMclQkCoTnAj/E=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6019.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZldiSS9mMTFLRS9CcHlFNVZvQUJjR2s2a2w5MUNFWktHVGNKMDMvajFPZ3Mr?=
 =?utf-8?B?eVRsY3hWN25OUXcxcUh1cEx1UlgwM1NYcmVkd05oU2hhU1F4b1hoa2V3Y1Fk?=
 =?utf-8?B?N1U0ODZ3azdud2phdDVlQSsxd2ZUWVIzZ0s4WUpiOGM1NnJnOWNzdmJucmh3?=
 =?utf-8?B?ZXR3NUI3NHZEaUxuUS93SWVSb1BPNFZqTlhiSGpFUVZuRUQ1UlNtcXRpaTNY?=
 =?utf-8?B?aHphWFUrUVZKcnNpRTZWRXpxTEpVRUloazhJV0FMWGh2M2JQcWo5NjRDamFw?=
 =?utf-8?B?NGdEZy83K25sZmMwZGZTcjBDZXlVMU4xV1hhKzNWd3dUejdKTEo5NktrcitM?=
 =?utf-8?B?bnhLUmpFc0o2bmpEM2poVGgrMjU0ak9DQmc5SXV5L08xUzVmOHRsMU1XR0Z2?=
 =?utf-8?B?ZWRDUFVTQ0g3K0JpQXZrbnJmNmZqdDloZ25Rc2M1eG5ITE1idGVxSXNZeUZB?=
 =?utf-8?B?WWlTYlhQTlAxc2VsKzltNUV5TUJCVTVlbkc3QVZEMFpzUi9Pd1lVVVhUK2pT?=
 =?utf-8?B?MSsvaGsxT1pSQ1htNWdtUm9ERDRtRHRReVVaOVo4UkZYcFFGSFlYZnduZ3pC?=
 =?utf-8?B?dStPR2tHYmp4c09iVXg2RmtrL2FoWkJnY0dVQ05ocEU0a3o4NUQzTFBGMkcx?=
 =?utf-8?B?MDJTa3hZQ3BBM1dvNHpvN3F4M2UwanZxdzZIbHlxazNSaEpsYnUyOGtTdjc2?=
 =?utf-8?B?Z01qanQrSHFjcDZUbjBOU1RkMjRsUFZnQzRnSGhkUjgxVFBuajNzcXlJeWZ0?=
 =?utf-8?B?dmQ1QUJsdGIwMDMybzJxcWtpU2RaTXpFcVVuZnRVR0IrVjFYMS9NTzNxdjNa?=
 =?utf-8?B?ZWxnbVZmcWNCRmNIZDFHOEkvUDlZL3lhMFJ5OUFVQ1oyY0hhTU45MUZ1RWVm?=
 =?utf-8?B?WjFmSk5KbkZXL08wYUtleFV3Y0RveC9lS0NoTnpITE5sbWFJdThnd0JMbGJU?=
 =?utf-8?B?ZEhmNURpR1pQRTdkNjZvNnQ2UzZidVVGYStVRlFnaThYVU9SNTlJV2prU29L?=
 =?utf-8?B?RWdLb1d2UkxvNUxLMkR4eE4vbEQ0dGJQYkJoWE05QlNTdnE0dTFhK25mM0ZX?=
 =?utf-8?B?TGIxVTBsMmdUNFBmSHVvUHBxZitDTmowY3JlZTF2Nk5HY3RlRk9xWHZZUGRL?=
 =?utf-8?B?ZUgxT2Y3QXhlUFkrZGhCTjhQNm1UR0wrbjIwaXJGWkxYS3FqcjZQaktpdFJs?=
 =?utf-8?B?V01aY2xvWXFTRmNRcUJicW9VRXFaKzA5WHBmRkpwZnNOWnpCMHM2WVc4WE5E?=
 =?utf-8?B?SmIzbDBjZGNoN2RVQjZpOWtTT2lsWFdaSHJ5WWg5MEYyV0VLUjUrWityUXAr?=
 =?utf-8?B?Q0EyWUc5T0sxRHJNb2Z1Z2orc0dwSHF6UFZzZWo0a3RnZzZLMTdxdzNnLzY5?=
 =?utf-8?B?bjJkVnRjL2ZHOWp0OXRWb1JoRTJsRG9MU3pHbGRkMjU1aEE5eVpHUGVCaUdi?=
 =?utf-8?B?N1BSQXdZT3pTUmNmNEFSaWJyTmJPMkMwMExWZTFOTlBxZjhsVXRLYjJ0Y1Nu?=
 =?utf-8?B?REJRK3ZOdnBXTlRqbmtoMktzQjZEU3NhZmd6MFJMaGgreHNQOVM1WmpQZHRX?=
 =?utf-8?B?elhMN0U3a09ZUnBqMk5DdVcvbmpPb28xTWozTXlLRmRTUER2SzNaUFZTM012?=
 =?utf-8?B?dFI1RUo3YVltcmxEYnBNTk4wQnkwMWltR0FwcnhiUlFaSWVYdURVeDF0YmRD?=
 =?utf-8?B?SnVvekFuanA5UTNlT3hPRWllMHJxQlY3RkE5M1ZGdGZSV3pDS3pMTWgraVFC?=
 =?utf-8?B?Zmhoa0JaK3duaXNjQlRNbjNpSzY2eWlBR1ZnanNlMkZEU2JETllwL3VHTmwy?=
 =?utf-8?B?OVg0Z1U2ODRaUVBobnRYQlZrVHBoM2lvZ25vMHVkaXVEZXhJVVJnSVUydEtL?=
 =?utf-8?B?akNaVzNpZlhhVjM2dm5yK2lYanZITHdjY2N1QmhKMERQTkRhRUs2cEVnNmxn?=
 =?utf-8?B?NUYvQ0xoUFpFaXBTZlFuYzN4Vll6eUNoNHRkTVlkVlFNMUZOSnhHaVU5TkRM?=
 =?utf-8?B?THk0QjBwZUZBeElwMWhWUE1RcGI0eU12YlNLUW94M2lDWEUvVmlRMmd5cmRn?=
 =?utf-8?B?RzhQUTcxdEFVRjN2ajVlS2lDNnpuUWl3T0NjTGw3YUVZRG0vb1pMYzZTNkZ1?=
 =?utf-8?B?amh4ejQ5WUR5SkxhVlBiZWFzbmpWeVdmUWtmd2FBQ1JjVnFJSS90SHlaaXlZ?=
 =?utf-8?B?S3pPb2k3N1dWUlg5MVc4RFhNNkxTaVB1RlRtS3dlM20xOEpBWHBjKzVxTFFU?=
 =?utf-8?B?b1V5MXZnbTBqdkthWEJSeFNZSG8ydmVYWCtGR2FXc1lEb2VObCsydVJjVERo?=
 =?utf-8?B?QTJhQ0l0WGVDcTk0c1JtT0dDanpyTVF2RnU1YUFSQXNNSlpUT3djZ3RIYXln?=
 =?utf-8?Q?b6l0UMH4umXcX+N8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <DF82F5836AA4A049B96864A11E892FB7@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: W+nQi+tmDG/k/Y7l3dgtDvbAhxXBwMacB3CVXdKHBXWdnBy0LUfTa7XwQ6DEB87+5/Rq/Df+Ztn7lMXGn9/KfP/iC7QLWOm/sno4kwCUjgV0gKpOR2u/BNAFR2Q2tAhVkXUN02tWREC+VhOzYf67rOf8bPTniDqpF/xGbFjSv6SQVhj/7H1XID8gUmb8+SJmUmOFecLLsz5EgnVbRzUBCm+6X/8Z+xPLoHWgoT2b3DjLFzqg9eQiTwG3hXab/Ke0Ft3RT1w8AIImAgr7NR3zZlNiEnDvlXRWTnhXWeXB4Pz23KWoKWXBg4pWe8PWseJCnSzafNQoiXzhy67zcLSfjQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a4d76c9-083a-4ea8-3e2c-08df60e98a47
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 11:40:27.3415
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eYkzT3pDCvr3dV/vjhZ7r/URMBKC5bRq+QCJDpNOGzulvAwUlPdMezoIGqiWFCQlwvTgF5/7dH+b+ruGaNermA3bCSfuVcFqpC3uHMMh7+Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB495485
X-OriginatorOrg: intel.com

T24gTW9uLCAyMDI2LTEyLTIxIGF0IDEyOjU2IC0wODAwLCBBbmkgQWdnYXJ3YWwgdmlhIEI0IFJl
bGF5IHdyb3RlOg0KPiBGcm9tOiBBbmkgQWdnYXJ3YWwgPGFudGlhbmkxMDBAZ21haWwuY29tPg0K
PiANCj4gVGhlIFNhbXN1bmcgT0xFRCBwYW5lbCAoRURJRCBTREMgMHg0MTRkLCBzaW5rIE9VSSBi
YTo0MTo1OSkgaW4gdGhlDQo+IERlbGwgWFBTIDE1IDk1MjAgcmVwb3J0cyBhIFBTUiBzZXR1cCB0
aW1lIG9mIDMzMCB1czogRFBDRCAweDA3MSBiaXRzDQo+IDM6MSBhcmUgMDAwYiwgdGhlIGRlZmF1
bHQgZW5jb2RpbmcuIEl0cyBvbmx5IG1vZGUsIDM0NTZ4MjE2MEA2MCB3aXRoDQo+IGENCj4gNTI4
LjE5IE1IeiBwaXhlbCBjbG9jaywgaHRvdGFsIDQwMTYgYW5kIHZ0b3RhbCAyMTkyLCBoYXMgYSAz
MiBsaW5lDQo+IHZlcnRpY2FsIGJsYW5rIG9mIGFib3V0IDI0MyB1cy4gaW50ZWxfcHNyX2VudHJ5
X3NldHVwX2ZyYW1lcygpDQo+IHRoZXJlZm9yZSByZWplY3RzIFBTUiBvbiB0aGlzIEFETC1QIG1h
Y2hpbmU6DQo+IA0KPiDCoCBQU1IgY29uZGl0aW9uIGZhaWxlZDogUFNSIHNldHVwIHRpbWUgKDMz
MCB1cykgdG9vIGxvbmcNCj4gDQo+IHNvIHRoZSBwYW5lbCBuZXZlciBnZXRzIFBTUiwgREM1L0RD
NiBhcmUgbmV2ZXIgZW50ZXJlZCBhbmQgdGhlDQo+IHBhY2thZ2UNCj4gZG9lcyBub3QgZ28gYmVs
b3cgUEMzIHdpdGggdGhlIHBhbmVsIG9uLg0KPiANCj4gSW50ZWwncyBXaW5kb3dzIGRyaXZlciBv
dmVycmlkZXMgdGhlIFBTUjEgc2V0dXAgdGltZSBmb3IgdGhpcyBwYW5lbA0KPiB0bw0KPiAyMjAg
dXMuIEl0cyByZWdpc3RyeSBrZXkgb24gdGhpcyBtYWNoaW5lIChkcml2ZXIgMzIuMC4xMDEuNjg4
MSwgSU5GDQo+IHNlY3Rpb24gaUFETFBEX3cxMV9EUywgbWF0Y2hlZCBvbg0KPiBQQ0lcVkVOXzgw
ODYmREVWXzQ2QTYmU1VCU1lTXzBCMTkxMDI4KQ0KPiBjb250YWlucw0KPiANCj4gwqAgIlBzcjFT
ZXR1cFRpbWVfNEM4MzRENDEwMDAwMDAwMDAwMDAiPWR3b3JkOjAwMDAwMDAyDQo+IA0KPiB3aGVy
ZSA0QzgzNEQ0MSBpcyB0aGUgcGFuZWwncyBFRElEIG1hbnVmYWN0dXJlciBhbmQgcHJvZHVjdCBJ
RCAoU0RDDQo+IDB4NDE0ZCkgYW5kIHRoZSB2YWx1ZSAyIG1lYW5zIDIyMCB1cy4gVGhlIG90aGVy
IHBhbmVsIGNob2ljZSBmb3IgdGhlDQo+IFhQUyAxNSA5NTIwIChTSFAgMHgxNTE2KSBkaWQgbm90
IGhhdmUgdGhpcyBlbnRyeS4NCj4gDQo+IEFkZCBhIERQQ0QgcXVpcmsgZm9yIHRoaXMgbWFjaGlu
ZSBhbmQgcGFuZWwgdGhhdCBkb2VzIHRoZSBzYW1lLiAyMjANCj4gdXMNCj4gaXMgMjkgbGluZXMg
aW4gdGhpcyBtb2RlLCB3aGljaCBmaXRzIHRoZSB2YmxhbmssIHNvIFBTUjEgZ2V0cw0KPiBlbmFi
bGVkLg0KPiBUaGUgc2luayBlbnRlcnMgc2VsZiByZWZyZXNoIG9uIGEgc3RhdGljIHNjcmVlbiwg
bm8gUFNSIGF1eCBvciBzaW5rDQo+IGVycm9ycyB3ZXJlIHNlZW4sIGFuZCBpZGxlIHBhY2thZ2Ug
Qy1zdGF0ZSByZXNpZGVuY3kgbW92ZXMgZnJvbQ0KPiBQQzIvUEMzDQo+IHRvIFBDNiBhbmQgUEM4
Lg0KPiANCj4gQ2xvc2VzOiBodHRwczovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvZHJtL2k5MTUv
a2VybmVsLy0vaXNzdWVzLzE3OTQzDQo+IENjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnDQo+IFNp
Z25lZC1vZmYtYnk6IEFuaSBBZ2dhcndhbCA8YW50aWFuaTEwMEBnbWFpbC5jb20+DQoNClBhdGNo
IGxvb2tzIGdvb2QgdG8gbWUuIEZvciBzb21lIHJlYXNvbiBpdCBpcyBub3QgdmlzaWJsZSBpbiBQ
YXRjaHdvcmsNCm9yIGluIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3N0YWJsZS8/dD0yMDI2MTIy
MjA4MTYxNi4gWW91IHByZXZpb3VzDQp2ZXJzaW9ucyBhcmUgdGhlcmUuIEFueXdheXM6DQoNClJl
dmlld2VkLWJ5OiBKb3VuaSBIw7ZnYW5kZXIgPGpvdW5pLmhvZ2FuZGVyQGludGVsLmNvbT4NCg0K
V2Ugc3RpbGwgbmVlZCBDSSByZXN1bHRzIGJlZm9yZSBtZXJnaW5nIHRoaXMuDQoNCkJSLA0KSm91
bmkgSMO2Z2FuZGVyDQoNCj4gLS0tDQo+IFRlc3RlZCB3aXRoIHYzIGJhY2twb3J0ZWQgdG8gNi4x
OC42NCBvbiB0aGUgWFBTIDE1IDk1MjA6IHRoZSBxdWlyaw0KPiBhcHBsaWVzLCBQU1IxIGlzIGVu
YWJsZWQgYW5kIHRoZSBzaW5rIHN0YXlzIGluIFNSREVOVCBvbiBhIHN0aWxsDQo+IHNjcmVlbi4g
VHdvIDYwIHMgaWRsZSBydW5zIG9uIGJhdHRlcnkgc3BlbnQgYWJvdXQgMjAgJSBpbiBQQzYgYW5k
DQo+IDUyLTU1ICUgaW4gUEM4LCB3aXRoIG5vIFBTUiwgYXV4IG9yIHVuZGVycnVuIGVycm9ycyBp
biB0aGUgbG9nLiB2MSwNCj4gd2hpY2ggc2tpcHBlZCB0aGUgc2V0dXAgdGltZSBjaGVjayBpbnN0
ZWFkLCB3YXMgbXkgZGFpbHkga2VybmVsIGZyb20NCj4gTm92IDI0IHdpdGggbm8gZGlzcGxheSBw
cm9ibGVtcy4gQnVpbGQtdGVzdGVkIHdpdGggVz0xIG9uDQo+IGRybS1pbnRlbC1uZXh0IGZvciBp
OTE1IGFuZCB4ZS4NCj4gLS0tDQo+IENoYW5nZXMgaW4gdjM6DQo+IC0gT3ZlcnJpZGUgdGhlIHNl
dHVwIHRpbWUgdG8gMjIwIHVzLCBhcyB0aGUgV2luZG93cyBkcml2ZXIgZG9lcywNCj4gwqAgaW5z
dGVhZCBvZiBza2lwcGluZyB0aGUgc2V0dXAgdGltZSBjaGVjayAoSm91bmkpDQo+IC0gRHJvcCB0
aGUgZGlzcGxheSB2ZXJzaW9uIGNoZWNrIChKb3VuaSkNCj4gLSBSZW5hbWUgdGhlIHF1aXJrIHRv
IFFVSVJLX1BTUl9TRVRVUF9USU1FXzIyMFVTIGFuZCByZXdvcmQgdGhlDQo+IMKgIGNvbW1pdCBt
ZXNzYWdlIHRvIG1hdGNoIHRoZSBjb2RlDQo+IC0gTGluayB0byB2MjoNCj4gaHR0cHM6Ly9wYXRj
aC5tc2dpZC5saW5rLzIwMjYxMjIwLXhwczk1MjAtcHNyLXNldHVwLXRpbWUtdjItMS0wOTZhNmRh
ODcwMjdAZ21haWwuY29tDQo+IA0KPiBDaGFuZ2VzIGluIHYyOg0KPiAtIEtlZXAgb25seSB0aGUg
cXVpcmsgY2hlY2sgaW4gaW50ZWxfcHNyLmM7IG1vdmUgdGhlIGRpc3BsYXkgdmVyc2lvbg0KPiDC
oCBjaGVjayBhbmQgaXRzIGNvbW1lbnQgaW50byBxdWlya19pZ25vcmVfcHNyX3NldHVwX3RpbWUo
KSAoSmFuaSkNCj4gLSBOb3RlIGluIHRoZSBjb21taXQgbWVzc2FnZSBhbmQgYSBjb2RlIGNvbW1l
bnQgdGhhdCBJbnRlbCdzIFdpbmRvd3MNCj4gwqAgZHJpdmVyIGFsc28gb3ZlcnJpZGVzIHRoZSBQ
U1IxIHNldHVwIHRpbWUgZm9yIHRoaXMgcGFuZWwgKEpvdW5pKQ0KPiAtIFJlYmFzZSBvbiBkcm0t
aW50ZWwtbmV4dA0KPiAtIExpbmsgdG8gdjE6DQo+IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8y
MDI2MTEyNy14cHM5NTIwLXBzci1zZXR1cC10aW1lLXYxLTEtNjkyYzE3ODU5MzAxQGdtYWlsLmNv
bQ0KPiAtLS0NCj4gwqBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jwqDC
oMKgIHzCoCAzICsrKw0KPiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVp
cmtzLmMgfCAyMA0KPiArKysrKysrKysrKysrKysrKysrKw0KPiDCoGRyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmggfMKgIDEgKw0KPiDCoDMgZmlsZXMgY2hhbmdlZCwg
MjQgaW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX3Bzci5jDQo+IGluZGV4IDZjNjhkNjNhMi4uZjQyYmFhZDEzIDEwMDY0NA0KPiAtLS0gYS9k
cml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+ICsrKyBiL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gQEAgLTEzNDAsNiArMTM0MCw5IEBA
IHN0YXRpYyBpbnQgaW50ZWxfcHNyX2VudHJ5X3NldHVwX2ZyYW1lcyhzdHJ1Y3QNCj4gaW50ZWxf
ZHAgKmludGVsX2RwLA0KPiDCoAlpbnQgcHNyX3NldHVwX3RpbWUgPSBkcm1fZHBfcHNyX3NldHVw
X3RpbWUoY29ubmVjdG9yLQ0KPiA+ZHAucHNyX2NhcHMuZHBjZCk7DQo+IMKgCWludCBlbnRyeV9z
ZXR1cF9mcmFtZXMgPSAwOw0KPiDCoA0KPiArCWlmIChpbnRlbF9oYXNfZHBjZF9xdWlyayhpbnRl
bF9kcCwNCj4gUVVJUktfUFNSX1NFVFVQX1RJTUVfMjIwVVMpKQ0KPiArCQlwc3Jfc2V0dXBfdGlt
ZSA9IDIyMDsNCj4gKw0KPiDCoAlpZiAocHNyX3NldHVwX3RpbWUgPCAwKSB7DQo+IMKgCQlkcm1f
ZGJnX2ttcyhkaXNwbGF5LT5kcm0sDQo+IMKgCQkJwqDCoMKgICJQU1IgY29uZGl0aW9uIGZhaWxl
ZDogSW52YWxpZCBQU1Igc2V0dXANCj4gdGltZSAoMHglMDJ4KVxuIiwNCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmMNCj4gYi9kcml2ZXJz
L2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3F1aXJrcy5jDQo+IGluZGV4IGVjM2E3OWM4Ny4u
MDM5MjY4YTRmIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX3F1aXJrcy5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
cXVpcmtzLmMNCj4gQEAgLTk0LDYgKzk0LDE0IEBAIHN0YXRpYyB2b2lkIHF1aXJrX2Rpc2FibGVf
ZWRwX3BhbmVsX3JlcGxheShzdHJ1Y3QNCj4gaW50ZWxfZHAgKmludGVsX2RwKQ0KPiDCoAlkcm1f
aW5mbyhkaXNwbGF5LT5kcm0sICJBcHBseWluZyBkaXNhYmxlIFBhbmVsIFJlcGxheQ0KPiBxdWly
a1xuIik7DQo+IMKgfQ0KPiDCoA0KPiArc3RhdGljIHZvaWQgcXVpcmtfcHNyX3NldHVwX3RpbWVf
MjIwdXMoc3RydWN0IGludGVsX2RwICppbnRlbF9kcCkNCj4gK3sNCj4gKwlzdHJ1Y3QgaW50ZWxf
ZGlzcGxheSAqZGlzcGxheSA9IHRvX2ludGVsX2Rpc3BsYXkoaW50ZWxfZHApOw0KPiArDQo+ICsJ
aW50ZWxfc2V0X2RwY2RfcXVpcmsoaW50ZWxfZHAsIFFVSVJLX1BTUl9TRVRVUF9USU1FXzIyMFVT
KTsNCj4gKwlkcm1faW5mbyhkaXNwbGF5LT5kcm0sICJBcHBseWluZyAyMjAgdXMgUFNSIHNldHVw
IHRpbWUNCj4gcXVpcmtcbiIpOw0KPiArfQ0KPiArDQo+IMKgc3RhdGljIHZvaWQgcXVpcmtfZGlz
YWJsZV9wc3IyKHN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5KQ0KPiDCoHsNCj4gwqAJaW50
ZWxfc2V0X3F1aXJrKGRpc3BsYXksIFFVSVJLX0RJU0FCTEVfUFNSMik7DQo+IEBAIC0zMDMsNiAr
MzExLDE4IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgaW50ZWxfZHBjZF9xdWlyaw0KPiBpbnRlbF9k
cGNkX3F1aXJrc1tdID0gew0KPiDCoAkJLnNpbmtfb3VpID0gU0lOS19PVUkoMHgwMCwgMHgyMiwg
MHhiOSksDQo+IMKgCQkuaG9vayA9IHF1aXJrX2Rpc2FibGVfZWRwX3BhbmVsX3JlcGxheSwNCj4g
wqAJfSwNCj4gKwkvKg0KPiArCSAqIERlbGwgWFBTIDE1IDk1MjAgd2l0aCB0aGUgMy41SyBPTEVE
IHBhbmVsLiBUaGUgcGFuZWwNCj4gcmVwb3J0cyBhIFBTUg0KPiArCSAqIHNldHVwIHRpbWUgb2Yg
MzMwIHVzLiBJbnRlbCdzIFdpbmRvd3MgZHJpdmVyIGFsc28NCj4gb3ZlcnJpZGVzIGl0IHRvDQo+
ICsJICogMjIwIHVzLg0KPiArCSAqLw0KPiArCXsNCj4gKwkJLmRldmljZSA9IDB4NDZhNiwNCj4g
KwkJLnN1YnN5c3RlbV92ZW5kb3IgPSAweDEwMjgsDQo+ICsJCS5zdWJzeXN0ZW1fZGV2aWNlID0g
MHgwYjE5LA0KPiArCQkuc2lua19vdWkgPSBTSU5LX09VSSgweGJhLCAweDQxLCAweDU5KSwNCj4g
KwkJLmhvb2sgPSBxdWlya19wc3Jfc2V0dXBfdGltZV8yMjB1cywNCj4gKwl9LA0KPiDCoAkvKiBE
ZWxsIFhQUyAxNiBEQTE2MjYwICovDQo+IMKgCXsNCj4gwqAJCS5kZXZpY2UgPSBERVZJQ0VfSURf
QU5ZLA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9x
dWlya3MuaA0KPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmgN
Cj4gaW5kZXggYzY0ZDBmYzM5Li44NTU3NmUyMTggMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcXVpcmtzLmgNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJt
L2k5MTUvZGlzcGxheS9pbnRlbF9xdWlya3MuaA0KPiBAQCAtMjUsNiArMjUsNyBAQCBlbnVtIGlu
dGVsX3F1aXJrX2lkIHsNCj4gwqAJUVVJUktfRElTQUJMRV9QU1IyLA0KPiDCoAlRVUlSS19FTkFC
TEVfRFBDRF9CQUNLTElHSFQsDQo+IMKgCVFVSVJLX0FMTE9XX0VEUF9KT0lORVIsDQo+ICsJUVVJ
UktfUFNSX1NFVFVQX1RJTUVfMjIwVVMsDQo+IMKgfTsNCj4gwqANCj4gwqB2b2lkIGludGVsX2lu
aXRfcXVpcmtzKHN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5KTsNCj4gDQo+IC0tLQ0KPiBi
YXNlLWNvbW1pdDogY2M1MjNiMGI5YTUwYTI5Y2RlZmIyM2I1MWE1Mzg1MGRmNGRlZjRlOQ0KPiBj
aGFuZ2UtaWQ6IDIwMjYxMTI0LXhwczk1MjAtcHNyLXNldHVwLXRpbWUtYzI0ZDM1MTJjZjJiDQo+
IA0KPiBCZXN0IHJlZ2FyZHMsDQo+IC0twqAgDQo+IEFuaSBBZ2dhcndhbCA8YW50aWFuaTEwMEBn
bWFpbC5jb20+DQo+IA0K
