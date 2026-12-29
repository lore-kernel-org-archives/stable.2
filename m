Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527183;
	b=ReRNuVZ+vcQJeK4nHA49dyg8YR3cgyEyEcdRjh+pg02DgPqd5SfhknF2TGUeVW8pO2tz
	 y4/Ec56xoKS08FO1Sk7D0vZtIGryBVzuIsR00Kup3b24x+QmqnsuLF9UFVWx0X593wmzM
	 72N1gh+4tDlam2xADfMgXcpgX7f6IPhM3BoDaj5ZLVjB2bjj6VowxinDDcbmcAvXQyhyn
	 HnzVzgiYJLtD6hcXVuUse6nYY3dWAGB7CGHS7BXiBImLKxmyYoFpJOv7Z5XrdKOHNXLAq
	 BWGvwTL3+8iV2gZilWlph5z0dNJ7nCx8WeB9TsK5pgBliUgYV1AEDs1YHQOyF9L7u2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527183;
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
	bh=Fi9hKjuYvcCDFMTKCcJ93/eQJhlVl8fW0ZRn2w0Yd04=;
	b=MrdEqn9iJKo/zCVml6jnbpvoLXFkaBbUJ22Uh3S+6ayCapBdeB+j/UDGJ1/kf+yXjy1H
	 2+yC3C8IPVKy2O4I6irKe2dDzr6pSkGNX1YKF7E+t+SMozDIiYik+hjl/zBinoF3vX9Uy
	 chwQStSsCHg5eHjnEgAe/thCp8pS5uDezbW3YyDFRI/jHtbJn+IVQhSLnfJEhjZYbjBVN
	 hmuolON+kMtS7Oc3WI5hQDAkhNoWXMFogGiPUQOi9C9wtMz7Ob2FYMtDnLPXwRz0yznEo
	 e5vIwAyteA9qwfBV5ye1wOKUk4uIKiIivO0sBYVJNnx8+qvUGfzs2LFd2nlKhl+4cZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c2coUYYG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049C8606A31F;
	Tue, 29 Dec 2026 06:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c2coUYYG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798527183; x=1830063183;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Fi9hKjuYvcCDFMTKCcJ93/eQJhlVl8fW0ZRn2w0Yd04=;
  b=c2coUYYGW3xEGg6rRtjD1J1AlEaovkHPnQ3AutyQYEM+NhvSI+JFTqkT
   APGP/hVTWhivwPKjhIrSItE2QQ7wFR2MBoP21l0a2x+lyO3gdc9jJ/slq
   lv2+EAvhN/+c/MSRpVsSgRd1MnawSCHpH8OEMn1HBniyJJ0V52sHhVTto
   Gpt9y/QJk87GT6eDUmQMH1nMN0fShlRq6EGX5USENb+ZYbE5pGGpDQY0T
   Opc6sfrb3rY8MAlEZv+5Xl1BlXK/m8Wu7skyBXvwbfrUmHiiVfhzmmayp
   uRP1y7ID/YMuXLwSD9T844zc4fRYmBdbaJsQKUbUMPHE0V6jIOjkKgTsb
   g==;
