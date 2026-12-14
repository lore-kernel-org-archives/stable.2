Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229276;
	b=F1J9F6tkkk+nnW9x8gAxfKelIRvuMVOfEdqV0S0CzNn72LMu9bHxmt7oLpHrjA27wOCG
	 C7PHBQciELk9l/QR44aH6Um0deyEG7g5vwD7oaG88iL56iy/NP9HqbmKcSN4Zm9JsvgfF
	 s8VcOJP50JgrFfQG+1EPenDG/eG216+jp2FeD0U5KSXDotvLwlIZ+OrWrehU1T7b8nj+d
	 Ir3NF+1igU4/ZdfjC+w3zLzataZY121I4X6Q8OAEGciT/r6Rja8eik3F4bj6TZWJdHiyC
	 IkR+jEjHaeIkWZpUmlbQgbTJ7EVuh/Lmr390uJhUq7iXxWezWLT9OQZGEINJw3X9fRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229276;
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
	bh=Hm7/F+OqlfGQwkfUbj2QZw0DM7oQhSXUE7bVbX6LWgM=;
	b=jPd6HL45sAGCTlkEwlDJuDfueTHDptXr1z24/AooR9tV1En96668RP7BEWnr9w44hgCG
	 R5p8TvHNWWdAo1nUG+Oun7PbfU3eJBq3uL29Z8+Z5kh6Ds8SVvGMoK2lytdMUIoE9Uhbp
	 1EOnPJyAwaibVxD1BHPQnIUF+p5Wo+DhqJZpn9uEkUssB6oV/UkDEI6xGph7Ljc57r8Zn
	 JKoDCoFveWUbX1prU2DykTVA4IedtyaJv8pzJMpDG4yaz9bKQooxqf0o6zoero2+QCGAx
	 8AxuQ15Pm0jjv+9wI7X1n8OJB2MGbPdxaS/NWHLJWxhfKBhp0KNNxhBG2yVwde0563w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ejEtXKjs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E4D7606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E4D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ejEtXKjs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797229275; x=1828765275;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Hm7/F+OqlfGQwkfUbj2QZw0DM7oQhSXUE7bVbX6LWgM=;
  b=ejEtXKjsZrpDSYXoGo4P9ELZusSW6uYqUAe8tpiZZ+iM6b5HvzGW4cfF
   es7+6/+UgmVqTGAG/SadrJGIlaXMIK3FESj0aLWlNje8V/ws48LKKF8Pj
   VETcAimbZWB/o7S0Y+b+aGPMswN9m3qDYlRwy/GLoqxvHSeO80szill12
   jC2UtZ4Kk3fI/fP7RWslwbdvaNfsFqU4lcTts25Lq5RXJS+jhKtJXLnhh
   Vowhr1VfRUF5grguOaNtSrNivTg0C6FH4ZKbNEjfiQQwxunz3APXknDnP
   5CcN8Oo3yVAyJBZOSRhtAlvYvzM5x1F0uKrCLQviYnTm6qhzQVfFnG7Jt
   w==;
