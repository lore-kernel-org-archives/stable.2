Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797857859;
	b=yV2kCTjHos5xvPvWom5waRjgqSDBnGwrtgZeRBp+TCV3cWTNiPkfWQWPKU4ZUJn2TETH
	 qonSLpTbJorQevxDe8t1jO56bi7KOFBpEHYgQdCRr5jvFEI/Du7KzOhQG/xgkKO8EiDjE
	 E1X2gJKUwwYJIHTZiACkNFC/yoNB2q9+RNdCn7b2oxVeso5Tn24Or/KpU1mtk4957fjMy
	 ykKO4XlhUzv3AF8T6iEg3eGhgtG9X7L7Q0dXFSfu5yye7ZU0QulagbGdnEaXjAH3rmuHA
	 hu8CWzazzuuRiGe8TZh0nneOPD4FexEYP2Y5AH4bnn645vSLo9eFyPXIKxOw5FqUv+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857859;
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
	bh=Gpcu4aU9lMZMQuy8vWCkfVD8IVTvvcEUFfg5LjTeOEY=;
	b=vGRfFmUvM7l4oAKZ2zDag6WAF8FFdr7IWAkjhzQCeHE3+RFtHkJI2p133NATzOjXXCg0
	 rJcg1f5roeqVk8Ab1snucSndFl/AIegd8dZ6CkQd+4SSWpt7CJtuvQl9sdDUl6m5U9zNX
	 pjN53RMfN/VgelvQ+GMUDyCX5NMFoDCOEmms5y8tYZLMPseS5MARW2vq3NRtMJxqlidrE
	 ZxhG32hZvxPaF5lB5ZmVEXn5KFm16F0NSGU41fK6NiWTnWjcUgmpXu3ZEGC6z0nwg+Igx
	 YqJdtwDBGJd46FxPNxbQGZyv5nLNgLE5s5MGAh8mVz1xSGQrDKRTD+unG1H+uXZjqVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ATunC30i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD61606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 12:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ATunC30i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797857860; x=1829393860;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Gpcu4aU9lMZMQuy8vWCkfVD8IVTvvcEUFfg5LjTeOEY=;
  b=ATunC30iyxj/C8yL3THvP+9MUFI8JSu6QhJu2DNWfDNzFQePn+rr1vtA
   vqXT/lGAwgIOouJlu5PMXKWu8jdX7fEa3DmWgEd0yTq7fFZG1JoDPRiGV
   YcyI5ponEql0iUXN2V1kLglajMG4tDbkBmK79M1i5TPuzfcNlwBN0UcD1
   5pdS0JrRJoueFS0bQ62iJX9NZ3YHDuSXWU+Zffl7t0QPw8VhK0CC+uukd
   0B76ZKc1VRBJdZ4nr0OCqbA6uWytp26a/Gmh8ptTH2pROJzgXpB11ZFft
   ZryvII3UI/BJMtVmaacCP8vax/+qmNhym9q+UxrEKg7i5hagCMjDAQGRV
   Q==;