X-CSE-ConnectionGUID: AkOw7sksS0q07OaAx2pd7Q==
X-CSE-MsgGUID: /UeipR6zR/Sp/8W9BtUm1w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="1152097"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="1152097"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:53:02 -0800
X-CSE-ConnectionGUID: oU0p9NdDQJqzcjQ7C3YJCw==
X-CSE-MsgGUID: QR8GL9jXSIyVoAtEhnruEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20259176"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:53:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:53:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:53:01 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:53:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sFgmhkTf9oTsvoNUR460gwchXQ+1Z3ogrYLQg0EaPeQjQ0C4kbq8mNjmGHjqjZ3gKsRT2Lr9CF5hpoc7zSbw/9fO8gC4SyCYmTF19v1E02u/CSmO6ynEv1fT/GnyMYHv0rivpXbcO/xaJDtROmgZ15j9TWAHVl9YERSi0NY+cOz6DG4N+WUxP0PrJfhJv5JotJ7oxK+hpOTTx5hKfPUyeRWb1u1sMGf0c+TdSW6mIDe/krOGtVYQhZYU1Y+8i6ZvbGzN5o673S+XPEC9qb1l5DHDTjmYxrt2BZGwnOVenJTR1ZsPAEbYZz+OLx5cUYse9bQfc6EAmjPrN3icy1BPow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Fi9hKjuYvcCDFMTKCcJ93/eQJhlVl8fW0ZRn2w0Yd04=;
 b=oTD6FkIhrIH15MePX43ApeZHfU0pgmIZMqpo8LQvv/DVZ2McgISgHOAHChROJ3qLksmiO6SMo/Gy6Lsq46me9wiGVRkK4z72QEDOq7MuQVSN74k30tVz8R9iC+RpRLMbHgBXELJ3stQ+Uu4ASTu5u0pcu7wmokdYG67ZAcZjjY+AODEjBAwAjcfNGrr3b0vM3tmsO83ZifhXMtcJ971k4Hue3Eq1ucd5Lla+BooCIa3ssBD62VSY6JSkxrRdbq+va6wjmKZWUX/FmXcRLgzj1jZoeHxrA7hXIFunO1tGAaFSc6wkgWEfC46OiHsglBo5LvRW/4z2GJRWSFusfL/ruA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 (2603:10b6:208:626::22) by PH3PPF10FBEE80C.namprd11.prod.outlook.com
 (2603:10b6:518:1::d09) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 06:52:57 +0000
Received: from IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805]) by IA3PR11MB721313.namprd11.prod.outlook.com
 ([fe80::ece9:28d9:25bf:5805%6]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:52:57 +0000
From: "Korenblit, Miriam Rachel" <miriam.rachel.korenblit@intel.com>
To: Daniel Owens <dowens@arescorporation.com>, "johannes@sipsolutions.net"
	<johannes@sipsolutions.net>, "mirco.kober@intel.com" <mirco.kober@intel.com>,
	"linuxwifi@intel.com" <linuxwifi@intel.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] wifi: iwlwifi: dbg: fix integer overflow in
 iwl_dump_ini_mon_smem_get_size()
Thread-Topic: [PATCH] wifi: iwlwifi: dbg: fix integer overflow in
 iwl_dump_ini_mon_smem_get_size()