X-CSE-ConnectionGUID: zpXJaSMARU2RkXA50e+Vbg==
X-CSE-MsgGUID: LqNNaEwrRe2/PAy44bf7sw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6164474"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6164474"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 22:21:15 -0800
X-CSE-ConnectionGUID: sprJc2C6Qka5wK03CWkY+Q==
X-CSE-MsgGUID: bie8V2r2QG6S0nAjhbtEkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16557011"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 22:21:15 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 22:21:14 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 22:21:14 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.43) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:21:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OQZ5Z6xdohsVtDH3du2C9qUEPlZw5ceBUI/rQ+RUaecw9q0cFRROvZ9Zuip8O4N7Ol55XCH7WAhJl25vTfRJcq9teZEVm+uEQ9dxuO4D3Xn37wuGZIzXp5sNC+TQR5RKMeP4h2fR8qZ4n0D97GXRIPr+CeiSOcnNRItrHIAD+2kmY91U/Ki8BN3oIsgOkusIZb26yRQepQ6669cKkuh12ZuBwZ6Z/rO1h4X3CCj9Z4Z/Uie0bZ5cLD3HJpMaNgdZhiXMOSL63OUzfhyBuLCtyrYNl4+NSjvmlA/tWd3IlM/69dHjmVthnZwMq4gyoDQN8FYoTNVknO3l0uJ9BLxicg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Hm7/F+OqlfGQwkfUbj2QZw0DM7oQhSXUE7bVbX6LWgM=;
 b=w7N0igLo7EhabZi7FL1emqUjTFQmh81ts7d+AcyGLAfY1I2i4smVME0ob3pArD+ZoazbOFuuSkda1t3gIw4wQ+o1AbtDPWuLQAuwtOHf8nX3W0ig2TvuOPugJ0uORhS0gYGtboc0FS4+hHll3Hnj3guxS8SgVqPu/vhB74nWkWo6VpUtYFbzm6r0qUGjxAWmmINd2VWkcN6uwPiKyJuiFtKJDrfQb/GaqCej8DzCGbkeUbxivZwsoZvJisYIEWXnn1TeIrl4H7II6DQfCka2UYSaJftPXdy8SoimBqjSapp22Kb2Hjyq/tpauYlsyyotJtr91Pn9ao2EktDxIpyQgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by SAWPR11MB9923.namprd11.prod.outlook.com (2603:10b6:806:54e::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 06:21:05 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 06:21:05 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: Andrew Kellogg <kellogg@delmaradv.com>, "Srinivas, Vidya"
	<vidya.srinivas@intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>, Jani Nikula
	<jani.nikula@linux.intel.com>, "Lin, Charlton" <charlton.lin@intel.com>,
	"Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
Subject: RE: [PATCH v4 2/2] drm/i915/display: Disable pipe joiner on WCL
Thread-Topic: [PATCH v4 2/2] drm/i915/display: Disable pipe joiner on WCL
Thread-Index: AQHdZqv2OVH/O+J4D0ivVyFxItxH97dagDoAgAHWLdA=
Date: Mon, 14 Dec 2026 06:21:05 +0000
Message-ID: <BL1PR11MB5383BC0D18F8C27C963D9D74F4502@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261028070404.1913843-1-vidya.srinivas@intel.com>
 <20261028070404.1913843-3-vidya.srinivas@intel.com>
 <CALDVwUhZ5LLDDcFFUgciz5z5ESkmuj1MOk7bxMNwu2RanS9stg@mail.gmail.com>
In-Reply-To: <CALDVwUhZ5LLDDcFFUgciz5z5ESkmuj1MOk7bxMNwu2RanS9stg@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|SAWPR11MB9923:EE_
x-ms-office365-filtering-correlation-id: c6b4f6d8-3bef-454f-73c3-08df59aa6f53
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|6133799003|3023799007|38070700021|18002099003|22082099003|261028144727099003|261022105027099003|261102123227099003|261026140227099003|261021123027099003|261022075727099003|261021121427099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: ah6OzzEih+yLtbOAlOe8DkiWmCSGi5RVgbdRW59aomfKdttl/N1gnrQaxQ0+4MsXcmXQt3CAWppsXxSzc7gjE72TvAzSCHvplUmlmneNt6yIY9WMTP+gPELTysSbwoUBeOm8cCs+kS74qybOPK3wA9eqo4G0uUO9TtaraAonMsLFlX69LmxQ90QJikLGTqfU57ij+Mx9rYgJWuDvxff9T8faQEVDiC4C/J5j4uh0fpEdJHPBhdKFrPsNWsl+fzacnn3yvlM0dP/f7BsKtlunBldcHfRbm7YrXR3VZDowVNndMlMZbi2pmPhBIw+C0z2JJ2z293Ouqhj48c3hYdOevPUcg5Mgv6ytrPWsofNxBOf4+KOj4d58hE2W7oQ3qWMTpWIZNBN3mBeMSmn+EKJMvZa9pM8Re/7Qp1adjYHYZsXnwnc+mpOu6aJ49Spd2i0gzGswrzpigrUYjzMYW2hSe4gLqQr/lfaAghe2baQl8/lESnSMSoneytaWfOV8yuw3LlnIjsPtJaNPgCnYzdgmk49bv5RUm4hidjllD90PeWpsJvuSS6fb7I6V0MYGjchazo9yIbfiiVG9ChNBAOwR+LZYsmDLE+GkKkSzcxUSR3hOA7lKXJnWUJu5U/u+WkXlN4SUZ6/VbKtJ/Xo4YKVUWFITRsDy6gG5UvO3l6MEjUzf0OZdt9WUgdFXH7SxPZzKcQa5mGFWdqBcX0ncH4yTwcK2VSSKm3CJducQdInLecU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR11MB5383.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?d0sxQURoRU5RellSdlJZcCtFQkFTcmF0UnZITElJTi83eENOeUxkZDdlS0o3?=
 =?utf-8?B?K0RhUmkyRTFSOHhDcVBWK1FKY25ralErekpYR3g4UzJWR1NqcWV1K2lnNCsx?=
 =?utf-8?B?QTE2QlpyY1grbVkvWHhZeXl0elhZcy84ZDBCSzgwNkRRS0pSQ2l0LzFIYjVG?=
 =?utf-8?B?cnl0RXIwZWZNM3dneTdicFpFUHRocXBOU2RLZWk1Q1BiZVdJeEJBS2dPZTFC?=
 =?utf-8?B?T3VVeEIzOHJ3aTVyWjZGWnV6cTh5YWk2RzE3M2lNbzRnV1pqbXVUOFN0NEdm?=
 =?utf-8?B?WWRuaG5yS2NUNGJKdFVycGl4cmcrKzZUU0hiU1B5WldhNTB4Tk1EajNQaUZN?=
 =?utf-8?B?c3lsb3IvdngxcVZXY3gvWU9aSDlpUnZRUFVPaldHYlBqanpqYVpyVm1wZWhr?=
 =?utf-8?B?M0h3ZytJa1lzcHdpRURmaEJWanhQZWV3YzEvTS9nNWVwNTI5Z20wSFBFQVZj?=
 =?utf-8?B?eHVKalRGMjMrSk1kbmVXbjEzZUhrdWtQbm41cTBsR3IzZlJKSDIwOWJhb1RZ?=
 =?utf-8?B?OEkrOWhwM3ZmOUdNRmhpcW1mZEtnU2JXdDdJazRyS0tuWUdHMDIrbGpVTmFs?=
 =?utf-8?B?TVlaRDRyR3BIaEpZS0VvRUd0REZWNU93Skx0RitzUURYd1kxa3pSaWVjUzhR?=
 =?utf-8?B?UW1sdVdMTlpmMkp1TGZSQ2xJSEZ0Tk9xb3crTElCbUViNmwxVjlqenU0a01a?=
 =?utf-8?B?aE9WMDM2alV2N1FBVTl6ZGZrREZ5c1p4SWVEM3lxL055Tmh4UEp4YWRkOXdo?=
 =?utf-8?B?TThtbktqOEVqbDBJWXdvNGN4Q1ZObWo0WFdacGY0S0VkalNiL1ptUzFmQ3N3?=
 =?utf-8?B?bHJaY214TUtZbEN6NWpnQ2Q3NkppN2pvZUp5WlBFeFlsNFRsVEYrQkJDdjFT?=
 =?utf-8?B?OTdwZ21QRSs1OUY1SmFLVDNwZDZMWGxqNFlYeGxXNGg0T1VmOXZLaTRsUEk5?=
 =?utf-8?B?R0l4d1ArWFJ6YUM5dkFHVXUrQUNWLytjMVQ2T2pTMnhUK1lBMEdENWJ2ZUZE?=
 =?utf-8?B?NVRqSGNpVXhaczVaZkVWTzRJem9Pc2xhQktKKzdEOHNZVU9uVEdVVytmTThn?=
 =?utf-8?B?czF1cVlZTmhYTVVNMDNwZFVRRWFYdERJaHFFeTEraG0yd0t6SVI2eHk2b0ZM?=
 =?utf-8?B?TFhLbE93c0o0dzZYM0tBRWMxbTBjbWlEZFBRcmR1bS9mZGI1V0dldWpWYldz?=
 =?utf-8?B?SmtrdGYvdHBwaFdWbTVuNkswZ2FTcUtYU3Q5V2dUd2tqcjdWK2ZJN202WEM1?=
 =?utf-8?B?amg1SFE3UENsVkpnajVrK0trZW9kdzcrWXhmdEJEa2RJeVV3d1JNVVlLbngy?=
 =?utf-8?B?ZEFrVGlRa2hFdEI1NmtxTkxEZnBUZHFKZmxBbFF1Mm8zeGFPNlp1c0J6VU0v?=
 =?utf-8?B?bWlkZmFROGJKUTJYcExZMjc5aEw2R2YxdURTUFl4TCtXR0gvdkpPSnNNdjZY?=
 =?utf-8?B?SjU5WHdBaWxFRk9CeVdKclVaTmFtcjlrT0FXTnhlTGhweno5ZG5JL1hlbkxI?=
 =?utf-8?B?ajE2N2VxMzBoOTlYNlAyNkU1UFRXV081T2JPcVU1M3pDa1dVYXY5cjlBYklM?=
 =?utf-8?B?TFJpeE0yTnFzb25rM0Q0Y0xHaWZodGtySWMwSDgrWlBLdFlqQlQvQkJBYWJo?=
 =?utf-8?B?eXMrY3VUSEU1bjZKLzNaL3dkQzBZdGtJd1F4TnVVYytMaEczRDIyL25OOWZ6?=
 =?utf-8?B?bGhaZTExNjlxRE8xSnN3aG15S0h1UytSQlRwT2psOWtYckt3azN6Y0JadzVi?=
 =?utf-8?B?M00xV3dLUVFsK3NPWWVHODZvekxMNjdqM29RRnBCWFBZZkVLL0hjVW5EVTVi?=
 =?utf-8?B?eVNoblpxZ21wTmUvdVpSNlRGU3RjZnkvSHdsK0JoampjelhBUzgvbFlFWlQz?=
 =?utf-8?B?aW9sbCs1ZUYxK2dhdCtlRTljNXRXSUVtUC9RbU9uQVFWT25FQi9hMkU2NWMy?=
 =?utf-8?B?WlVoejFhcEd0cTZ6T2lRdTRHKzVqSDBjTTE0NzNad0NGYTFzQWlJdlkrVG1E?=
 =?utf-8?B?bzZJTkdkOUJOdXByNXlwdHFzUWhLRzZrWFY1Q3A5VHYxVXBWOUJMK3dZL2wz?=
 =?utf-8?B?QjNIM2czRTlPM1F6WVl0QVFGVkxHaFJYc1cwZkgzSmhvdDJ4SVI1RmRLVWw1?=
 =?utf-8?B?dkN2aTIyTnJqbmpIVWduRVJzY0M1N3pPRURuSHNITDFEOXJiRjc3TWpKMito?=
 =?utf-8?B?Y09hN1NENzNOUUlBZ09WdVgydmd5dW1lUSt3UXBVNnhkd3VWMjU2S1lQUHJS?=
 =?utf-8?B?WVVqMHhQdmxNcUlVdUR5V3RxdWJ3Mk14Tmd1MnoranpTb0lrRmcrcC90NEZp?=
 =?utf-8?B?bGN2QjdwaHY2b25GYlB2OUc1SFd5ci9MbHJJYmVJeTlJU1kvOVo2dz09?=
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
X-Exchange-RoutingPolicyChecked: Lwwm35mirJoAYTpjNyof+Cfkt6HiQb5KVE0b/4lmEu6t+jPZzjzIxxCC/m0kf1MqfVilGJztYMOqfklHcy3I5s+if4vLCB6jymJPnc8jseM7rA7qSj4JxZJk21xI0nRM+nBwqdEL1BpYiLuEOlgnTh5XTiSeI91zuwl+1XLtI/rivI79vL4tWpXOf5weuy6xp7wn8eapfbO2CbdYdSWJ/hZYOcrPC6uoUcNePI4bQ7gH10dFvIW/zb+tajvi1KatO+P8jOy2bBxoxWgWEYuQd7gynzzynu/Ro4a5TBj08Nujl11srrvx0no0EzdjdBuXhOJP29M+1Aeg2Et+g0xdKg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6b4f6d8-3bef-454f-73c3-08df59aa6f53
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 06:21:05.5982
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ur4SyZTZlKsrxRd5XqDc4eLhCsda1AaSMt2XeX5iChIPQ4BVFK3R8AMHmYPH88G0513shyxXOk8OMLprUoDuqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9923
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQW5kcmV3IEtlbGxvZ2cg
PGtlbGxvZ2dAZGVsbWFyYWR2LmNvbT4NCj4gU2VudDogU3VuZGF5LCBEZWNlbWJlciAxMywgMjAy
NiA3OjM4IEFNDQo+IFRvOiBTcmluaXZhcywgVmlkeWEgPHZpZHlhLnNyaW5pdmFzQGludGVsLmNv
bT4NCj4gQ2M6IGludGVsLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGludGVsLXhlQGxpc3Rz
LmZyZWVkZXNrdG9wLm9yZzsNCj4gc3RhYmxlQHZnZXIua2VybmVsLm9yZzsgcmVncmVzc2lvbnNA
bGlzdHMubGludXguZGV2OyBTaGFua2FyLCBVbWENCj4gPHVtYS5zaGFua2FyQGludGVsLmNvbT47
IEphbmkgTmlrdWxhIDxqYW5pLm5pa3VsYUBsaW51eC5pbnRlbC5jb20+OyBMaW4sDQo+IENoYXJs
dG9uIDxjaGFybHRvbi5saW5AaW50ZWwuY29tPjsgQm9yYWgsIENoYWl0YW55YSBLdW1hcg0KPiA8
Y2hhaXRhbnlhLmt1bWFyLmJvcmFoQGludGVsLmNvbT4NCj4gU3ViamVjdDogUmU6IFtQQVRDSCB2
NCAyLzJdIGRybS9pOTE1L2Rpc3BsYXk6IERpc2FibGUgcGlwZSBqb2luZXIgb24gV0NMDQo+IA0K
PiBIaSBWaWR5YSwNCj4gDQo+IFRoaXMgcGF0Y2ggdG9vayBhd2F5IGRpc3BsYXkgbW9kZXMgdGhh
dCB3b3JrZWQgb24gNy4yIGZvciBhdCBsZWFzdCB0d28gb3duZXJzIG9mDQo+IHRoZSBEZWxsIFhQ
UyAxMyBEWDEzMjYwIChXaWxkY2F0IExha2UsIGJvYXJkIDA4NjVEOCksIHNvIEkgd2FudGVkIHRv
IHJlcG9ydCBpdA0KPiBoZXJlLg0KPiANCj4gTXkgc2V0dXAgaXMgYSA1MTIweDE0NDAgdWx0cmF3
aWRlIG9uIFVTQi1DIERQIGFsdCBtb2RlICgyIGxhbmVzIEhCUjMsIHRocm91Z2gNCj4gYSBkb2Nr
LCBEU0Mgb24pLiBPbiA3LjIuMTUgdGhlIGRyaXZlciBqb2lucyB0d28gcGlwZXMgYW5kIHRoZSBt
b25pdG9yIHJ1bnMgYXQgMTQ0DQo+IEh6IChhYm91dCAxMzA2IE1IeiBwaXhlbCBjbG9jayksIDEw
LWJpdC4gT24gNy4zLjYgZXZlcnkgbW9kZSBhYm92ZSB0aGUgc2luZ2xlLQ0KPiBwaXBlIGxpbWl0
IGlzIHJlamVjdGVkIHdpdGggQ0xPQ0tfSElHSCwgaW5jbHVkaW5nIDEyMCBIeiAoOTY2LjggTUh6
LCBqdXN0IG92ZXINCj4gdGhlIDk2MCBNSHogc2luZ2xlLXBpcGUgbWF4aW11bSksIGFuZCB0aGUg
ZGVza3RvcCBmYWxscyBiYWNrIHRvIDYwIEh6Lg0KPiANCj4gV2l0aCBvbmx5IHRoZSBpbnRlbF9k
cF9oYXNfam9pbmVyKCkgY2hhbmdlIHJldmVydGVkIG9uIDcuMy42LCAxNDQgSHogd29ya3MNCj4g
YWdhaW4uIEkgaGF2ZSB1c2VkIGl0IGRhaWx5IGZvciB0d28gd2Vla3MsIGluY2x1ZGluZyBkb2Nr
IHJlY29ubmVjdHMsIHdpdGggbm8NCj4gdW5kZXJydW5zIG9yIGNvcnJ1cHRpb24gdGhhdCBJIGhh
dmUgbm90aWNlZC4gVGhlIG9uZSBvZGRpdHkgaXMgYSBXQVJOIGluDQo+IHNuZF9oZGFfc3BkaWZf
Y3Rsc191bmFzc2lnbigpIGF0IGJvb3QgZnJvbSB0aGUgRFAgYXVkaW8gRUxEIHVwZGF0ZS4gSXQg
c2hvd3MgdXANCj4gb24gc3RvY2sgNy4yLjE1IHdpdGggdGhlIGpvaW5lciBhY3RpdmUgdG9vLCBu
b3Qgb25seSB3aXRoIHRoZSByZXZlcnQuDQo+IA0KPiBBIHNlY29uZCBvd25lciBvZiB0aGUgc2Ft
ZSBtb2RlbCByZXBvcnRlZCBhIHNpbWlsYXIgcmVzdWx0IG9uIGEgRGVsbA0KPiBVMjcyNVFFOiAz
ODQweDIxNjAgYXQgMTIwIEh6IHVzZWQgam9pbmVkIHBpcGVzIEIgYW5kIEMgd2l0aCBEU0Mgb24g
Ny4yLjE1LA0KPiB3YXMgcmVqZWN0ZWQgb24gNy4zLjYsIGFuZCBjYW1lIGJhY2sgd2l0aCBhIGpv
aW5lciBleGNlcHRpb24gZm9yIHRoaXMgbW9kZWw6DQo+IGh0dHBzOi8vZ2l0aHViLmNvbS9vbWFj
b20vb21hcmNoeS1wa2dzL3B1bGwvMzc4OA0KPiANCj4gVGhlIGNvbW1pdCBtZXNzYWdlIHNheXMg
am9pbmluZyBpcyBub3Qgc3VwcG9ydGVkIGFuZCBwb2ludHMgdG8gdGhlIGRvY3VtZW50ZWQNCj4g
NEs2MCBtYXhpbXVtLiBDb3VsZCB5b3Ugc2F5IHdoYXQgZ29lcyB3cm9uZyB3aGVuIHRoZSBqb2lu
ZXIgaXMgdXNlZCBvbiBXQ0w/DQo+IElzIGl0IGEgaGFyZHdhcmUgcHJvYmxlbSB0aGF0IHNvbWUg
Y29uZmlndXJhdGlvbnMgd2lsbCBoaXQgKHVuZGVycnVucywgaGFuZ3MsDQo+IHBvd2VyKSwgb3Ig
aXMgdGhlIG1vZGUganVzdCBub3QgdmFsaWRhdGVkPyBJZiBpdCBpcyB0aGUgbGF0dGVyLCB3b3Vs
ZCB5b3UgYWNjZXB0IGFuDQo+IG9wdC1pbiwgc3VjaCBhcyBhIHF1aXJrIGZvciBzeXN0ZW1zIGtu
b3duIHRvIHdvcmsgb3IgYSBtb2R1bGUgcGFyYW1ldGVyLCBpbnN0ZWFkDQo+IG9mIHJlamVjdGlu
ZyB0aGVzZSBtb2RlcyBmb3IgZXZlcnlvbmU/DQoNCkhpIEFuZHJldywNClllcywgdGhlIHJlY29t
bWVuZGVkIGxpbWl0IG9uIFdDTCBmcm9tIGhhcmR3YXJlIGlzIDRrQDYwLiBUaGUgbmVjZXNzYXJ5
IGNoZWNrIHdhcyBtaXNzZWQgaW4NCmRyaXZlciB3aGljaCBsZWQgdG8gYWNjZXB0aW5nIHRoZSBh
Ym92ZSBtb2Rlcy4gVGhlcmUgY291bGQgYmUgdW5kZXJydW5zIGluIGNlcnRhaW4gY29uZGl0aW9u
cyBkdWUgdG8NCmJhbmR3aWR0aCBhbmQgb3RoZXIgY29uc3RyYWludHMuIEhlbmNlLCBpdCBpcyBy
ZWNvbW1lbmRlZCB0byBwcnVuZSBtb2RlcyBiZXlvbmQgNGtANjAuDQoNClJlZ2FyZHMsDQpVbWEg
U2hhbmthcg0KDQo+IE9tYXJjaHksIHRoZSBkaXN0cmlidXRpb24gSSB1c2UsIHBsYW5zIHRvIGNh
cnJ5IGEgbW9kZWwtc3BlY2lmaWMgcXVpcmsgZm9yIG5vdywgYnV0IEkNCj4gd291bGQgcmF0aGVy
IHRoaXMgZ290IHNvcnRlZCBvdXQgdXBzdHJlYW0uDQo+IA0KPiBUaGFua3MsDQo+IEFuZHJldyBL
ZWxsb2dnDQo=