X-CSE-ConnectionGUID: e56ta0/uRDanUTvW7bYESA==
X-CSE-MsgGUID: HO2j1it5RVKh2Rs6eeXgoA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6948064"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6948064"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:57:40 -0800
X-CSE-ConnectionGUID: Y7kjhVlCSc2+1xoIa3qVEA==
X-CSE-MsgGUID: w4dDkMp9RYGb5p5YMhlx2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18988068"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 04:57:39 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:57:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 04:57:38 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.7) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 04:57:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kLEibmT1O8U0VDcw+lJ8CSWmFlLnnhv4JXWQseAuOzegc9/ZTiJ1i52eeZ6QBITz1KfA7wYEwf69cz5inqsU9ZUm9mZDea1WbxS9U9S7F6XzD9YIztyKzZkkJAPOpPawxm4qbu/J8IQ/1qa6UBU1OhOhk6L1WzGnnqNEXbuczQ+e/CbQgz0GqMwx2ErRgwDeQC6KA8pz1TU9genCxcdIWqtN/hbiVrSCdJ3PKdlWEhtlWj3Z296p8C259tKjyroFG/+4eXvbFZwGwHH6dU1Pgzw1iDPEOTfs1xmL5PZwNZIN/0Kn/C9pXbqo6LppFen+GtnrnRFJoNXofuYnSA8Nsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gpcu4aU9lMZMQuy8vWCkfVD8IVTvvcEUFfg5LjTeOEY=;
 b=iX/2IWyBb04QCIO4ckg/nlgtVuRMhcETHxd53qt28lqLLnkavJAC4yD9zvrAJNn0TVPYihUMCTPnrbpYf/S5DOFEPwPKT0jFbRV7DlRUkj2/T3ktx1N/ksRQosZIKEDdQbvXDkSNxZuF34xu4oYRWuzzgtz8pIcwt0H5tKPc32N9BQAXwRubsJWu0yMKNUrtgehw2oYUIpccUsHm8Up1vqATV0sWlnQ86v7Ap1SmoJVcIuVTtaSf8XLm9GYYH2Rp4rbToecs418Cr1FOGW/DHr2e9ATBOZOA7cp5Lr9Nf2gnqBI3zS9xBmpOU2BnN7LQg4lCfMXiti+Ry6giya9l/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by PH0PR11MB4918.namprd11.prod.outlook.com (2603:10b6:510:31::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 12:57:28 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:57:28 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
	"intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
	"intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH 1/4] drm/i915/psr: Update planes when early transport SU
 start moves
Thread-Topic: [PATCH 1/4] drm/i915/psr: Update planes when early transport SU
 start moves
Thread-Index: AQHdeNVhghSEJQUCQEWHfd2IgSG2L7dno+dw
Date: Mon, 21 Dec 2026 12:57:28 +0000
Message-ID: <MW4PR11MB657084A940C7A2ADEC73BB45EF592@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261120095541.1325118-1-jouni.hogander@intel.com>
 <20261120095541.1325118-2-jouni.hogander@intel.com>
In-Reply-To: <20261120095541.1325118-2-jouni.hogander@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|PH0PR11MB4918:EE_
x-ms-office365-filtering-correlation-id: 361f47a7-7747-48ab-76b6-08df5f61f809
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|56012099006|11063799006|261009223027099003|38070700021|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|261021123027099003|261021121427099003|261022115727099003|261102123227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: QkEzsfe9AyBLnvq6bjNch3oAQlBOY0VINhyw2BU/6pv3iBMrr2eROl48tZ/SCVlz0KkgbMmcly/EiFeTOP/wowk2ur62Xexy9BsdE3wHcjFETlYHzAROYFnmMYaC3kOL2x8N+d+qnhjgDO1Ku5/KRwgueUyb2xj7NAYQU67FiE/4AzmgRRjUjgLOb3vTcsKnQOAql8ah0elsQoWCjgVuhSgoY/ywL8Ku9r42LSf8hTxHogJFUB7rM3asIg+fkVqRCl36jocuzTAWrMjJHkjwUbSA0y0l73LZdsfzNY4pA3rjXNsLT0k+ag9Ca5Z5NfT2VD2t+IG7Y9Z45mLu9vQhC0jSmRyUHQHN6+m/WEniScQ6s05VdQXYJ6fPwD091OhsS1EuuopGmPb9jfqxgYDXjCJ4kCfNRzj37XCi2VoY7/LuN81TKTkuA23qn8l9to46Wsc/kHCuHGyGtnNF79hTunrLuJdGmRuzsNOpD467aMMl0bQS3edjso++F6gSar/K1J7ZfAK5EcLLEURrNY6IZP/5n6UWMufdxUgzcx1F8E9EbNDongFCSycDHbm1LQjgmur8znw7KBrpiv1rSHV7FuXvP59ri33IEfZ+WcHTGlGWtL9KhffbLdvGS6txn7XlXc3/LSb2mijIUP0dLHxfOgiqLh01bIuIKrthgFVoXOowiMDQlb77ByMc868fso4PrTfcW2+dLD6Ir3McqUr4g+6Y6hS9T9SQd8f9RVa6zz0=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR11MB6570.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(11063799006)(261009223027099003)(38070700021)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021123027099003)(261021121427099003)(261022115727099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Qzc2SzVkWTZDQlR0M0Y5dDlhc250OFowTjl5bnhrWHdwOG13WG4yV0VsS0Uy?=
 =?utf-8?B?VFh5UTRvYllWcEFYSEtUMkpaanBrdGxBQzhjYktOWWtJU1VOWGlNdlVBOFBL?=
 =?utf-8?B?S3A1RjZiUHRRYnhId1hYcmYvUDdHR2FNcFZ1Tll2bnpGRHJObkVQVzYrUXRa?=
 =?utf-8?B?T1UrcE9EUFV5b0NXdmRuMG54c1JraWNKTmhvYlo5Wlo5c0xIUDJkUkQxd1d3?=
 =?utf-8?B?TkQ5eHEydXdhVUJ5OWtJTTljeGQvMkFOeEVjbWpESitURThla2hIVnB0Z2w2?=
 =?utf-8?B?M3dvZW5COHFRZnVpZm5Cc1kxWTRqQ0p5UlV1WnorM0VvWHAxYnRjQTN3blk2?=
 =?utf-8?B?TTZGYzZQcWpxdWhJMG5tQ1VjT2QzMGdrUU1wTWZrQ1RlSFd4U1RiT3Fvdm9j?=
 =?utf-8?B?VDlNRHZULzlvamtIaXBPQmNndUg0T1BhMitoQ0VwblpmaGtKTW5pZmU3TWdQ?=
 =?utf-8?B?ZXdxcUxCY2RZaGlRMHMzOTF5b0NiNDFJQWxCdklqcExEblFwMW94MkJUcHM4?=
 =?utf-8?B?cDM5NWpPdUR4bEtaM003cXJvNFpFRklzQ25BZmZidnBTT1JaUE1IUHlNWmsv?=
 =?utf-8?B?ck9WSTFqMXVJK3Z0eDBhSldnTTM3Q0IzSXdGS2ZuUXhudlZBOEtDcHcvazZ0?=
 =?utf-8?B?RVdoLzR4ZTFja2FTbjF0d3c5TDk0WXdsOE1ucFYvaG1zWWZOR0didE1WUytS?=
 =?utf-8?B?aTZaVjhzemFjTlBrYU14UjZDcmRaL1Rhd25La0VQVDB4TXo4bGZocVkrck4r?=
 =?utf-8?B?RzAwbGs5NzZLd2dqblArV2hxd1VydEZ2c0Vta0RobHBKSTZJN1dCVUZ5bkli?=
 =?utf-8?B?UGJYZEZBRUFadDZ3VGRqcHBJcGFCbCtvMC8rbVFBUmN3eGFDbWMzbWhNWHVK?=
 =?utf-8?B?Rm5YUUVUWFBVOUZ6Q0xDK1NUV1Y0a2xaODYzMDNycUJocHpwMldkSytvWkE5?=
 =?utf-8?B?OHMzdlRya25tYk9GcGt2dGU1d05SbE1KUGd1S25Fc1dDdVRnQ0MzNzNNdWNB?=
 =?utf-8?B?Z3hzRW9GNHlKYzJVand4am0rdmc2K3NBSXgrcUtqVXNzTDNNaFExVWFtN2Vx?=
 =?utf-8?B?bTZ4Wi9PTlQva2JKcVQ1bFRGbXdYRlBSNW10d2Z5ZXQ4NHZZQjVMS1RNYk5U?=
 =?utf-8?B?TkJQN3A0ekpndE5UYStQV213SExyS25GK29mUHhuc0lwOFpDU29senQ5NEVI?=
 =?utf-8?B?RWRSS0NSU3dTaXNiVG8vNDlmZkF2MmowcURSNkpLNk9Pc3NsUUNXK3VMUFQ4?=
 =?utf-8?B?Nm9FQ1pDdmJyckYyd0J5WHRrYUVKSHl4Ly96WWNaZDFsdXZMZWZiUk4xRkMv?=
 =?utf-8?B?eFJRUlBCcFRQUkxENFNNb2pNeTZDdTVtYktseE1oajFvYXUzTDVHYk5aMVNm?=
 =?utf-8?B?dkJRS0FSYmMwb3FjSEpSOHBMUHZkQSsxem9kcmJwL1lvdDlYb3lyNFRrL0ky?=
 =?utf-8?B?bm9IWFBZcXFMaVc1MzZnUHg0WTBvNXgvVlhmYlBMSlpjYU5BUkFPai80aVNC?=
 =?utf-8?B?MUdiQTVVaWpncVMySmp1ODZadVgrTzRoUFFNRTJMNjFDNHZUcGp6ZGVxRGtz?=
 =?utf-8?B?b2FZVEw0eGhlQnRlNnR4MytOdDFvWUZqTDJJZzZCWnZGMm5CbTVpVW5PZm1q?=
 =?utf-8?B?aFh1eUw4MS9YZTVubkxPWVYweEcvTFltb1ZPTFB3QlJRYVdtR1UzSWphNVov?=
 =?utf-8?B?UllqNi9SUHYrNHpnZXJWK2Vpek5oMGtKOGx5ZnIrQktOK21BM21janVGdUI0?=
 =?utf-8?B?SElKSjZNTjZ4aG55WHJNRVVFVzRWekJpZ29KNHNxRzhQQkFKQ2pGaDZQRnZM?=
 =?utf-8?B?NVducHU1WVdwVHZmOFdFNWkzdUdRQXZPNXFWV2MwUmZ3a3RIaUFqRmVIWm1G?=
 =?utf-8?B?OW85cWRQOHRCWkF5eERUbjJoK1JwZDNlaVdqbmpMUDE3NnRXYlUrVTZ1Y2E2?=
 =?utf-8?B?bSs2a2lBYkV6TlIvWXFZcTVsL1VPNDg5c2NRT3JNSU1aL1N6VlllZlQ0N0lm?=
 =?utf-8?B?YmZ6MEFhOFFJYXFDNC9SOGZBRUF5SkdNRTdka3dtWlVUQnpjZVBELzBFU3Vr?=
 =?utf-8?B?SlBMUHp1YnoxcWwwSFRkZXkyaGgyRVpjb0tZbDU1T1JFZFBMWXFLY01zNGU1?=
 =?utf-8?B?cEQybVBqREFCeVB2NUxEQmJCYXdTVTV4UU9LZ1F4UktnT2h3YjN4Vi9Kb09n?=
 =?utf-8?B?K0JrUHp0UzVHMVRuODcwYmpXUVQyQnB0NENnZTVmWHNNY1JOMXYxUGJSRElT?=
 =?utf-8?B?UUJPbStNdU9jb2tQMHJITGUvRzlMZFdzbXNHK3ZCbHZiaCs3b2sxRDRoUHh2?=
 =?utf-8?B?VzBsVEw2dWEvRG12Q2sxYWJxem5oQVdML2tZa2tlQXQ2VHhIeTlSQT09?=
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
X-Exchange-RoutingPolicyChecked: Joi74yOL9WnqWcAXAD24N3ciqlxKSgIvlmbzIOgTjMK1TYC8l80OosQw2NuEsgaKyEZ9nSiBrUeGNyIm0zVdVACkgAXoMoCu498R7YWjU3G5ySYIbecuDLd5C2tx/pTcdH67y/i0AKXHKV7FkwzAsG6L53z7C8QcWGq8ENN1NDni/8sDZTRxO4b14zWeY50YNnZT06jZB6CB010aXPhBQbCBfMASuv4cwqI/t89XdOklJD7p3lSKWWyCyHZ+I5BgfacqGYbUEOpWvejcetCfQuOItu5v8e9YFwesVpJtTYVlTxWC6DSPa7ALQwwLew2URvRbBlvB+zx0BVa5PfNjBA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 361f47a7-7747-48ab-76b6-08df5f61f809
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 12:57:28.7028
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iognvR8fOn2fvqqEL58HQqNPkuZtUjyyj1bArNI5wf5N23Dfl+ax2CYsbZ6kpoaWxXl9s0uXZNR4TlplU+zaDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4918
X-OriginatorOrg: intel.com

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBIb2dhbmRlciwgSm91bmkgPGpv
dW5pLmhvZ2FuZGVyQGludGVsLmNvbT4NCj4gU2VudDogRnJpZGF5LCAyMCBOb3ZlbWJlciAyMDI2
IDExLjU2DQo+IFRvOiBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBs
aXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IEhvZ2FuZGVyLCBKb3VuaSA8am91bmkuaG9nYW5k
ZXJAaW50ZWwuY29tPjsgS2Fob2xhLCBNaWthIDxtaWthLmthaG9sYUBpbnRlbC5jb20+OyBzdGFi
bGVAdmdlci5rZXJuZWwub3JnDQo+IFN1YmplY3Q6IFtQQVRDSCAxLzRdIGRybS9pOTE1L3Bzcjog
VXBkYXRlIHBsYW5lcyB3aGVuIGVhcmx5IHRyYW5zcG9ydCBTVSBzdGFydCBtb3Zlcw0KPiANCj4g
V2l0aCBlYXJseSB0cmFuc3BvcnQgdGhlIHBsYW5lIHNlbGVjdGl2ZSBmZXRjaCBwb3NpdGlvbiBp
cyByZWxhdGl2ZSB0bw0KPiB0aGUgU1UgYXJlYSBzdGFydC4gUGxhbmVzIGFyZSB1cGRhdGVkIG9u
bHkgd2hlbiB0aGVpciBzZWxlY3RpdmUgZmV0Y2gNCj4gYXJlYSBjaGFuZ2VzLCBzbyBhIHBsYW5l
IGtlZXBpbmcgaXRzIGFyZWEgd2hpbGUgdGhlIFNVIHN0YXJ0IG1vdmVzIGlzDQo+IGxlZnQgd2l0
aCBhIHN0YWxlIHBvc2l0aW9uLg0KPiANCj4gVXBkYXRlIHBsYW5lcyB3aXRoIGEgc2VsZWN0aXZl
IGZldGNoIGFyZWEgYWxzbyB3aGVuIHRoZSBTVSBzdGFydCBtb3Zlcw0KPiBhbmQgZWFybHkgdHJh
bnNwb3J0IGlzIGluIHVzZS4NCj4gDQo+IEZpeGVzOiBiMTBjODNhZjYwY2IgKCJkcm0vaTkxNS9w
c3I6IERpc2FibGUgbGlua2VkIHBsYW5lIHNlbCBmZXRjaCBhcyB3ZWxsIikNCj4gQ2M6IE1pa2Eg
S2Fob2xhIDxtaWthLmthaG9sYUBpbnRlbC5jb20+DQo+IENjOiA8c3RhYmxlQHZnZXIua2VybmVs
Lm9yZz4gIyB2Ni44Kw0KDQpSZXZpZXdlZC1ieTogTWlrYSBLYWhvbGEgPG1pa2Eua2Fob2xhQGlu
dGVsLmNvbT4NCg0KPiBTaWduZWQtb2ZmLWJ5OiBKb3VuaSBIw7ZnYW5kZXIgPGpvdW5pLmhvZ2Fu
ZGVyQGludGVsLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX3Bzci5jIHwgMTMgKysrKysrKysrKystLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDExIGluc2Vy
dGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUv
ZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3Bs
YXkvaW50ZWxfcHNyLmMNCj4gaW5kZXggYmQxNjU2MzYwMzI0OS4uMmM3NTlmOWU4MWZjYSAxMDA2
NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiAr
KysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+IEBAIC0zMTE0
LDYgKzMxMTQsOCBAQCBzdGF0aWMgaW50IHBzcjJfc2VsX2ZldGNoX2FwcGx5X3N1X2FyZWEoc3Ry
dWN0IGludGVsX2F0b21pY19zdGF0ZSAqc3RhdGUsDQo+ICAJCQkJCWJvb2wgZnVsbF91cGRhdGUp
DQo+ICB7DQo+ICAJc3RydWN0IGludGVsX2NydGNfc3RhdGUgKmNydGNfc3RhdGUgPSBpbnRlbF9h
dG9taWNfZ2V0X25ld19jcnRjX3N0YXRlKHN0YXRlLCBjcnRjKTsNCj4gKwljb25zdCBzdHJ1Y3Qg
aW50ZWxfY3J0Y19zdGF0ZSAqb2xkX2NydGNfc3RhdGUgPQ0KPiArCQlpbnRlbF9hdG9taWNfZ2V0
X29sZF9jcnRjX3N0YXRlKHN0YXRlLCBjcnRjKTsNCj4gIAlzdHJ1Y3QgaW50ZWxfcGxhbmVfc3Rh
dGUgKm5ld19wbGFuZV9zdGF0ZSwgKm9sZF9wbGFuZV9zdGF0ZTsNCj4gIAlzdHJ1Y3QgaW50ZWxf
cGxhbmUgKnBsYW5lOw0KPiAgCXN0cnVjdCBkcm1fcmVjdCBkaXNwbGF5X2FyZWEgPSB7DQo+IEBA
IC0zMTIyLDYgKzMxMjQsNyBAQCBzdGF0aWMgaW50IHBzcjJfc2VsX2ZldGNoX2FwcGx5X3N1X2Fy
ZWEoc3RydWN0IGludGVsX2F0b21pY19zdGF0ZSAqc3RhdGUsDQo+ICAJCS54MiA9IGRybV9yZWN0
X3dpZHRoKCZjcnRjX3N0YXRlLT5waXBlX3NyYyksDQo+ICAJCS55MiA9IGRybV9yZWN0X2hlaWdo
dCgmY3J0Y19zdGF0ZS0+cGlwZV9zcmMpLA0KPiAgCX07DQo+ICsJYm9vbCBldF9wb3NfY2hhbmdl
ZDsNCj4gIAlpbnQgaTsNCj4gDQo+ICAJLyoNCj4gQEAgLTMxMzMsNiArMzEzNiwxMCBAQCBzdGF0
aWMgaW50IHBzcjJfc2VsX2ZldGNoX2FwcGx5X3N1X2FyZWEoc3RydWN0IGludGVsX2F0b21pY19z
dGF0ZSAqc3RhdGUsDQo+ICAJaWYgKGZ1bGxfdXBkYXRlKQ0KPiAgCQljcnRjX3N0YXRlLT5wc3Iy
X3N1X2FyZWEgPSBkaXNwbGF5X2FyZWE7DQo+IA0KPiArCS8qIFdpdGggZWFybHkgdHJhbnNwb3J0
IHRoZSBwbGFuZSBwb3NpdGlvbiBpcyByZWxhdGl2ZSB0byB0aGUgU1Ugc3RhcnQuICovDQo+ICsJ
ZXRfcG9zX2NoYW5nZWQgPSBjcnRjX3N0YXRlLT5lbmFibGVfcHNyMl9zdV9yZWdpb25fZXQgJiYN
Cj4gKwkJY3J0Y19zdGF0ZS0+cHNyMl9zdV9hcmVhLnkxICE9IG9sZF9jcnRjX3N0YXRlLT5wc3Iy
X3N1X2FyZWEueTE7DQo+ICsNCj4gIAkvKg0KPiAgCSAqIE5vdyB0aGF0IHdlIGhhdmUgdGhlIHBp
cGUgZGFtYWdlZCBhcmVhIGNoZWNrIGlmIGl0IGludGVyc2VjdCB3aXRoDQo+ICAJICogZXZlcnkg
cGxhbmUsIGlmIGl0IGRvZXMgc2V0IHRoZSBwbGFuZSBzZWxlY3RpdmUgZmV0Y2ggYXJlYS4NCj4g
QEAgLTMxNTQsNyArMzE2MSw4IEBAIHN0YXRpYyBpbnQgcHNyMl9zZWxfZmV0Y2hfYXBwbHlfc3Vf
YXJlYShzdHJ1Y3QgaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0ZSwNCj4gIAkJfQ0KPiANCj4gIAkJ
aWYgKCFkcm1fcmVjdF9lcXVhbHMoJm9sZF9wbGFuZV9zdGF0ZS0+cHNyMl9zZWxfZmV0Y2hfYXJl
YSwNCj4gLQkJCQkgICAgIHNlbF9mZXRjaF9hcmVhKSkNCj4gKwkJCQkgICAgIHNlbF9mZXRjaF9h
cmVhKSB8fA0KPiArCQkgICAgKGV0X3Bvc19jaGFuZ2VkICYmIGRybV9yZWN0X2hlaWdodChzZWxf
ZmV0Y2hfYXJlYSkgPiAwKSkNCj4gIAkJCWNydGNfc3RhdGUtPnVwZGF0ZV9wbGFuZXMgfD0gQklU
KHBsYW5lLT5pZCk7DQo+IA0KPiAgCQkvKg0KPiBAQCAtMzE3Nyw3ICszMTg1LDggQEAgc3RhdGlj
IGludCBwc3IyX3NlbF9mZXRjaF9hcHBseV9zdV9hcmVhKHN0cnVjdCBpbnRlbF9hdG9taWNfc3Rh
dGUgKnN0YXRlLA0KPiAgCQkJbGlua2VkX3NlbF9mZXRjaF9hcmVhLT55MiA9IHNlbF9mZXRjaF9h
cmVhLT55MjsNCj4gDQo+ICAJCQlpZiAoIWRybV9yZWN0X2VxdWFscygmbGlua2VkX29sZF9wbGFu
ZV9zdGF0ZS0+cHNyMl9zZWxfZmV0Y2hfYXJlYSwNCj4gLQkJCQkJICAgICBsaW5rZWRfc2VsX2Zl
dGNoX2FyZWEpKQ0KPiArCQkJCQkgICAgIGxpbmtlZF9zZWxfZmV0Y2hfYXJlYSkgfHwNCj4gKwkJ
CSAgICAoZXRfcG9zX2NoYW5nZWQgJiYgZHJtX3JlY3RfaGVpZ2h0KGxpbmtlZF9zZWxfZmV0Y2hf
YXJlYSkgPiAwKSkNCj4gIAkJCQljcnRjX3N0YXRlLT51cGRhdGVfcGxhbmVzIHw9IEJJVChsaW5r
ZWQtPmlkKTsNCj4gIAkJfQ0KPiAgCX0NCj4gLS0NCj4gMi41My4wDQoNCg==