Thread-Index: Ad2Ur48m3WTCuLrSQL2H/9R4CzWsuQCsaYSw
Date: Tue, 29 Dec 2026 06:52:57 +0000
Message-ID: <IA3PR11MB7213134C2E139185ACDAA16062A321A@IA3PR11MB721313.namprd11.prod.outlook.com>
References: <PH1P110MB1363AE393E20066800578D18DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
In-Reply-To: <PH1P110MB1363AE393E20066800578D18DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB721313:EE_|PH3PPF10FBEE80C:EE_
x-ms-office365-filtering-correlation-id: 30b08876-18c7-4e14-4342-08df65785ee1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261022075727099003|261009223027099003|261102123227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info: vImCXIz2FJhnO1P1UP4FcaE5/uK9iHyhjlVEls3k+OqWeTejFzuMZY5zmpaNbk0NzEKbgBvVxqJSzC/KO2+hzJcAzq1oi8ABZwVEM6m8G6y2J01fzOEikQRz7HfMloy9cMstbrnHBdE8Lv7i80Rimj0ys1XiFc5zbejES+xPrliWU7n3yQD8jYLciyil2OcgAsKorrxU97e3UMumxYXNhSgLSythqYzGAvRelzi9Bj3/rI1PqVpoCu3hIdklQqisXlIEiq4AVb6ln0p4UqXnvlEmhxVUjfob/YKWntSNFBk9V5wehPuy/kn03g3uKleAIZQxjl8cfdnZ/qjgaeg4OeWkO9iU+qah+xeggJvIKkSVtGVYmiqXOKFq75fcZg7ts7gtVbJunqd/6e7M0McPhYwOTGXXYMrYyCJCS4duIyHK9esnC4fRiZD9evdmnOdhHo/ssByS4dsa1uLElr+HhqRQ/LjsfCbZPiL2kMJQn1U5P6213eB02oExnFpaZ7Bdarod+uSzr+UnuYUqo+yQWzDYX2KWdN4/UiqZGiAtLbNeILlYcm/vRQz92R0Nt2kNZ7i6A1uE9xxBErbXSZi+txNR5HF/Sqizb5plq2c3Oq6MZi/HHmAer+7RaaC3SWfxEAUCnD4uB94Uq6+MCNa3W2q6sYzNisbKuysGSnrPMnMv+4FIGlSY1FWSsMtbL8LhcUg+JfIbGft3SpLufqbYZaVgzb9eaDG5EVSxQdWZIAA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB721313.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261022075727099003)(261009223027099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dkhNOWdiemM1R3F0RzRCL0xOc3UwWDI0bzdESU1QUnZwL3pkMEEwUThTR3hu?=
 =?utf-8?B?c0ZreGZuSkZacEtNbk40SC81NnB6Ymxhd0xTc05XUUZnWXBmd2FiMUdHUHQ4?=
 =?utf-8?B?RVBEZ2tiNnExZ0JZOE9ZUFJtVGtpeW9tOVB3RnUvcFN1dnVCaEkyUnZ3NjZW?=
 =?utf-8?B?blNDckttYm1ZbWk3RHpNVWlZdzIyNGEzbWxRUXBWWG9ISzJqbjNuci94UTBY?=
 =?utf-8?B?eUoycDRaQ3JGMHh2c25RQVZ3bHo2akdQZDlKT0REL2dKR2xlYTA2bjVTWDFJ?=
 =?utf-8?B?a0tWQXJBNlN5NGJVNkROYXNGd3k2TmJhM3A0QlJnNWpsdkNxN2s3cjY4cldq?=
 =?utf-8?B?TTF2ZUMwQ2xCbGhuNTdoZGFseG5zSTd0dHZnbExmMGFKQ0srbW1Kd29vRnJN?=
 =?utf-8?B?TzdBaEJOS0lvQW5oUXFZeDhlVEdqQTJ6LzI2ajg0STNtZTBseUN6YTNvU0FG?=
 =?utf-8?B?bTdNaEREd2xkMmVmMEVjR0FSQlQwbFdOR25FYWVGRGwwY1JycWJFR3VsQkNv?=
 =?utf-8?B?RGRiSWs2eHdnQ0hWeXhTc2JUN011WGllUDJtelZ1R2FDSHNPSlhDNE1nN0g0?=
 =?utf-8?B?cXF2VVRFOEFyTUlvaVhSc1ZOUHFVT29pOEtiWGVtQ1VsdUFNVmRJRWk1QUNC?=
 =?utf-8?B?Y1psWW9wYXZrdjdzRmZWLzRQdWRWQ1ZKQjQ4WS9KdDBHSjlMRzBTQzE3bEFa?=
 =?utf-8?B?ZGxwN29NVnlkbTV4Y21yR2ZhR1BQc0xxQklHNkRYQmpETEhwZlNmSEZyMGFX?=
 =?utf-8?B?MStsRmJCWVFKU2FKMWR0RkpGMHlQeHlTUTlGaFd5QzdOVVNxdUdFWkIzMEhw?=
 =?utf-8?B?eW56VE9vVG13ckNmQTlwU0t2VzNEYmduZnBvRGEzcHRVOHlwZGV3ajZDb0RS?=
 =?utf-8?B?ZVIzMkJ2cWRZdHZHbGt4OC9VQTAzVEpRa2NQbUVJcVJpamJiOE5UMHpKT1U4?=
 =?utf-8?B?OURzOHZCVEc5cjY2QnBFVythYk5FRkY2SnFsWFZOV3BHTFlUQjVqd05YZXM2?=
 =?utf-8?B?Zml3MlcxTWVFWjROdjBIV2RHZ0dvL3VGY3dHVXdoU245cU13V3ZaOVNpVjJS?=
 =?utf-8?B?OFNTRUJuN09EQURXT1JjUndVNThxQldrVTNCN05SSk1vZHpscFMrQTB6QnNW?=
 =?utf-8?B?RHNKVXhEd0VBNjlGRERBVW5FTEtpWTl5U1R6blIwOWFaZnEwTGw5V1hWZGFW?=
 =?utf-8?B?Z3p1VmlpR1dhK1FiOVkvTkNuaENib0xNaWJJa3VQcFAxUjRhN1ZvaTlWckNm?=
 =?utf-8?B?QUJSZG5tZXlDODNMRmcvTkZ5VWNMWU94RXhua1BVck8vRTQweWQwK1lnUWM1?=
 =?utf-8?B?OG1TRytIdU1aMkRZZ041TStyaWhJcTJSREVWOGpIZ2VpYjlJZlN2REJjYXl3?=
 =?utf-8?B?S3dGQzFIZFIwZTZsM1NPQmlnUk4xWjV5TGVucURjdmlwWjF0WGVHdmFSY0lB?=
 =?utf-8?B?RUhjbjBaclJ0SDFpUk9kNTEySG1DbVhBa2F6N2NOSVk0SHo3K2NGVk03aE5t?=
 =?utf-8?B?MEJrRyt3aXNrMnFSRy9Zb1dyL1kvWlZvVXRFY2FJY0lJZWgrU0xYQ3JNUFI5?=
 =?utf-8?B?dUhtT05oOHZwZWdLSmhDNUZCZkFhY1VGUVJ6VHNtQTFYQVFKTG5mU2tmekV5?=
 =?utf-8?B?cGcxR1lDUHQ4ZGNMOVVpRWhhZHlFWmM0S2Q1RE1HWlNRT0pJWDdQc1FESHcw?=
 =?utf-8?B?SFVHMHJnM2FDNWx6R2Z3VnhwWkVWOWNSY2ViemVOdWsyZjA2ZkRERTA1OWdV?=
 =?utf-8?B?azlhejVzWFdFVXlVL0p3akd3bWFlZzNXWlpsN2FpbmY4QzcvWlN4Q2hTYzJH?=
 =?utf-8?B?Q21zS1ZYN054RHcxYXI3NG8rVE0xUjMrOXVPUWZtRWkxWkJDNHcvcXF1WE0v?=
 =?utf-8?B?M2RaOHNDZlJPdWRmenlFUkxvTDBIRmwvZU9PMTFndEViL1VZekQvS1lZZnRE?=
 =?utf-8?B?dEljRzFPUmlac3RPOU43VkVMbXUyZ3hpTDRzZk1SVXQyQ3NaOGRraUFUZG9O?=
 =?utf-8?B?MnZ3anJhNnR0akgvTVhvTDFuQ2VGeTVGKzNuYjhMUVpHdmtBaW9uL2ExdW1k?=
 =?utf-8?B?UnNTSlUrUTRzN3ZLRk9rVVcrbytDSnc4VEV3dGJ4cFVrZkxlR09TU0xKcXF6?=
 =?utf-8?B?L3kyK3l4cSszZk5HV2xyWGl6MTlwRSsxMURRbi9JaGhWYTdTRVlRY0E0MjV6?=
 =?utf-8?B?ck44OGJ6L1FPNjhmNkRUc3FsdjZPTmRNUFl2V0hkd3dPRlZtdHFiTGZhK1hP?=
 =?utf-8?B?N0dzelNaN21mb2c1d1FYSjN1TjNveGYremZxWVkvMlBZbHE5dGRzckJ4U2xS?=
 =?utf-8?B?bktFVHdIOXlvNjQwb3IzQmIrSzdtOXNWZGl3NG5HcmI0Qi9zd20zUGR4eUZQ?=
 =?utf-8?Q?ggK3S7fpbwzuIJMQ=3D?=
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
X-Exchange-RoutingPolicyChecked: EmRfp2XUeSUCaHf0AMgQyeckcg7/12creoZpBFrHkUz1mWCiEWyZL6dFitbgFQjmkp1fnlSVmZ41o9to6i33TBhkXsZNFmze7dXykZNnjAYqAnURjiEv0JGrFI5Of87hX9/51ovmKR0fo9cdybsX5ZKl0XF2XZRkgQoG64MfJgi7KDKmSACjv/uTknu62cDO2qdJraOv5B4x1zjxGUK1E7aABhCxM2LazNmWZ1H42HQVPjPYcHUin2Xs5/WiOBU3LgPwQKnKUd2oOZVkPJwbgJd1XUirPKTfRnBBnIQvTCUWMAlL45+khwNGFHn+W3o53WwZz3LqtRaeCf7gVR0+rg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB721313.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30b08876-18c7-4e14-4342-08df65785ee1
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 06:52:57.1755
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YcLOkg3r3adkySn7BDSvSmjl+BXHMykwgJsROjSrzeltoZNub2FItJxSamh1qbkMzBk7ZSq8S+RFckPddrRGEiinYq4W0anEJi43b4RAVdAy9oWdkESn0BxTm/+KtAUW
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF10FBEE80C
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRGFuaWVsIE93ZW5zIDxk
b3dlbnNAYXJlc2NvcnBvcmF0aW9uLmNvbT4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciAyNSwg
MjAyNiAxMDozNyBQTQ0KPiBUbzogam9oYW5uZXNAc2lwc29sdXRpb25zLm5ldDsgbWlyY28ua29i
ZXJAaW50ZWwuY29tOyBsaW51eHdpZmlAaW50ZWwuY29tDQo+IENjOiBsaW51eC13aXJlbGVzc0B2
Z2VyLmtlcm5lbC5vcmc7IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc7IGxpbnV4LQ0KPiBrZXJuZWxA
dmdlci5rZXJuZWwub3JnDQo+IFN1YmplY3Q6IFtQQVRDSF0gd2lmaTogaXdsd2lmaTogZGJnOiBm
aXggaW50ZWdlciBvdmVyZmxvdyBpbg0KPiBpd2xfZHVtcF9pbmlfbW9uX3NtZW1fZ2V0X3NpemUo
KQ0KPiANCj4gaXdsX2R1bXBfaW5pX21vbl9zbWVtX2dldF9zaXplKCkgcmVhZHMgcmVnLT5pbnRl
cm5hbF9idWZmZXIuc2l6ZSBmcm9tIGENCj4gZmlybXdhcmUgZGVidWcgVExWIGFuZCBhZGRzIHRo
ZSBzaXplcyBvZiBzdHJ1Y3QgaXdsX2Z3X2luaV9tb25pdG9yX2R1bXAgYW5kDQo+IHN0cnVjdCBp
d2xfZndfaW5pX2Vycm9yX2R1bXBfcmFuZ2UgdXNpbmcgdW5jaGVja2VkIDMyLWJpdCBhcml0aG1l
dGljLg0KPiANCj4gSWYgcmVnLT5pbnRlcm5hbF9idWZmZXIuc2l6ZSBpcyBuZWFyIFUzMl9NQVgs
IHRoZSBhZGRpdGlvbiB3cmFwcyB0byBhIHNtYWxsIHZhbHVlLA0KPiBjYXVzaW5nIGl3bF9kdW1w
X2luaV9tZW1fcHJlcCgpIHRvIHZ6YWxsb2MoKSBhbiB1bmRlcnNpemVkIGJ1ZmZlciBiZWZvcmUN
Cj4gaXdsX2R1bXBfaW5pX21vbl9zbWVtX2l0ZXIoKSBjb3BpZXMgdGhlIGZ1bGwgdW53cmFwcGVk
IGludGVybmFsX2J1ZmZlci5zaXplDQo+IGludG8gcmFuZ2UtPmRhdGEuDQo+IA0KPiBHdWFyZCB0
aGUgYWRkaXRpb24gaW4gaXdsX2R1bXBfaW5pX21vbl9zbWVtX2dldF9zaXplKCkgd2l0aA0KPiBj
aGVja19hZGRfb3ZlcmZsb3coKSwgcmV0dXJuaW5nIDAgb24gb3ZlcmZsb3cgdG8gbWF0Y2ggdGhl
IG90aGVyDQo+IGl3bF9kdW1wX2luaV8qX2dldF9zaXplKCkgaGVscGVycywgYW5kIHVzZSBzaXpl
X2FkZCgpIGZvciB0aGUgdnphbGxvYygpIHNpemUNCj4gY2FsY3VsYXRpb24gaW4gaXdsX2R1bXBf
aW5pX21lbV9wcmVwKCkgdG8gcHJldmVudCAzMi1iaXQgc2l6ZV90IHRydW5jYXRpb24uDQo+IA0K
PiBSZXBvcnRlZCBieSBEYW5pZWwgT3dlbnMgb2YgQVJFUywgUm9uIEVkZ2Vyc29uIG9mIEFtdHJ1
c3QsIENvcnkgRHVubiBvZg0KPiBDaXRpemVucyBCYW5rLCBMb2dhbiBDb3Vsc29uIG9mIFJTTQ0K
PiANCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gUmVwb3J0ZWQtYnk6IERhbmllbCBP
d2VucyA8ZG93ZW5zQGFyZXNjb3Jwb3JhdGlvbi5jb20+DQo+IFNpZ25lZC1vZmYtYnk6IERhbmll
bCBPd2VucyA8ZG93ZW5zQGFyZXNjb3Jwb3JhdGlvbi5jb20+DQo+IC0tLQ0KPiANCj4gDQo+IGRp
ZmYgLS1naXQgYS9kcml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL2Z3L2RiZy5jDQo+
IGIvZHJpdmVycy9uZXQvd2lyZWxlc3MvaW50ZWwvaXdsd2lmaS9mdy9kYmcuYw0KPiAtLS0gYS9k
cml2ZXJzL25ldC93aXJlbGVzcy9pbnRlbC9pd2x3aWZpL2Z3L2RiZy5jDQo+ICsrKyBiL2RyaXZl
cnMvbmV0L3dpcmVsZXNzL2ludGVsL2l3bHdpZmkvZncvZGJnLmMNCj4gQEAgLTExMjIsOCArMTEy
MiwxMyBAQA0KPiAgCWlmICghc2l6ZSkNCj4gIAkJcmV0dXJuIDA7DQo+IA0KPiAtCXNpemUgKz0g
c2l6ZW9mKHN0cnVjdCBpd2xfZndfaW5pX21vbml0b3JfZHVtcCkgKw0KPiAtCQlzaXplb2Yoc3Ry
dWN0IGl3bF9md19pbmlfZXJyb3JfZHVtcF9yYW5nZSk7DQo+ICsJaWYgKGNoZWNrX2FkZF9vdmVy
ZmxvdyhzaXplLA0KPiArCQkJICAgICAgICh1MzIpc2l6ZW9mKHN0cnVjdCBpd2xfZndfaW5pX21v
bml0b3JfZHVtcCksDQo+ICsJCQkgICAgICAgJnNpemUpIHx8DQo+ICsJICAgIGNoZWNrX2FkZF9v
dmVyZmxvdyhzaXplLA0KPiArCQkJICAgICAgICh1MzIpc2l6ZW9mKHN0cnVjdCBpd2xfZndfaW5p
X2Vycm9yX2R1bXBfcmFuZ2UpLA0KPiArCQkJICAgICAgICZzaXplKSkNCj4gKwkJcmV0dXJuIDA7
DQo+IA0KPiAgCXJldHVybiBzaXplOw0KPiAgfQ0KPiBAQCAtMTM1Miw3ICsxMzU3LDggQEANCj4g
IAkJcmV0dXJuOw0KPiAgCX0NCj4gDQo+IC0JZW50cnkgPSB2emFsbG9jKHNpemVvZigqZW50cnkp
ICsgc2l6ZW9mKCp0bHYpICsgc2l6ZSk7DQo+ICsJLyogc2l6ZSBpcyBGVyBjb250cm9sbGVkOiBz
YXR1cmF0ZSByYXRoZXIgdGhhbiB3cmFwIG9uIDMyIGJpdCAqLw0KPiArCWVudHJ5ID0gdnphbGxv
YyhzaXplX2FkZChzaXplb2YoKmVudHJ5KSArIHNpemVvZigqdGx2KSwgc2l6ZSkpOw0KPiAgCWlm
ICghZW50cnkpDQo+ICAJCXJldHVybjsNCkFwcGxpZWQNCg==
